# 1. Initialize variables
a <- 10
b <- 20
c <- "Hello"
d <- TRUE

# 2. Display all variables in the workspace
cat("Variables in workspace:\n")
ls()

# Check their values
print(a)
print(b)
print(c)
print(d)

# 3. Delete a single variable (example: remove 'b')
rm(b)

cat("\nAfter deleting variable 'b':\n")
ls()

# 4. Delete all variables
rm(list = ls())

cat("\nAfter deleting all variables:\n")
ls()
