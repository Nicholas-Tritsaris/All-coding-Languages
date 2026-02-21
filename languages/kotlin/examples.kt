// Hello World
fun main() {
    println("Hello, World!")
}

// Variables
val name = "Alice"  // Immutable
var age = 30       // Mutable
val explicit: String = "Hello"

// Null Safety
var nullable: String? = null
val length = nullable?.length ?: 0  // Elvis operator

// Safe call
nullable?.let {
    println(it.length)
}

// Functions
fun greet(name: String): String {
    return "Hello, $name!"
}

// Single expression
fun add(a: Int, b: Int) = a + b

// Default parameters
fun greetWithDefault(name: String = "Guest") = "Hello, $name!"

// Named arguments
greetWithDefault(name = "Alice")

// Classes
class Person(val name: String, var age: Int) {
    fun introduce() {
        println("I'm $name, $age years old")
    }
}

// Data Classes
data class User(val name: String, val email: String)

val user = User("Alice", "alice@example.com")
val copy = user.copy(email = "new@example.com")

// Inheritance
open class Animal(val name: String) {
    open fun makeSound() {
        println("$name makes a sound")
    }
}

class Dog(name: String) : Animal(name) {
    override fun makeSound() {
        println("$name barks")
    }
}

// Interfaces
interface Drawable {
    fun draw()
    fun print() {  // Default implementation
        println("Printing...")
    }
}

// Sealed Classes
sealed class Result
class Success(val data: String) : Result()
class Error(val message: String) : Result()

// Collections
val list = listOf(1, 2, 3, 4, 5)
val mutableList = mutableListOf(1, 2, 3)
val set = setOf(1, 2, 3)
val map = mapOf("a" to 1, "b" to 2)

// Extension Functions
fun String.addExclamation(): String = this + "!"
println("Hello".addExclamation())

// Higher-Order Functions
fun operate(a: Int, b: Int, operation: (Int, Int) -> Int): Int {
    return operation(a, b)
}
val sum = operate(5, 3) { x, y -> x + y }

// Lambdas
val doubled = list.map { it * 2 }
val evens = list.filter { it % 2 == 0 }

// Scope Functions
val person = Person("Alice", 30).apply {
    age = 31
}

val name = person.run {
    "Name: $name"
}

with(person) {
    println(name)
}

// When expression
fun describe(obj: Any): String = when (obj) {
    is String -> "String of length ${obj.length}"
    is Int -> "Integer"
    else -> "Unknown"
}

// Ranges
for (i in 1..5) println(i)
for (i in 1 until 5) println(i)
for (i in 5 downTo 1) println(i)
for (i in 1..10 step 2) println(i)

// Exception Handling
try {
    val result = 10 / 0
} catch (e: ArithmeticException) {
    println("Error: ${e.message}")
} finally {
    println("Cleanup")
}

// Type Casting
val obj: Any = "Hello"
if (obj is String) {
    println(obj.length)  // Smart cast
}

// Generics
class Box<T>(val item: T)
val stringBox = Box("Hello")
val intBox = Box(42)

// Inline Functions
inline fun <T> measureTime(block: () -> T): T {
    val start = System.currentTimeMillis()
    return block().also {
        println("Time: ${System.currentTimeMillis() - start}ms")
    }
}

// Coroutines (async)
import kotlinx.coroutines.*

suspend fun fetchData(): String {
    delay(1000)
    return "Data"
}

fun main() = runBlocking {
    val data = async { fetchData() }
    println(data.await())
}

// Destructuring
val (x, y) = Pair(1, 2)
val user = User("Alice", "email")
val (n, e) = user

// Companion Objects
class MyClass {
    companion object {
        fun create() = MyClass()
    }
}
val instance = MyClass.create()