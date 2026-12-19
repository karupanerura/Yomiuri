use strict;
use warnings;
use Test::More;

use Data::Section::Simple;
use Plack::Util;
use Yomiuri::Flavor::Default;

# The app.psgi generated from the default flavor enables these
# middlewares, so they have to be installed together with Yomiuri (#3).
my $psgi = Data::Section::Simple->new('Yomiuri::Flavor::Default')->get_data_section('app.psgi.tx');
my @middlewares = $psgi =~ /^\s*enable(?:_if\s*\{.*?\})?\s+'([\w:]+)'/mg;
ok @middlewares, 'app.psgi enables middlewares';

for my $name (@middlewares) {
    ok eval { Plack::Util::load_class($name, 'Plack::Middleware'); 1 }, "Plack::Middleware::$name is installed"
        or diag $@;
}

done_testing;
