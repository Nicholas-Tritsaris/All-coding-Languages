#!/bin/bash

# Hello World
echo "Hello, World!"

# Variables
name="Alice"
age=30
greeting="Hello, ${name}!"

# Command Substitution
current_date=$(date)
file_count=$(ls -1 | wc -l)

# Arrays
fruits=("apple" "banana" "cherry")
echo ${fruits[0]}

# For Loop
for i in {1..5}; do
  echo "Number: $i"
done

# For Loop with Array
for fruit in "${fruits[@]}"; do
  echo "Fruit: $fruit"
done

# While Loop
counter=0
while [ $counter -lt 5 ]; do
  echo "Counter: $counter"
  ((counter++))
done

# If Statement
if [ $age -ge 18 ]; then
  echo "Adult"
else
  echo "Minor"
fi

# Functions
greet() {
  echo "Hello, $1!"
}
greet "World"

function add() {
  echo $(($1 + $2))
}
result=$(add 5 3)

# File Operations
if [ -f "file.txt" ]; then
  echo "File exists"
fi

# Case Statement
case "$name" in
  "Alice") echo "Found Alice" ;;
  "Bob") echo "Found Bob" ;;
  *) echo "Unknown" ;;
esac

# Piping
ls -la | grep ".txt" | sort
