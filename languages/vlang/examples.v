fn main() {
    println('Hello, World!')
}

// Variables
name := 'V'
number := 42

// Functions
fn add(a int, b int) int {
    return a + b
}

// Arrays
mut numbers := [1, 2, 3, 4, 5]!
println(numbers)

// Structs
struct Person {
    name string
    age int
}

mut person := Person{
    name: 'John'
    age: 30
}

// Loops
for i in 0..5 {
    println(i)
}

// Match
match person.age {
    0...18 { println('Minor') }
    else { println('Adult') }
}