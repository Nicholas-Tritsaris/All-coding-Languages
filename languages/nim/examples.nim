# Hello World
echo "Hello, World!"

# Variables
var name = "Alice"
let age = 30  # Immutable
const Pi = 3.14159  # Compile-time constant

# Type annotations
var count: int = 0
var greeting: string = "Hello"

# Procedures
proc greet(name: string): string =
  result = "Hello, " & name & "!"

# Default parameters
proc greetWithDefault(name: string = "Guest"): string =
  "Hello, " & name

# Named arguments
greetWithDefault(name = "Alice")

# Tuples
let person = (name: "Alice", age: 30)
echo person.name

# Arrays
let numbers = [1, 2, 3, 4, 5]
let matrix: array[3, array[3, int]] = [
  [1, 2, 3],
  [4, 5, 6],
  [7, 8, 9]
]

# Sequences (dynamic arrays)
var dynamic: seq[int] = @[1, 2, 3]
dynamic.add(4)
dynamic.delete(0)

# Objects
type
  Person = object
    name: string
    age: int

var p = Person(name: "Alice", age: 30)

# Methods (dynamic dispatch)
type
  Animal = ref object of RootObj
  Dog = ref object of Animal

method makeSound(a: Animal) {.base.} =
  echo "Some sound"

method makeSound(d: Dog) =
  echo "Woof!"

# Inheritance
type
  Student = ref object of Person
    grade: int

# Case objects (variants)
type
  NodeKind = enum nkInt, nkFloat, nkString
  Node = object
    case kind: NodeKind
    of nkInt: intVal: int
    of nkFloat: floatVal: float
    of nkString: strVal: string

# Enums
type
  Color = enum
    Red, Green, Blue

# Sets
var primaryColors: set[Color] = {Red, Green, Blue}

# Ranges
var r: range[0..100] = 50

# Distinct types
type
  Dollars = distinct int
  Euros = distinct int

# Templates (hygienic macros)
template debug(stmt: untyped) =
  echo "Executing: ", astToStr(stmt)
  stmt

# Generics
proc max[T](a, b: T): T =
  if a > b: a else: b

# Concepts (type classes)
proc printSorted[T: Comparable](arr: openArray[T]) =
  echo sorted(arr)

# Iterators
iterator countup(a, b: int): int =
  var res = a
  while res <= b:
    yield res
    inc(res)

for i in countup(1, 10):
  echo i

# Exception handling
try:
  raise newException(ValueError, "An error")
except ValueError as e:
  echo "Caught: ", e.msg
finally:
  echo "Cleanup"

# FFI (C interop)
proc printf(format: cstring) {.varargs, importc, header: "<stdio.h>".}

# Pragmas
proc fastProc {.inline.} =
  echo "Fast!"

# Compile-time execution
const factorial = proc(n: int): int =
  result = 1
  for i in 2..n:
    result *= i

# Metaprogramming
import macros

macro unless(condition: bool, body: untyped): untyped =
  result = newIfStmt((newCall("not", condition), body))

unless false:
  echo "This will print"

# Async
import asyncdispatch

proc asyncTask(): Future[string] {.async.} =
  await sleepAsync(1000)
  result = "Done"

# Memory management
# Default is garbage collected, but can use manual or ARC/ORC