// Hello World
void main() {
  print('Hello, World!');
}

// Variables
var name = 'Alice';
String explicit = 'Hello';
final immutable = 42;  // Runtime constant
const compileTime = 'constant';  // Compile-time constant

// Null safety
String? nullable;
String nonNull = 'value';
nullable = 'now has value';

// Late initialization
late String willBeInitialized;

// Functions
String greet(String name) {
  return 'Hello, $name!';
}

// Arrow syntax
int add(int a, int b) => a + b;

// Named parameters
void createUser({required String name, int age = 0}) {
  print('$name is $age years old');
}

// Optional positional
void printNumbers(int a, [int? b, int? c]) {
  print('$a, $b, $c');
}

// Classes
class Person {
  String name;
  int age;
  
  Person(this.name, this.age);
  
  void introduce() {
    print('I\'m $name, $age years old');
  }
  
  // Named constructor
  Person.guest() : name = 'Guest', age = 0;
  
  // Factory constructor
  factory Person.fromJson(Map<String, dynamic> json) {
    return Person(json['name'], json['age']);
  }
}

// Inheritance
class Student extends Person {
  String major;
  
  Student(String name, int age, this.major) : super(name, age);
  
  @override
  void introduce() {
    super.introduce();
    print('Studying $major');
  }
}

// Mixins
mixin Walkable {
  void walk() => print('Walking');
}

class Human with Walkable {}

// Abstract classes
abstract class Animal {
  void makeSound();
}

// Interfaces (implicit)
class Dog implements Animal {
  @override
  void makeSound() => print('Woof!');
}

// Enums
enum Status { pending, active, completed }

// Extension methods
extension StringExtension on String {
  String capitalize() {
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}

// Generics
class Box<T> {
  T value;
  Box(this.value);
}

// Collections
var list = [1, 2, 3, 4, 5];
var set = {1, 2, 3};
var map = {'name': 'Alice', 'age': 30};

// Spread operators
var moreNumbers = [0, ...list, 6];
var nullableList = [1, 2, ...?maybeNull];

// Collection if/for
var evens = [for (var n in list) if (n.isEven) n];

// Async/await
Future<String> fetchData() async {
  await Future.delayed(Duration(seconds: 1));
  return 'Data';
}

void main() async {
  var data = await fetchData();
  print(data);
  
  // Streams
  await for (var value in stream) {
    print(value);
  }
}

// Exception handling
try {
  throw Exception('Error');
} catch (e) {
  print('Caught: $e');
} finally {
  print('Cleanup');
}

// Typedef
typedef IntList = List<int>;
typedef Compare<T> = int Function(T a, T b);

// Callable classes
class WannabeFunction {
  String call(String a, String b) => '$a $b';
}

var wf = WannabeFunction();
var out = wf('Hello', 'World');

// Records (Dart 3)
var record = ('first', a: 2, b: true, 'last');
(String, int) swap((String, int) record) {
  var (name, age) = record;
  return (age, name);
}

// Pattern matching (Dart 3)
switch (obj) {
  case [1, 2, 3]:
    print('List');
  case {'a': int x}:
    print('Map with int $x');
  case Person(name: var n):
    print('Person $n');
}

// Futures and Streams
Stream<int> countStream(int to) async* {
  for (int i = 1; i <= to; i++) {
    yield i;
  }
}