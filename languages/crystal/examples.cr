# Hello World
puts "Hello, World!"

# Variables
name = "Alice"
age = 30
pi = 3.14159

# Type annotations (optional but recommended)
count : Int32 = 0
greeting : String = "Hello"

# Constants
MAX_SIZE = 100

# Methods
def greet(name : String) : String
  "Hello, #{name}!"
end

# Default parameters
def greet_with_default(name = "Guest")
  "Hello, #{name}!"
end

# Named arguments
greet_with_default(name: "Alice")

# Classes
class Person
  property name : String
  property age : Int32
  
  def initialize(@name : String, @age : Int32)
  end
  
  def introduce
    puts "I'm #{@name}, #{@age} years old"
  end
end

# Inheritance
class Student < Person
  property grade : Int32
  
  def initialize(name, age, @grade)
    super(name, age)
  end
  
  def introduce
    super
    puts "I'm in grade #{@grade}"
  end
end

# Structs (value types)
struct Point
  property x : Float64
  property y : Float64
  
  def distance(other : Point)
    Math.sqrt((x - other.x)**2 + (y - other.y)**2)
  end
end

# Modules
module Greetable
  def greet
    "Hello!"
  end
end

class User
  include Greetable
end

# Enums
enum Status
  Pending
  Active
  Completed
end

# Tuples
person = {name: "Alice", age: 30}
puts person[:name]

# Arrays
numbers = [1, 2, 3, 4, 5]
numbers << 6  # Append

# Hashes
scores = {"Alice" => 100, "Bob" => 95}
scores["Charlie"] = 88

# Blocks
5.times do |i|
  puts "Iteration #{i}"
end

# Yield
def with_timing
  start = Time.monotonic
  yield
  puts "Took #{Time.monotonic - start}"
end

with_timing { sleep(1) }

# Procs
double = ->(x : Int32) { x * 2 }
puts double.call(5)

# Exception handling
begin
  raise "An error occurred"
rescue ex
  puts "Error: #{ex.message}"
ensure
  puts "Cleanup"
end

# Nil safety
maybe_name : String? = nil
# name.upcase  # Compile error!
name = maybe_name || "Default"
puts name.upcase  # OK

# Macros
macro define_method(name, content)
  def {{name}}
    {{content}}
  end
end

define_method hello, puts "Hello!"

# C bindings
lib LibC
  fun printf(format : UInt8*, ...) : Int32
end

# Concurrency (fibers)
spawn do
  sleep(1)
  puts "After 1 second"
end

# Channels
channel = Channel(Int32).new
spawn do
  channel.send(42)
end
value = channel.receive

# Generics
class Box(T)
  def initialize(@value : T)
  end
  
  def value
    @value
  end
end

int_box = Box.new(42)
str_box = Box.new("Hello")

# Union types
value : Int32 | String = 42
value = "Now I'm a string"

# Type inference in collections
# Compiler figures out types automatically