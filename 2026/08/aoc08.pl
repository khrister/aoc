#!/usr/bin/env perl
# Copyright Christer Boräng (mort@chalmers.se) 2023

# Always use strict and warnings
use strict;
use warnings;
no warnings 'recursion';
use Data::Dumper;
use feature 'say';

# Other modules
use List::Util qw (max sum);
use List::MoreUtils qw (first_index);
use Array::Utils qw(:all);

# Global variables
my $seed;
my $start;
my $length;

{
    die "Usage: $0 <file>" unless (@ARGV == 1);
    my $file = shift @ARGV;

    my $fh;
    open($fh, '<', $file);

    my $line = <$fh>;
    chomp $line;
    (undef, $seed) = split(/: /, $line);

    $line = <$fh>;
    chomp $line;
    (undef, $start) = split(/: /, $line);

    $line = <$fh>;
    chomp $line;
    (undef, $length) = split(/: /, $line);
    
    close($fh);
}

my $i2;

# This is how many loops we'll need to get the seed that will be used for
# the part 2 password
my $end = 2 * sqrt(2 * ($start + $length + 100000000000000));

for (my $i = 1; length($seed) < $end; $i++)
{
    my $new = substr($seed, $i - 1, $i);
    say "$i " . length($seed) unless ($i % 10000);
    $seed .= reverse($new);
    $i2 = $i;
}

say "Part 1: " . substr($seed, $start - 1, $length);

# Prepare for part 2
$start += 100000000000000;
my $offset = length($seed);
# The final loop did not increase $i, so $i2 also needs increasing
$i2++;

# No need to calculate the seeds for anything between $end and the last
# but one loop since it'll never get used, just calculate the offset
while ($offset < ($start + $length))
{
    $offset += $i2;
    $i2++;
}

# We went one step past what's needed
$i2--;
$offset -= $i2;

# And finally calculate the block that will contain the part 2 password
my $new = substr($seed, $i2 - 1, $i2);
$new = reverse($new);

my $part2 = substr($new, $start - 1 - $offset, $length);

say $part2;

# Debug function
sub D
{
    my $str = shift;
    print Dumper($str);
}


__END__

=head1 NAME

<application name> - one line description


=head1 VERSION

This documentation refers to <application name> version 0.0.1


=head1 USAGE


=head1 REQUIRED ARGUMENTS


=head1 OPTIONS


=head1 DESCRIPTION


=head1 DIAGNOSTICS


=head1 EXIT STATUS

=head1 CONFIGURATION


=head1 DEPENDENCIES
=head1 INCOMPATIBILITIES
=head1 BUGS AND LIMITATIONS
=head1 AUTHOR

Written by Christer Boräng (mort@chalmers.se)


=head1 LICENSE AND COPYRIGHT

Copyright Christer Boräng 2023

=cut
