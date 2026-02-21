# Hello World
println("Hello, World!")

# Variables
name = "Alice"
age = 30
pi = 3.14159

# Type annotations (optional)
count::Int = 0
greeting::String = "Hello"

# Multiple dispatch - Julia's killer feature
function greet(name::String)
    "Hello, $name!"
end

function greet(name::String, times::Int)
    repeat("Hello, $name!\n", times)
end

# Arrays (column-major, 1-indexed)
numbers = [1, 2, 3, 4, 5]
matrix = [1 2 3; 4 5 6; 7 8 9]

# Array comprehensions
squares = [x^2 for x in 1:10]
evens = [x for x in 1:20 if x % 2 == 0]

# Ranges
1:10
1:2:10  # Step 2
range(0, stop=1, length=100)

# Tuples
person = ("Alice", 30)
name, age = person  # Destructuring

# Named tuples
user = (name="Alice", age=30, city="NYC")

# Dictionaries
scores = Dict("Alice" => 100, "Bob" => 95)
scores["Charlie"] = 88

# Structs
struct Person
    name::String
    age::Int
end

# Mutable structs
mutable struct Student
    name::String
    grade::Float64
end

# Abstract types
abstract type Animal end
struct Dog <: Animal
    name::String
end

# Parametric types
struct Point{T<:Real}
    x::T
    y::T
end

# Multiple dispatch in action
distance(p1::Point, p2::Point) = sqrt((p1.x-p2.x)^2 + (p1.y-p2.y)^2)

# Macros
@time begin
    sleep(1)
end

# Parallel computing
using Distributed
addprocs(4)
@distributed for i in 1:100
    println(i)
end

# Broadcasting (vectorization)
a = [1, 2, 3]
b = [4, 5, 6]
c = a .+ b  # Element-wise addition

# Linear algebra
using LinearAlgebra
A = rand(3, 3)
B = rand(3, 3)
C = A * B
eigenvalues = eigvals(A)

# Plotting (using Plots.jl)
# using Plots
# plot(1:10, rand(10))

# DataFrames (using DataFrames.jl)
# using DataFrames
# df = DataFrame(name=["Alice", "Bob"], age=[30, 25])

# String interpolation
name = "Alice"
age = 30
message = "Hello, $name. Next year you'll be $(age + 1)"

# Functions as first-class citizens
apply(f, x) = f(x)
result = apply(x -> x^2, 5)

# Closures
function make_multiplier(n)
    x -> x * n
end
triple = make_multiplier(3)

# Exception handling
try
    sqrt(-1)
catch e
    println("Error: $e")
finally
    println("Cleanup")
end

# Modules
module MyModule
    export greet
    
    function greet(name)
        "Hello, $name!"
    end
end

using .MyModule
greet("Alice")

# Package management
# using Pkg
# Pkg.add("DataFrames")

# Metaprogramming
expr = :(x + y)
eval(expr)

# Generated functions
@generated function foo(x)
    println("Generating for type: ", x)
    :(x + 1)
end