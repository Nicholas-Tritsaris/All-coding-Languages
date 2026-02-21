// Hello World
public class Main {
    public static void main(String[] args) {
        System.out.println("Hello, World!");
    }
}

// Variables
String name = "Alice";
int age = 30;
double pi = 3.14159;
final int MAX_SIZE = 100; // Constant

// Classes
public class Person {
    private String name;
    private int age;
    
    public Person(String name, int age) {
        this.name = name;
        this.age = age;
    }
    
    public void introduce() {
        System.out.println("I'm " + name + ", " + age + " years old");
    }
    
    // Getters and Setters
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
}

// Inheritance
public class Student extends Person {
    private String major;
    
    public Student(String name, int age, String major) {
        super(name, age);
        this.major = major;
    }
    
    @Override
    public void introduce() {
        super.introduce();
        System.out.println("I'm studying " + major);
    }
}

// Interfaces
public interface Drawable {
    void draw();
    default void print() {
        System.out.println("Printing...");
    }
}

// Abstract Classes
public abstract class Animal {
    protected String name;
    
    public abstract void makeSound();
    
    public void sleep() {
        System.out.println(name + " is sleeping");
    }
}

// Collections
import java.util.*;
List<String> list = new ArrayList<>();
list.add("Apple");
list.add("Banana");

Set<Integer> set = new HashSet<>();
Map<String, Integer> map = new HashMap<>();
map.put("Alice", 30);

// Streams
list.stream()
    .filter(s -> s.startsWith("A"))
    .map(String::toUpperCase)
    .forEach(System.out::println);

// Exception Handling
try {
    int result = 10 / 0;
} catch (ArithmeticException e) {
    System.out.println("Error: " + e.getMessage());
} finally {
    System.out.println("Cleanup code");
}

// Generics
public class Box<T> {
    private T content;
    
    public void set(T content) { this.content = content; }
    public T get() { return content; }
}

Box<String> stringBox = new Box<>();
Box<Integer> intBox = new Box<>();

// Enums
public enum Day {
    SUNDAY, MONDAY, TUESDAY, WEDNESDAY, 
    THURSDAY, FRIDAY, SATURDAY
}

// Lambda Expressions
Runnable runnable = () -> System.out.println("Running");
list.forEach(item -> System.out.println(item));

// Method References
list.forEach(System.out::println);

// Optional
import java.util.Optional;
Optional<String> optional = Optional.of("Hello");
optional.ifPresent(System.out::println);

// Threads
Thread thread = new Thread(() -> {
    System.out.println("Running in thread");
});
thread.start();

// Synchronized
public synchronized void increment() {
    counter++;
}

// Records (Java 14+)
public record Point(int x, int y) {}

// Switch Expressions
String result = switch (day) {
    case MONDAY, FRIDAY -> "Busy day";
    case SATURDAY, SUNDAY -> "Weekend";
    default -> "Regular day";
};