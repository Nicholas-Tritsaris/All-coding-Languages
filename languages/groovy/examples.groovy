// Hello World
println "Hello, World!"

// Variables (dynamic typing)
def name = "Alice"
def age = 30
String greeting = "Hello, $name!"

// String Interpolation
def message = "I am $age years old"
def multiline = """
    Name: ${name}
    Age: ${age}
"""

// Lists
def fruits = ["apple", "banana", "cherry"]
println fruits[0]
fruits << "date"

// List Operations
def numbers = 1..10
def doubled = numbers.collect { it * 2 }
def evens = numbers.findAll { it % 2 == 0 }

// Maps
def person = [name: "Alice", age: 30, city: "NYC"]
println person.name
person.email = "alice@example.com"

// Closures
def greet = { name -> "Hello, $name!" }
println greet("World")

def add = { a, b -> a + b }
println add(5, 3)

// Methods
def factorial(n) {
  n <= 1 ? 1 : n * factorial(n - 1)
}

// Loops
for (i in 1..5) {
  println i
}

fruits.each { fruit ->
  println "Fruit: $fruit"
}

numbers.eachWithIndex { num, index ->
  println "$index: $num"
}

// Control Flow
if (age > 18) {
  println "Adult"
} else {
  println "Minor"
}

// Switch Statement
switch (name) {
  case "Alice":
    println "Found Alice"
    break
  case "Bob":
    println "Found Bob"
    break
  default:
    println "Unknown"
}

// Classes
class Person {
  String name
  int age
  
  def greet() {
    "Hello, I'm $name and I'm $age years old"
  }
}

def alice = new Person(name: "Alice", age: 30)
println alice.greet()
