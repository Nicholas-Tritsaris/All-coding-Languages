disp("Hello, World!")

// Variables
name = "Scilab"
number = 42

// Vectors and matrices
v = [1 2 3 4 5]
m = [1 2 3; 4 5 6; 7 8 9]

// Matrix operations
result = m * v'

// Functions
function y = add(a, b)
    y = a + b
endfunction

// Loops
for i = 1:10
    disp(i)
end

// Array operations
arr = [1, 2, 3, 4, 5]
squared = arr .^ 2

// Linear algebra
A = [1 2; 3 4]
eigenvalues = spec(A)