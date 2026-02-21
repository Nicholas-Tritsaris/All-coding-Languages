# Hello World
puts "Hello, World!"

# Variables
name = "Alice"
age = 30
pi = 3.14159

# Symbols (immutable strings)
status = :active

# Arrays
numbers = [1, 2, 3, 4, 5]
numbers << 6  # Append
first = numbers[0]

# Hashes (Dictionaries)
person = {
  name: "Alice",
  age: 30,
  city: "NYC"
}
puts person[:name]

# Methods
def greet(name)
  "Hello, #{name}!"
end

# Default parameters
def greet_with_default(name = "Guest")
  "Hello, #{name}!"
end

# Classes
class Person
  attr_accessor :name, :age
  
  def initialize(name, age)
    @name = name
    @age = age
  end
  
  def introduce
    "I'm #{@name}, #{@age} years old"
  end
  
  # Class method
  def self.species
    "Homo Sapiens"
  end
end

# Inheritance
class Student < Person
  attr_accessor :grade
  
  def initialize(name, age, grade)
    super(name, age)
    @grade = grade
  end
  
  def introduce
    "#{super}. I'm in grade #{@grade}"
  end
end

# Blocks
5.times do |i|
  puts "Iteration #{i}"
end

# Yield
def with_timing
  start = Time.now
  yield
  puts "Took #{Time.now - start} seconds"
end

with_timing { sleep(1) }

# Procs and Lambdas
double = proc { |x| x * 2 }
triple = ->(x) { x * 3 }

puts double.call(5)
puts triple.call(5)

# Enumerable
numbers = [1, 2, 3, 4, 5]
evens = numbers.select { |n| n.even? }
doubled = numbers.map { |n| n * 2 }
sum = numbers.reduce(0) { |acc, n| acc + n }

# Ranges
(1..5).each { |n| puts n }
(1...5).each { |n| puts n }  # Exclusive

# Regular Expressions
pattern = /^\d{3}-\d{4}$/
"123-4567" =~ pattern

# Modules
module Greetable
  def greet
    "Hello!"
  end
end

class User
  include Greetable
end

# Exception Handling
begin
  result = 10 / 0
rescue ZeroDivisionError => e
  puts "Error: #{e.message}"
ensure
  puts "Cleanup"
end

# File I/O
File.open("data.txt", "r") do |file|
  file.each_line { |line| puts line }
end

# Metaprogramming
class Dynamic
  def method_missing(name, *args)
    puts "Called #{name} with #{args}"
  end
end

# String Interpolation
name = "Alice"
puts "Hello, #{name.upcase}!"

# Parallel Assignment
a, b = 1, 2
a, b = b, a  # Swap

# Splat Operator
def sum_all(*numbers)
  numbers.reduce(0, :+)
end

# Keyword Arguments
def create_user(name:, age:, email: nil)
  { name: name, age: age, email: email }
end

create_user(name: "Alice", age: 30)