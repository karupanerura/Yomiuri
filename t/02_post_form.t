use strict;
use warnings;
use utf8;
use Test::More;

use Cwd qw/getcwd/;
use File::Spec;
use File::Temp qw/tempdir/;
use HTTP::Request::Common qw/GET/;
use Plack::Test;
use Plack::Util;

use Yomiuri;
use Yomiuri::Flavor;
use Yomiuri::Setup;
use Yomiuri::Utils qw/write_file/;

# A template with a POST form used to die with "Can't use an undefined value
# as a HASH reference" in Plack::Session, because the session middleware that
# CSRFDefender needs was not enabled (#4).

my $cwd = getcwd();
my $dir = File::Spec->catdir(tempdir(CLEANUP => 1), 'blog');
Yomiuri::Setup->new(
    dir    => $dir,
    flavor => Yomiuri::Flavor->new(Default => +{
        dir  => $dir,
        name => 'blog',
        ver  => $Yomiuri::VERSION,
    }),
)->run;

write_file(File::Spec->catfile($dir, 'template', 'index.tx'), <<'TEMPLATE');
: cascade base
: after body -> {
<form method="post" action="/"><input type="submit" /></form>
: }
TEMPLATE

chdir $dir or die $!;
my $app = eval { Plack::Util::load_psgi(File::Spec->catfile($dir, '.yomiuri', 'app.psgi')) };
unless ($app) {
    my $err = $@;
    chdir $cwd;    # so that tempdir can be cleaned up
    die $err;
}

test_psgi $app, sub {
    my $cb  = shift;
    my $res = $cb->(GET '/');
    is $res->code, 200, 'the page with a POST form renders'
        or diag $res->content;
    like $res->content, qr{<form method="post" action="/"><input type="submit" /></form>},
        'the form is rendered as written, as in the published HTML';
};
chdir $cwd;

done_testing;
