values <- list(Inf, NA, NaN, "")

for (v in values) {
  cat("Value:", v, "\n")
  cat("Class:", class(v), "\n")
  cat("Type:", typeof(v), "\n")
  cat("Mode:", mode(v), "\n")
  cat("Storage mode:", storage.mode(v), "\n\n")
}
