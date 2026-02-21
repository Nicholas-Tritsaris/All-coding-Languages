// Basic Types
let name: string = "Alice";
let age: number = 30;
let isActive: boolean = true;
let anything: any = "could be anything";

// Arrays
let numbers: number[] = [1, 2, 3, 4, 5];
let names: Array<string> = ["Alice", "Bob"];

// Tuples
let person: [string, number] = ["Alice", 30];

// Enums
enum Color {
    Red,
    Green,
    Blue
}
let c: Color = Color.Green;

// Functions
function add(a: number, b: number): number {
    return a + b;
}

// Arrow functions with types
const multiply = (x: number, y: number): number => x * y;

// Optional and Default Parameters
function greet(name: string, greeting: string = "Hello"): string {
    return `${greeting}, ${name}!`;
}

// Interfaces
interface Person {
    name: string;
    age: number;
    email?: string; // Optional
}

const alice: Person = {
    name: "Alice",
    age: 30
};

// Classes
class Employee implements Person {
    constructor(
        public name: string,
        public age: number,
        private salary: number
    ) {}
    
    getSalary(): number {
        return this.salary;
    }
}

// Generics
function identity<T>(arg: T): T {
    return arg;
}

let output = identity<string>("myString");

// Generic Interfaces
interface GenericResponse<T> {
    data: T;
    status: number;
}

// Union Types
type StringOrNumber = string | number;
let value: StringOrNumber = "hello";
value = 42;

// Type Aliases
type Point = {
    x: number;
    y: number;
};

// Intersection Types
type Employee = Person & {
    employeeId: number;
};

// Literal Types
type Direction = "north" | "south" | "east" | "west";
let direction: Direction = "north";

// Null and Undefined
let maybeString: string | null = null;
maybeString = "Hello";

// Type Assertions
let someValue: unknown = "this is a string";
let strLength: number = (someValue as string).length;

// Interfaces with Methods
interface Animal {
    name: string;
    makeSound(): void;
}

class Dog implements Animal {
    constructor(public name: string) {}
    
    makeSound() {
        console.log("Woof!");
    }
}

// Abstract Classes
abstract class Shape {
    abstract getArea(): number;
    
    printArea() {
        console.log(`Area: ${this.getArea()}`);
    }
}

// Modules
// math.ts
export const PI = 3.14159;
export function add(x: number, y: number): number {
    return x + y;
}

// main.ts
import { PI, add } from './math';

// Decorators
function log(target: any, key: string, descriptor: PropertyDescriptor) {
    const original = descriptor.value;
    descriptor.value = function(...args: any[]) {
        console.log(`Calling ${key} with`, args);
        return original.apply(this, args);
    };
}

class Calculator {
    @log
    add(a: number, b: number) {
        return a + b;
    }
}

// Utility Types
interface Todo {
    title: string;
    description: string;
    completed: boolean;
}

type TodoPreview = Pick<Todo, "title" | "completed">;
type TodoInfo = Omit<Todo, "completed">;
type PartialTodo = Partial<Todo>;
type ReadonlyTodo = Readonly<Todo>;