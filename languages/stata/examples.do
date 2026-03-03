display "Hello, World!"

// Load data
use auto

// Summary statistics
summarize price

// Descriptive statistics
describe price weight

// Regression
regress price weight length

// Generate new variable
gen log_price = log(price)

// Keep observations
keep if price > 5000

// Loop
foreach var of varlist * {
  summarize `var'
}

// If statement
if 1 > 0 {
  display "This is true"
}

// Merge datasets
merge 1:m id using dataset2