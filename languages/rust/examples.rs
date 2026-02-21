// Hello World
fn main() {
    println!("Hello, World!");
}

// Variables (immutable by default)
let name = "Alice";
let mut age = 30;
age = 31;

// Functions
fn greet(name: &str) -> String {
    format!("Hello, {}!", name)
}

// Structs
struct Person {
    name: String,
    age: u32,
}

impl Person {
    fn new(name: &str, age: u32) -> Self {
        Person {
            name: name.to_string(),
            age,
        }
    }
    
    fn introduce(&self) {
        println!("I'm {}, {} years old", self.name, self.age);
    }
}

// Enums
enum Message {
    Quit,
    Move { x: i32, y: i32 },
    Write(String),
}

// Pattern Matching
fn process_message(msg: Message) {
    match msg {
        Message::Quit => println!("Quitting"),
        Message::Move { x, y } => println!("Moving to {}, {}", x, y),
        Message::Write(text) => println!("Writing: {}", text),
    }
}

// Vectors
let mut numbers = vec![1, 2, 3, 4, 5];
numbers.push(6);

// Iterators
let doubled: Vec<i32> = numbers.iter().map(|x| x * 2).collect();

// Option<T>
fn find_index(arr: &[i32], target: i32) -> Option<usize> {
    arr.iter().position(|&x| x == target)
}

// Result<T, E>
fn divide(a: f64, b: f64) -> Result<f64, String> {
    if b == 0.0 {
        Err("Cannot divide by zero".to_string())
    } else {
        Ok(a / b)
    }
}

// Ownership & Borrowing
fn main() {
    let s1 = String::from("hello");
    let len = calculate_length(&s1);
    println!("Length of '{}' is {}", s1, len);
}

fn calculate_length(s: &String) -> usize {
    s.len()
}

// Traits
trait Drawable {
    fn draw(&self);
}

struct Circle;
impl Drawable for Circle {
    fn draw(&self) {
        println!("Drawing circle");
    }
}

// Generic Functions
fn largest<T: PartialOrd>(list: &[T]) -> &T {
    let mut largest = &list[0];
    for item in list {
        if item > largest {
            largest = item;
        }
    }
    largest
}

// Closures
let add_one = |x: i32| x + 1;
println!("{}", add_one(5));

// Threads
use std::thread;
let handle = thread::spawn(|| {
    println!("Running in new thread");
});
handle.join().unwrap();

// Channels
use std::sync::mpsc;
let (tx, rx) = mpsc::channel();
tx.send("Hello").unwrap();
let received = rx.recv().unwrap();