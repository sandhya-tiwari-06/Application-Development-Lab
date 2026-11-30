# R script to enter two numbers and apply relational operators

# Input two numbers
num1 <- as.numeric(readline(prompt = "Enter first number: "))

# Display the entered numbers
cat("First number:", num1, "\n")
cat("Second number:", num2, "\n\n")

# Relational operations
cat("Relational Operators Results:\n")
cat(num1, ">", num2, ":", num1 > num2, "\n")
cat(num1, "<", num2, ":", num1 < num2, "\n")
cat(num1, ">=", num2, ":", num1 >= num2, "\n")
cat(num1, "<=", num2, ":", num1 <= num2, "\n")
cat(num1, "==", num2, ":", num1 == num2, "\n")
cat(num1, "!=", num2, ":", num1 != num2, "\n")
