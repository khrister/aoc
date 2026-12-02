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
my %wps;
my @program;
my $distance = 0;
my $index = 0;

my %program2;
my $distance2;

{
    die "Usage: $0 <file>" unless (@ARGV == 1);
    my $file = shift @ARGV;

    my $fh;
    open($fh, '<', $file);

    while (my $line = <$fh>)
    {
        chomp $line;

        @program = split(//, $line);
    }
    close($fh);
    my $i = 0;
    foreach my $c (split(//, "roygbv"))
    {
        $wps{$c} = $i;
        $i++;
    }
}

#D(\@program);
#D(\%wps);

foreach my $c (@program)
{
    my $move = $wps{$c};
    my $dist = $move - $index;
    $dist += 6 if ($dist <= 0);
    $index = $move;
    $distance += $dist;

    # prep for part 2
    $program2{$c}++;
}


say $distance;

$index = 0;
foreach my $c (split(//, "rvbgyo"))
{
    next if (!$program2{$c});
    
    my $move = $wps{$c};
    my $dist = $move - $index;
    $dist += 6 if ($dist <= 0);
    $index = $move;
    $distance2 += $dist;

    $program2{$c}--;
    $distance2 += $program2{$c} * 6;
}

say $distance2;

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
