n = as.numeric(readline("Enter a 3-digit number: "))


temp = n
rev = 0

while (n > 0) {
  r = #Q4
    n1 = as.numeric(readline("Enter 1st number: "))
  n2 = as.numeric(readline("Enter 2nd number: "))
  
  if (n1 > n2) {
    cat("Largest number is", n1, "\n")
  } else if (n2 > n1) {
    cat("Largest number is", n2, "\n")
  } else {
    cat("Both numbers are equal\n")
  }
  n %% 10
  rev = rev * 10 + r
  n = n %/% 10
}

if (temp == rev) {
  cat("Palindrome number\n")
} else {
  cat("Not a palindrome number\n")
}

