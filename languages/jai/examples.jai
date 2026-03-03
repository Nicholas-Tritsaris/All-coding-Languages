main :: () {
    print("Hello, World!\n");
}

// Variables
name: string = "Jai";
number: int = 42;

// Functions
add :: (a: int, b: int) -> int {
    return a + b;
}

// Structs
Person :: struct {
    name: string;
    age: int;
}

person: Person;
person.name = "John";
person.age = 30;

// Arrays
numbers: [5]int = .[1, 2, 3, 4, 5];

// Loops
for i: 0..10 {
    print("%\n", i);
}

// #for metaprogramming
#for CONSTANT: 1..10 {
    print("Constant: %\n", CONSTANT);
}