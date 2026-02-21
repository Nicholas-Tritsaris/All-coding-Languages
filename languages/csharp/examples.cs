using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

// Hello World
class Program
{
    static void Main(string[] args)
    {
        Console.WriteLine("Hello, World!");
    }
}

// Variables
string name = "Alice";
int age = 30;
double pi = 3.14159;
var inferred = 42;  // Type inference
const int MaxSize = 100;

// Classes
public class Person
{
    // Properties
    public string Name { get; set; }
    public int Age { get; set; }
    
    // Auto-implemented property with private setter
    public string Id { get; private set; }
    
    public Person(string name, int age)
    {
        Name = name;
        Age = age;
        Id = Guid.NewGuid().ToString();
    }
    
    public void Introduce()
    {
        Console.WriteLine($"I'm {Name}, {Age} years old");
    }
    
    // Expression-bodied member
    public bool IsAdult => Age >= 18;
}

// Inheritance
public class Student : Person
{
    public string Major { get; set; }
    
    public Student(string name, int age, string major) 
        : base(name, age)
    {
        Major = major;
    }
    
    public override void Introduce()
    {
        base.Introduce();
        Console.WriteLine($"Studying {Major}");
    }
}

// Interfaces
public interface IDrawable
{
    void Draw();
}

// Structs
public struct Point
{
    public int X { get; set; }
    public int Y { get; set; }
    
    public Point(int x, int y)
    {
        X = x;
        Y = y;
    }
}

// Enums
public enum Status
{
    Pending,
    Active,
    Completed
}

// Generics
public class Stack<T>
{
    private List<T> items = new List<T>();
    
    public void Push(T item) => items.Add(item);
    public T Pop()
    {
        var item = items[items.Count - 1];
        items.RemoveAt(items.Count - 1);
        return item;
    }
}

// LINQ
var numbers = new List<int> { 1, 2, 3, 4, 5 };
var evens = numbers.Where(n => n % 2 == 0).ToList();
var doubled = numbers.Select(n => n * 2).ToList();
var sum = numbers.Sum();

// Async/Await
public async Task<string> FetchDataAsync()
{
    await Task.Delay(1000);
    return "Data loaded";
}

// Exception Handling
try
{
    int result = 10 / 0;
}
catch (DivideByZeroException ex)
{
    Console.WriteLine($"Error: {ex.Message}");
}
finally
{
    Console.WriteLine("Cleanup");
}

// Null-coalescing
string name = maybeNull ?? "Default";

// Pattern Matching
object obj = 42;
if (obj is int i)
{
    Console.WriteLine($"It's an int: {i}");
}

// Switch expressions
var status = day switch
{
    DayOfWeek.Saturday or DayOfWeek.Sunday => "Weekend",
    DayOfWeek.Monday => "Monday blues",
    _ => "Regular day"
};

// Records (C# 9.0)
public record Point(int X, int Y);
var p1 = new Point(1, 2);
var p2 = p1 with { X = 3 };  // Non-destructive mutation

// Delegates and Events
public delegate void Notify();
public event Notify OnCompleted;

// Lambda expressions
Func<int, int, int> add = (a, b) => a + b;
Action<string> print = msg => Console.WriteLine(msg);

// Extension methods
public static class StringExtensions
{
    public static bool IsPalindrome(this string str)
    {
        var reversed = new string(str.Reverse().ToArray());
        return str == reversed;
    }
}

// Attributes
[Obsolete("Use NewMethod instead")]
public void OldMethod() { }

// Nullable reference types
string? maybeNull = null;
string notNull = "Definitely not null";

// Tuples
(string, int) person = ("Alice", 30);
var (name, age) = person;

// Local functions
int Fibonacci(int n)
{
    if (n <= 1) return n;
    return Fibonacci(n - 1) + Fibonacci(n - 2);
}