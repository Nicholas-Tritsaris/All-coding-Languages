#include <stdio.h>
#include <stdlib.h>
#include <string.h>

// Hello World
int main() {
    printf("Hello, World!\n");
    return 0;
}

// Variables
int age = 30;
float pi = 3.14159;
char name[] = "Alice";

// Constants
#define MAX_SIZE 100
const int MIN_SIZE = 10;

// Functions
int add(int a, int b) {
    return a + b;
}

// Void function
void greet(const char* name) {
    printf("Hello, %s!\n", name);
}

// Structs
typedef struct {
    char name[50];
    int age;
} Person;

void introduce(Person p) {
    printf("I'm %s, %d years old\n", p.name, p.age);
}

// Pointers
int x = 42;
int* ptr = &x;
printf("Value: %d, Address: %p\n", *ptr, (void*)ptr);

// Arrays
int numbers[5] = {1, 2, 3, 4, 5};
int matrix[3][3] = {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}};

// Strings
char str1[20] = "Hello";
char str2[20] = "World";
strcat(str1, " ");
strcat(str1, str2);

// Dynamic Memory
int* arr = (int*)malloc(5 * sizeof(int));
if (arr == NULL) {
    printf("Memory allocation failed\n");
    return 1;
}
for (int i = 0; i < 5; i++) {
    arr[i] = i * 10;
}
free(arr);

// File I/O
FILE* file = fopen("data.txt", "r");
if (file != NULL) {
    char buffer[100];
    while (fgets(buffer, sizeof(buffer), file)) {
        printf("%s", buffer);
    }
    fclose(file);
}

// Function Pointers
int operation(int a, int b, int (*func)(int, int)) {
    return func(a, b);
}

int multiply(int a, int b) { return a * b; }
int result = operation(5, 3, multiply);

// Enums
enum Color { RED, GREEN, BLUE };
enum Color favorite = BLUE;

// Bitwise Operations
unsigned int flags = 0;
flags |= 1 << 0;  // Set bit 0
flags &= ~(1 << 1); // Clear bit 1
if (flags & (1 << 0)) { /* bit 0 is set */ }

// Preprocessor Directives
#ifdef DEBUG
    printf("Debug mode\n");
#else
    printf("Release mode\n");
#endif

// Typedef
typedef unsigned int uint;
typedef struct Node {
    int data;
    struct Node* next;
} Node;

// Linked List Node
Node* createNode(int data) {
    Node* newNode = (Node*)malloc(sizeof(Node));
    newNode->data = data;
    newNode->next = NULL;
    return newNode;
}