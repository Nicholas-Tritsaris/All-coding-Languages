package main

import (
    "fmt"
    "time"
)

// Hello World
func main() {
    fmt.Println("Hello, World!")
}

// Variables
var name string = "Alice"
age := 30 // Short declaration

// Constants
const Pi = 3.14159

// Functions
func greet(name string) string {
    return fmt.Sprintf("Hello, %s!", name)
}

// Multiple returns
func swap(a, b string) (string, string) {
    return b, a
}

// Structs
type Person struct {
    Name string
    Age  int
}

func (p Person) Introduce() {
    fmt.Printf("I'm %s, %d years old\n", p.Name, p.Age)
}

// Interfaces
type Animal interface {
    Speak() string
}

type Dog struct {
    Name string
}

func (d Dog) Speak() string {
    return "Woof!"
}

// Slices
numbers := []int{1, 2, 3, 4, 5}
numbers = append(numbers, 6)

// Maps
ages := map[string]int{
    "Alice": 30,
    "Bob":   25,
}

// Goroutines
func say(s string) {
    for i := 0; i < 5; i++ {
        time.Sleep(100 * time.Millisecond)
        fmt.Println(s)
    }
}

func main() {
    go say("world")
    say("hello")
}

// Channels
ch := make(chan int)
go func() {
    ch <- 42
}()
value := <-ch

// Select
select {
case msg1 := <-ch1:
    fmt.Println("Received", msg1)
case msg2 := <-ch2:
    fmt.Println("Received", msg2)
case <-time.After(time.Second):
    fmt.Println("Timeout")
}

// Error Handling
func divide(a, b float64) (float64, error) {
    if b == 0 {
        return 0, fmt.Errorf("cannot divide by zero")
    }
    return a / b, nil
}

// Defer
func readFile() {
    f, err := os.Open("file.txt")
    if err != nil {
        return
    }
    defer f.Close()
    
    // Process file
}

// Panic & Recover
func mayPanic() {
    panic("a problem")
}

func main() {
    defer func() {
        if r := recover(); r != nil {
            fmt.Println("Recovered from", r)
        }
    }()
    mayPanic()
}