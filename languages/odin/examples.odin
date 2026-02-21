package main

import "core:fmt"
import "core:mem"

// Hello World
main :: proc() {
    fmt.println("Hello, World!")
}

// Variables
name := "Alice"
age : int = 30
pi :: 3.14159  // Constant

// Procedures
add :: proc(a, b: int) -> int {
    return a + b
}

// Multiple return values
swap :: proc(a, b: int) -> (int, int) {
    return b, a
}

// Named return values
divide :: proc(a, b: f64) -> (result: f64, ok: bool) {
    if b == 0 {
        return 0, false
    }
    return a / b, true
}

// Structs
Vector2 :: struct {
    x, y: f64,
}

length :: proc(v: Vector2) -> f64 {
    return math.sqrt(v.x*v.x + v.y*v.y)
}

// Unions
Value :: union {
    int,
    f64,
    string,
}

// Enumerations
Status :: enum {
    Pending,
    Active,
    Completed,
}

// Bit sets
Permissions :: bit_set[enum {
    Read,
    Write,
    Execute,
}]

// Arrays
arr := [5]int{1, 2, 3, 4, 5}
slice := arr[1:3]

// Dynamic arrays
dynamic: [dynamic]int
append(&dynamic, 1)
append(&dynamic, 2, 3, 4)

// Maps
scores: map[string]int
scores["Alice"] = 100
delete_key(&scores, "Alice")

// Pointers
x: int = 42
p := &x
p^ = 100  // Dereference

// Slices
print_slice :: proc(s: []int) {
    for v in s {
        fmt.println(v)
    }
}

// Context
// Implicit context parameter for allocator, logger, etc.

// Defer
defer_example :: proc() {
    defer fmt.println("Second")
    fmt.println("First")
}

// Panic/Recover
may_panic :: proc() {
    panic("Something went wrong")
}

// Explicit allocation
arena: mem.Arena
mem.arena_init(&arena, make([]byte, 1024))
defer mem.arena_destroy(&arena)

arena_allocator := mem.arena_allocator(&arena)

// Custom allocators
data, err := mem.make_slice([]byte, 100, allocator = arena_allocator)

// Compile-time execution
// when statements for conditional compilation
when ODIN_OS == .Windows {
    fmt.println("Windows")
} else when ODIN_OS == .Linux {
    fmt.println("Linux")
}

// Foreign function interface
foreign import libc "system:c"

foreign libc {
    printf :: proc(fmt: cstring, #c_vararg args: ..any) -> int ---
}

// Attributes
@(optimization_mode="speed")
fast_proc :: proc() {
    // Optimized for speed
}

@(optimization_mode="size")
small_proc :: proc() {
    // Optimized for size
}

// Vectors (SIMD)
v1 := #simd[4]f32{1, 2, 3, 4}
v2 := #simd[4]f32{5, 6, 7, 8}
v3 := v1 + v2

// Matrix types
mat: matrix[4, 4]f32

// SOA (Structure of Arrays)
Particle :: struct {
    position: Vector3,
    velocity: Vector3,
    mass: f32,
}

// AOS (Array of Structures)
particles_aos: []Particle

// SOA
particles_soa: #soa[]Particle

// Bounded polymorphism
print_any :: proc(x: any) {
    fmt.printf("%v\n", x)
}