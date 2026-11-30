m1 = as.numeric(readline("Enter marks of Subject 1: "))
m2 = as.numeric(readline("Enter marks of Subject 2: "))
m3 = as.numeric(readline("Enter marks of Subject 3: "))

total = m1 + m2 + m3
avg = total / 3

cat("Total Marks:", total, "\n")
cat("Average:", avg, "\n")

if (avg >= 90) {
  cat("Grade: O\n")
} else if (avg >= 80) {
  cat("Grade: E\n")
} else if (avg >= 70) {
  cat("Grade: A\n")
} else if (avg >= 60) {
  cat("Grade: B\n")
} else if (avg >= 50) {
  cat("Grade: C\n")
} else if (avg >= 40) {
  cat("Grade: D\n")
} else {
  cat("Grade: F (Fail)\n")
}

