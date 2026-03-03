print("Hello, World!")

# Variables
name = "Mojo"
number = 42

# Functions
fn add(a: Int, b: Int) -> Int:
    return a + b

# Structs
@register
struct Vector:
    var x: Float32
    var y: Float32
    var z: Float32
    
    fn __init__(inout self, x: Float32, y: Float32, z: Float32):
        self.x = x
        self.y = y
        self.z = z

# Decorators
@vectorize
fn multiply(a: Float32, b: Float32) -> Float32:
    return a * b

# Performance optimization
fn main():
    v = Vector(1.0, 2.0, 3.0)
    print(v.x)