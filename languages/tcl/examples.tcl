#!/usr/bin/tclsh
puts "Hello, World!"

# Variables
set name "Tcl"
set number 42

# Functions
proc greet {name} {
    return "Hello, $name!"
}

# Lists
set mylist [list 1 2 3 4 5]
foreach item $mylist {
    puts $item
}

# String operations
set str "Hello"
append str " World"
puts $str

# Control structures
if {$number > 40} {
    puts "Number is greater than 40"
}

# Loops
for {set i 0} {$i < 5} {incr i} {
    puts $i
}