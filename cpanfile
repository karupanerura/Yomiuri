requires 'Amon2';
requires 'Amon2::Declare';
requires 'Amon2::Web';
requires 'Amon2::Plugin::Web::CSRFDefender';
requires 'Amon2::Plugin::Web::FillInFormLite';
requires 'Amon2::Web::Dispatcher::RouterSimple';
requires 'Router::Simple';
requires 'Class::Accessor::Lite';
requires 'Class::Load';
requires 'Data::Section::Simple';
requires 'Digest::MD5';
requires 'Encode';
requires 'File::ShareDir';
requires 'Getopt::Compact::WithCmd';
requires 'Git::Repository';
requires 'JSON', '2';
requires 'List::MoreUtils';
requires 'Log::Minimal';
requires 'Module::Find';
requires 'Plack::Loader';
requires 'Plack::Middleware::ReverseProxy';
requires 'Plack::Middleware::Session';
requires 'Plack::Util';
requires 'Scalar::Util';
requires 'String::CamelCase';
requires 'TOML';
requires 'Term::ANSIColor';
requires 'Text::Markdown::Hoedown';
requires 'Text::Xslate', '1.6001';
requires 'Text::Xslate::Bridge';
requires 'Text::Xslate::Util';
requires 'URI';
requires 'parent';
requires 'perl', '5.008005';

on configure => sub {
    requires 'CPAN::Meta';
    requires 'CPAN::Meta::Prereqs';
    requires 'Module::Build';
};

on test => sub {
    requires 'HTTP::Request::Common';
    requires 'Plack::Test';
    requires 'Test::More';
};
