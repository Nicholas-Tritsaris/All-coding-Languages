# Hello World
print("Hello, World!")

# Variables and Data Types
name <- "Alice"
age <- 30
height <- 5.6
is_valid <- TRUE

# Vectors
numbers <- c(1, 2, 3, 4, 5)
sequence <- 1:10

# Vector Operations
squares <- numbers ^ 2
sum_numbers <- sum(numbers)
mean_numbers <- mean(numbers)

# Lists
person <- list(name = "Alice", age = 30, city = "NYC")
person$name

# Data Frames
df <- data.frame(
  name = c("Alice", "Bob", "Charlie"),
  age = c(25, 30, 35),
  salary = c(50000, 60000, 70000)
)

# Indexing
first_row <- df[1, ]
age_column <- df$age

# Functions
greet <- function(name) {
  paste("Hello, ", name, "!")
}

factorial <- function(n) {
  if (n <= 1) return(1)
  n * factorial(n - 1)
}

# Apply Family
results <- sapply(1:5, function(x) x ^ 2)

# Control Flow
for (i in 1:5) {
  print(i)
}

if (age > 18) {
  print("Adult")
} else {
  print("Minor")
}
