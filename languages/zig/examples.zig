const std = @import("std");

// Hello World
pub fn main() void {
    std.debug.print("Hello, World!\n", .{});
}

// Variables
const constant: i32 = 5;
var variable: u32 = 5000;

// Arrays
const array = [5]u8{ 'h', 'e', 'l', 'l', 'o' };
const length = array.len;

// Slices
const slice = array[0..3];

// Functions
fn add(a: i32, b: i32) i32 {
    return a + b;
}

// Error union
fn mayFail() !void {
    return error.SomeError;
}

// Structs
const Point = struct {
    x: f32,
    y: f32,
    
    fn distance(self: Point, other: Point) f32 {
        const dx = self.x - other.x;
        const dy = self.y - other.y;
        return std.math.sqrt(dx * dx + dy * dy);
    }
};

// Enums
const Status = enum {
    ok,
    not_found,
    error,
};

// Unions
const Payload = union {
    int: i64,
    float: f64,
    string: []const u8,
};

// Tagged union
const Value = union(enum) {
    int: i64,
    float: f64,
    string: []const u8,
};

// Optionals
var maybe_number: ?i32 = null;
maybe_number = 42;

// Error handling
fn divide(a: f32, b: f32) !f32 {
    if (b == 0) return error.DivisionByZero;
    return a / b;
}

pub fn main() void {
    const result = divide(10, 2) catch |err| {
        std.debug.print("Error: {}\n", .{err});
        return;
    };
    std.debug.print("Result: {}\n", .{result});
}

// Defer
fn deferExample() void {
    defer std.debug.print("Second\n", .{});
    std.debug.print("First\n", .{});
}

// Errdefer (on error)
fn errdeferExample() !void {
    errdefer std.debug.print("An error occurred\n", .{});
    try mayFail();
}

// Comptime
fn Matrix(comptime T: type, comptime width: comptime_int, comptime height: comptime_int) type {
    return [height][width]T;
}

// Pointers
var x: i32 = 42;
var ptr: *i32 = &x;
ptr.* = 100;

// Slices
fn printSlice(s: []const u8) void {
    std.debug.print("{s}\n", .{s});
}

// Allocators
pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    const memory = try allocator.alloc(u8, 100);
    defer allocator.free(memory);
}

// Build modes
// zig build-exe main.zig -O ReleaseFast
// zig build-exe main.zig -O ReleaseSafe
// zig build-exe main.zig -O Debug

// C interop
const c = @cImport({
    @cInclude("stdio.h");
});

// Inline assembly
fn getCpuFeatures() u32 {
    return asm ("mov eax, 1"
        : [ret] "={eax}" (-> u32),
        :
        : "eax"
    );
}

// Async (experimental)
const std = @import("std");

fn fetchData() ![]const u8 {
    // Simulated async operation
    return "data";
}