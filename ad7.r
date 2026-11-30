# Enter values
P <- as.numeric(readline("Enter Principal (P): "))
T <- as.numeric(readline("Enter Time in years (T): "))
R <- as.numeric(readline("Enter Rate of Interest (R): "))

# Calculate Compound Amount
Amount <- P * (1 + R/100)^T

# Calculate Compound Interest
CI <- Amount - P

# Display result
cat("\nPrincipal (P):", P, "\n")
cat("Time (T):", T, "years\n")
cat("Rate (R):", R, "%\n")
cat("Compound Interest:", CI, "\n")
cat("Total Amount:", Amount)

