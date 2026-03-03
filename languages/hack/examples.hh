<?hh
echo "Hello, World!\n";

function add(int $a, int $b): int {
  return $a + $b;
}

class User {
  private string $name;
  private int $age;
  
  public function __construct(string $name, int $age) {
    $this->name = $name;
    $this->age = $age;
  }
}

async function fetch_data(): Awaitable<string> {
  return "data";
}

type Point = shape('x' => float, 'y' => float);

Vector $vec = Vector {1, 2, 3};