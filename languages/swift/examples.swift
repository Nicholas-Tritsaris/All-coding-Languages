// Hello World
print("Hello, World!")

// Variables
var name = "Alice"
let age = 30  // Constant
var inferred = 42  // Type inferred
var explicit: String = "Hello"

// Optionals
var optionalName: String? = nil
optionalName = "Bob"

// Unwrapping
if let unwrapped = optionalName {
    print("Name is \(unwrapped)")
}

// Guard
func greet(person: String?) {
    guard let name = person else {
        print("No name provided")
        return
    }
    print("Hello, \(name)")
}

// Nil Coalescing
let displayName = optionalName ?? "Anonymous"

// Collections
var numbers = [1, 2, 3, 4, 5]
numbers.append(6)

var dict = ["name": "Alice", "age": "30"]
dict["city"] = "NYC"

// Sets
var uniqueNumbers: Set = [1, 2, 3, 3, 3]  // {1, 2, 3}

// Functions
func greet(name: String) -> String {
    return "Hello, \(name)!"
}

// Named parameters
func add(a: Int, b: Int) -> Int {
    return a + b
}
let sum = add(a: 5, b: 3)

// Argument labels
func greet(person name: String, from city: String) -> String {
    return "Hello \(name) from \(city)"
}

// Closures
let doubled = numbers.map { $0 * 2 }

// Trailing closure
let sorted = numbers.sorted { $0 > $1 }

// Structs (Value types)
struct Point {
    var x: Double
    var y: Double
    
    func distance(to other: Point) -> Double {
        let dx = x - other.x
        let dy = y - other.y
        return sqrt(dx*dx + dy*dy)
    }
}

// Classes (Reference types)
class Person {
    var name: String
    var age: Int
    
    init(name: String, age: Int) {
        self.name = name
        self.age = age
    }
    
    func introduce() {
        print("I'm \(name), \(age) years old")
    }
}

// Inheritance
class Student: Person {
    var grade: Int
    
    init(name: String, age: Int, grade: Int) {
        self.grade = grade
        super.init(name: name, age: age)
    }
    
    override func introduce() {
        super.introduce()
        print("I'm in grade \(grade)")
    }
}

// Protocols
protocol Drawable {
    func draw()
}

class Circle: Drawable {
    func draw() {
        print("Drawing circle")
    }
}

// Extensions
extension Int {
    func squared() -> Int {
        return self * self
    }
}
print(5.squared())

// Enums
enum Direction {
    case north, south, east, west
}

enum Status {
    case success(data: String)
    case failure(error: String)
}

// Switch
let direction = Direction.north
switch direction {
case .north:
    print("Going north")
case .south:
    print("Going south")
default:
    print("Other direction")
}

// Error Handling
enum ValidationError: Error {
    case tooShort
    case invalidCharacters
}

func validate(username: String) throws {
    if username.count < 5 {
        throw ValidationError.tooShort
    }
}

do {
    try validate(username: "ab")
} catch ValidationError.tooShort {
    print("Username too short")
} catch {
    print("Unknown error")
}

// Generics
func swap<T>(_ a: inout T, _ b: inout T) {
    let temp = a
    a = b
    b = temp
}

// Type Constraints
func findIndex<T: Equatable>(of value: T, in array: [T]) -> Int? {
    for (index, item) in array.enumerated() {
        if item == value {
            return index
        }
    }
    return nil
}

// Access Control
public class PublicClass {}
internal class InternalClass {}  // Default
fileprivate class FilePrivateClass {}
private class PrivateClass {}