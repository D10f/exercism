package CollatzConjecture;

use v5.44;

use Exporter qw<import>;
our @EXPORT_OK = qw<steps>;

sub steps ($number) {

    die "Only positive integers are allowed" if $number <= 0;
    
    my $n = $number;
    my $steps = 0;

    while ($n > 1) {
        $steps += 1;
        if ($n % 2 == 0) {
            $n /= 2;
            next;
        }
        $n = $n * 3 + 1;
    }

    return $steps;
}

1;
