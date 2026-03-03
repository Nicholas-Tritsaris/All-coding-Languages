import gleam/io

pub fn main() {
  io.println("Hello, World!")
}

// Variables
const name = "Gleam"
const number = 42

// Functions
pub fn add(a: Int, b: Int) -> Int {
  a + b
}

// Type signatures
pub fn double(x: Int) -> Int {
  x * 2
}

// Pattern matching
pub fn describe(x: Int) -> String {
  case x {
    0 -> "Zero"
    1 | 2 | 3 -> "Small"
    _ -> "Large"
  }
}

// Higher-order function
pub fn map(list: List(Int), f: fn(Int) -> Int) -> List(Int) {
  case list {
    [] -> []
    [head, ..tail] -> [f(head), ..map(tail, f)]
  }
}