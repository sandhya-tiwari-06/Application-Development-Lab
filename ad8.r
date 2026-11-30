
# Enter two numbers
a <- as.numeric(readline("Enter first number: "))
b <- as.numeric(readline("Enter second number: "))

cat("\nBefore Swapping:\n")
cat("a =", a, "\n")
cat("b =", b, "\n")

# Swap without using 3rd variable
a <- a + b
b <- a - b
a <- a - b

cat("\nAfter Swapping:\n")
cat("a =", a, "\n")
cat("b =", b, "\n")
