# Hello World
print("Hello, World!")

# Variables and Data Types
name = "Alice"
age = 30
pi = 3.14159
is_valid = True

# List Comprehension
squares = [x**2 for x in range(10)]

# Function Definition
def greet(name):
    return f"Hello, {name}!"

# Class Example
class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age
    
    def introduce(self):
        return f"I'm {self.name}, {self.age} years old"

# Dictionary
user = {
    "name": "Bob",
    "email": "bob@example.com",
    "active": True
}

# File Handling
with open("file.txt", "r") as f:
    content = f.read()

# Exception Handling
try:
    result = 10 / 0
except ZeroDivisionError:
    print("Cannot divide by zero")

# Decorator
def timer(func):
    import time
    def wrapper(*args, **kwargs):
        start = time.time()
        result = func(*args, **kwargs)
        print(f"Time: {time.time() - start}")
        return result
    return wrapper

@timer
def slow_function():
    import time
    time.sleep(1)
    return "Done"

# Generator
def fibonacci(n):
    a, b = 0, 1
    for _ in range(n):
        yield a
        a, b = b, a + b

# Lambda
multiply = lambda x, y: x * y

# Map/Filter
numbers = [1, 2, 3, 4, 5]
evens = list(filter(lambda x: x % 2 == 0, numbers))
doubled = list(map(lambda x: x * 2, numbers))