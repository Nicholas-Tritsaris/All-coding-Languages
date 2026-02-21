// Hello World
console.log("Hello, World!");

// Variables (ES6+)
const name = "Alice";
let age = 30;
var oldWay = "avoid this";

// Arrow Functions
const greet = (name) => `Hello, ${name}!`;

// Template Literals
const message = `Name: ${name}, Age: ${age}`;

// Array Methods
const numbers = [1, 2, 3, 4, 5];
const doubled = numbers.map(n => n * 2);
const evens = numbers.filter(n => n % 2 === 0);
const sum = numbers.reduce((a, b) => a + b, 0);

// Destructuring
const person = { name: "Bob", age: 25, city: "NYC" };
const { name: personName, age: personAge } = person;

// Spread Operator
const arr1 = [1, 2, 3];
const arr2 = [...arr1, 4, 5, 6];

// Classes
class Animal {
    constructor(name) {
        this.name = name;
    }
    
    speak() {
        console.log(`${this.name} makes a sound`);
    }
}

class Dog extends Animal {
    speak() {
        console.log(`${this.name} barks`);
    }
}

// Promises
const fetchData = () => {
    return new Promise((resolve, reject) => {
        setTimeout(() => resolve("Data loaded"), 1000);
    });
};

// Async/Await
async function getData() {
    try {
        const data = await fetchData();
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}

// Fetch API
fetch('https://api.example.com/data')
    .then(response => response.json())
    .then(data => console.log(data));

// Local Storage
localStorage.setItem('user', JSON.stringify({ name: "Alice" }));
const user = JSON.parse(localStorage.getItem('user'));

// Event Listener (Browser)
// document.getElementById('btn').addEventListener('click', () => {});

// Module Export/Import
// export const helper = () => {};
// import { helper } from './module.js';