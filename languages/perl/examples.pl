#!/usr/bin/perl
use strict;
use warnings;

# Hello World
print "Hello, World!\n";

# Variables
my $name = "Alice";
my $age = 30;
my $greeting = "Hello, $name!";

# Scalar Operations
my $number = 42;
my $text = "Perl";
my $result = $number . " " . $text;

# Arrays
my @fruits = ("apple", "banana", "cherry");
my $first = $fruits[0];
push @fruits, "date";

# Array Operations
my @numbers = (1..10);
my @doubled = map { $_ * 2 } @numbers;
my @evens = grep { $_ % 2 == 0 } @numbers;

# Hashes
my %person = (
  name => "Alice",
  age => 30,
  city => "NYC"
);
print $person{name};

# Regular Expressions
my $text = "Hello World";
if ($text =~ /World/) {
  print "Found World\n";
}

$text =~ s/World/Universe/;

# For Loop
for my $i (1..5) {
  print "Number: $i\n";
}

# Foreach Loop
foreach my $fruit (@fruits) {
  print "Fruit: $fruit\n";
}

# While Loop
my $count = 0;
while ($count < 5) {
  print "Count: $count\n";
  $count++;
}

# Subroutines
sub greet {
  my ($name) = @_;
  return "Hello, $name!";
}

print greet("World");

# File Operations
open my $fh, '<', 'file.txt' or die "Cannot open file: $!";
while (my $line = <$fh>) {
  chomp $line;
  print "$line\n";
}
close $fh;
