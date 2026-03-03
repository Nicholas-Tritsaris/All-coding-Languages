// Hello World
console.log('Hello, World!');

// HTTP Server
const http = require('http');
const server = http.createServer((req, res) => {
  res.writeHead(200);
  res.end('Hello World');
});
server.listen(3000);

// File System
const fs = require('fs');
fs.readFile('file.txt', 'utf8', (err, data) => {
  if (err) throw err;
  console.log(data);
});

// Express.js
const express = require('express');
const app = express();
app.get('/', (req, res) => {
  res.send('Hello World');
});
app.listen(3000);

// Promises
const promise = new Promise((resolve, reject) => {
  resolve('Success');
});
promise.then(result => console.log(result));

// Async/Await
async function fetchData() {
  const response = await fetch('https://api.example.com/data');
  const data = await response.json();
  return data;
}

// Event Emitter
const EventEmitter = require('events');
const emitter = new EventEmitter();
emitter.on('event', () => console.log('Event fired'));
emitter.emit('event');