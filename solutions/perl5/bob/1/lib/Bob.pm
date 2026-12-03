# Declare package 'Bob'
package Bob;

use v5.44;

use Exporter qw<import>;
our @EXPORT_OK = qw<hey>;

sub hey ($msg) {
    my $message = $msg =~ s/[\s%:\^@#\$\(\*,'\.\-_!]+//gr;
    return "Fine. Be that way!" if $message =~ /^\s*$/;
    return "Calm down, I know what I'm doing!" if $message =~ /^\d*[A-Z]+\d*\?$/;
    return "Whoa, chill out!" if $message =~ /^\d*[A-Z\?]+\d*[^\?]$/;
    return "Sure." if $message =~ /.*\?$/;
    return "Whatever.";
}

1;
