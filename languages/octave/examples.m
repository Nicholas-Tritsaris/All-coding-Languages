% Hello World
disp('Hello, World!');

% Variables
name = 'Octave';
number = 42;

% Vectors
v = [1, 2, 3, 4, 5];
v_transposed = v';

% Matrices
A = [1 2 3; 4 5 6; 7 8 9];

% Functions
function result = add(a, b)
  result = a + b;
endfunction

% For loop
for i = 1:10
  disp(i);
end

% Plot
x = linspace(0, 2*pi, 100);
y = sin(x);
plot(x, y);

% Linear algebra
A = [1 2; 3 4];
b = [5; 6];
x = A \ b;