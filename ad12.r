# Input amount in hundreds
amount <- as.integer(readline(prompt = "Enter amount to withdraw (in multiples of 100): "))

# Initialize denominations
notes_100 <- amount %/% 100
remaining <- amount %% 100

notes_50 <- remaining %/% 50
remaining <- remaining %% 50

notes_10 <- remaining %/% 10
remaining <- remaining %% 10

# Display result
cat("Currency notes required:\n")
cat("100 =", notes_100, "\n")
cat("50  =", notes_50, "\n")
cat("10  =", notes_10, "\n")
cat("Remaining amount =", remaining, "\n")
