# Input basic salary
basic_salary <- as.numeric(readline(prompt = "Enter basic salary: "))

# Calculate allowances
da <- 0.4 * basic_salary  # Dearness allowance 40%
hra <- 0.2 * basic_salary # House rent allowance 20%

# Calculate gross salary
gross_salary <- basic_salary + da + hra

# Display result
cat("Gross Salary =", gross_salary, "\n")
