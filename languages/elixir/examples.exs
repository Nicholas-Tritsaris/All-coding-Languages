# Hello World
IO.puts("Hello, World!")

# Variables and Pattern Matching
name = "Alice"
age = 30

# Lists and Pattern Matching
[head | tail] = [1, 2, 3, 4, 5]

# Functions
greet = fn name -> "Hello, #{name}!" end
greet.("World")

# Def with pattern matching
defmodule Math do
  def factorial(0), do: 1
  def factorial(n), do: n * factorial(n - 1)
end

# List Comprehension
squares = for x <- 1..10, do: x * x
evens = for x <- 1..20, x rem 2 == 0, do: x

# Map Operations
map_greet = fn x -> x * 2 end
Enum.map([1, 2, 3, 4, 5], map_greet)

# Pipe Operator
result = [1, 2, 3, 4, 5]
  |> Enum.map(&(&1 * 2))
  |> Enum.filter(&(&1 > 5))
  |> Enum.sum()

# Struct Definition
defmodule Person do
  defstruct name: "", age: 0
end

person = %Person{name: "Alice", age: 30}

# Case Statement
case age do
  x when x < 13 -> "Child"
  x when x < 18 -> "Teen"
  _ -> "Adult"
end

# Atoms
status = :ok
result = {:ok, "Success"}
