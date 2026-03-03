-- Hello World
main = putStrLn "Hello, World!"

-- Variables and Simple Functions
greet name = "Hello, " ++ name

-- Pattern Matching
factorial 0 = 1
factorial n = n * factorial (n - 1)

-- List Operations
sumList [] = 0
sumList (x:xs) = x + sumList xs

-- Map, Filter, Fold
squares = map (\x -> x^2) [1..10]
evens = filter even [1..20]
total = foldl (+) 0 [1..100]

-- List Comprehension
numbers = [x | x <- [1..10], even x]

-- Higher-Order Functions
applyTwice f x = f (f x)

-- Recursive Function
fibonacci 0 = 0
fibonacci 1 = 1
fibonacci n = fibonacci (n-1) + fibonacci (n-2)

-- Guards
classify age
    | age < 13  = "Child"
    | age < 18  = "Teen"
    | otherwise = "Adult"

-- Data Types
data Color = Red | Green | Blue
data Person = Person String Int

-- Function Composition
addOne x = x + 1
double x = x * 2
composed = (double . addOne) 5
