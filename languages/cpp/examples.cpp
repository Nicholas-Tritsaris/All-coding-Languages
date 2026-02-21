#include <iostream>
#include <vector>
#include <string>
#include <memory>

// Hello World
int main() {
    std::cout << "Hello, World!" << std::endl;
    return 0;
}

// Variables
int age = 30;
double pi = 3.14159;
std::string name = "Alice";
auto inferred = 42; // Type inference

// Constants
const int MAX_SIZE = 100;
constexpr int SQUARE(int x) { return x * x; }

// Functions
int add(int a, int b) {
    return a + b;
}

// Default parameters
void greet(std::string name = "Guest") {
    std::cout << "Hello, " << name << std::endl;
}

// Classes
class Person {
private:
    std::string name;
    int age;
    
public:
    Person(std::string n, int a) : name(n), age(a) {}
    
    void introduce() const {
        std::cout << "I'm " << name << ", " << age << " years old" << std::endl;
    }
    
    // Getter
    std::string getName() const { return name; }
};

// Inheritance
class Student : public Person {
private:
    std::string major;
    
public:
    Student(std::string n, int a, std::string m) 
        : Person(n, a), major(m) {}
    
    void study() {
        std::cout << getName() << " is studying " << major << std::endl;
    }
};

// Templates
template<typename T>
T max(T a, T b) {
    return (a > b) ? a : b;
}

// Vector
std::vector<int> numbers = {1, 2, 3, 4, 5};
numbers.push_back(6);

// Range-based for loop
for (const auto& num : numbers) {
    std::cout << num << " ";
}

// Smart Pointers
std::unique_ptr<Person> person = std::make_unique<Person>("Bob", 25);
person->introduce();

// Shared pointer
std::shared_ptr<int> ptr1 = std::make_shared<int>(42);
std::shared_ptr<int> ptr2 = ptr1;

// Lambda expressions
auto multiply = [](int a, int b) { return a * b; };
std::cout << multiply(5, 3) << std::endl;

// STL Algorithms
#include <algorithm>
std::sort(numbers.begin(), numbers.end());
auto it = std::find(numbers.begin(), numbers.end(), 3);

// Exception Handling
try {
    throw std::runtime_error("Something went wrong");
} catch (const std::exception& e) {
    std::cerr << "Error: " << e.what() << std::endl;
}

// Namespaces
namespace Math {
    int add(int a, int b) { return a + b; }
}

// Enum class
enum class Color { Red, Green, Blue };
Color c = Color::Red;

// Move semantics
std::vector<int> createVector() {
    std::vector<int> v = {1, 2, 3};
    return v; // Move, not copy
}