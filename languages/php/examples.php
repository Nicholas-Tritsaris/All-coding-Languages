<?php
// Hello World
echo "Hello, World!";

// Variables
$name = "Alice";
$age = 30;
$pi = 3.14159;

// Constants
define("MAX_SIZE", 100);
const MIN_SIZE = 10;

// Arrays
$numbers = [1, 2, 3, 4, 5];
$assoc = [
    "name" => "Alice",
    "age" => 30
];

// Functions
function greet($name) {
    return "Hello, $name!";
}

// Type declarations (PHP 7+)
function add(int $a, int $b): int {
    return $a + $b;
}

// Classes
class Person {
    public $name;
    private $age;
    
    public function __construct($name, $age) {
        $this->name = $name;
        $this->age = $age;
    }
    
    public function introduce() {
        echo "I'm $this->name, $this->age years old";
    }
    
    // Getters/Setters
    public function getAge() {
        return $this->age;
    }
}

// Inheritance
class Student extends Person {
    private $grade;
    
    public function __construct($name, $age, $grade) {
        parent::__construct($name, $age);
        $this->grade = $grade;
    }
}

// Static methods
class Math {
    public static function add($a, $b) {
        return $a + $b;
    }
}
echo Math::add(5, 3);

// Interfaces
interface Drawable {
    public function draw();
}

// Traits
trait Loggable {
    public function log($message) {
        echo "[LOG] $message\n";
    }
}

class Service {
    use Loggable;
}

// Namespaces
namespace App\Models;

// Array functions
$filtered = array_filter($numbers, function($n) {
    return $n > 2;
});

$mapped = array_map(function($n) {
    return $n * 2;
}, $numbers);

$reduced = array_reduce($numbers, function($acc, $n) {
    return $acc + $n;
}, 0);

// String functions
$str = "Hello World";
$upper = strtoupper($str);
$length = strlen($str);
$parts = explode(" ", $str);

// Superglobals
// $_GET, $_POST, $_SESSION, $_COOKIE, $_SERVER

// Form handling
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $name = htmlspecialchars($_POST['name'] ?? '');
}

// Database (PDO)
try {
    $pdo = new PDO("mysql:host=localhost;dbname=test", "user", "pass");
    $stmt = $pdo->query("SELECT * FROM users");
    $users = $stmt->fetchAll(PDO::FETCH_ASSOC);
} catch (PDOException $e) {
    echo "Error: " . $e->getMessage();
}

// Sessions
session_start();
$_SESSION['user'] = 'Alice';

// Cookies
setcookie("name", "Alice", time() + 3600);

// File handling
$content = file_get_contents("file.txt");
file_put_contents("output.txt", "Hello");

// Error handling
try {
    throw new Exception("Something went wrong");
} catch (Exception $e) {
    echo "Error: " . $e->getMessage();
}

// Null coalescing
$value = $maybeNull ?? "default";

// Spaceship operator
$a <=> $b;  // Returns -1, 0, or 1

// Anonymous classes
$obj = new class {
    public function sayHello() {
        return "Hello";
    }
};

// Generators
function xrange($start, $end) {
    for ($i = $start; $i <= $end; $i++) {
        yield $i;
    }
}

foreach (xrange(1, 100) as $num) {
    echo $num;
}

// Closures
$multiplier = 2;
$multiply = function($n) use ($multiplier) {
    return $n * $multiplier;
};
?>