fn Main() -> i32 {
  Print("Hello World!");
  return 0;
}

// Variables
var name: auto = "Carbon";
var number: i32 = 42;

// Functions
fn Add(a: i32, b: i32) -> i32 {
  return a + b;
}

// Classes
class Person {
  var name: String;
  var age: i32;
  
  fn Display() {
    Print("{0} is {1}", name, age);
  }
}

// Generic
fn Max(a: auto, b: auto) -> auto {
  return a > b ? a : b;
}

// Pattern matching
match value {
  0 => { Print("Zero"); }
  else => { Print("Non-zero"); }
}