void main() {
    print("Hello, World!\n");
}

// Variables
string name = "Vala";
int number = 42;

// Functions
int add(int a, int b) {
    return a + b;
}

// Classes
class Person : Object {
    public string name { get; set; }
    public int age { get; set; }
    
    public void display() {
        print(@"$name is $age years old\n");
    }
}

// Properties
class Counter : Object {
    private int _count = 0;
    
    public int count {
        get { return _count; }
        set { _count = value; }
    }
}