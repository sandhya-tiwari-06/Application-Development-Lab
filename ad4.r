# Enter radius
radius <- as.numeric(readline("Enter the radius of the circle: "))

# Calculate area
area <- pi * radius^2

# Calculate circumference
circumference <- 2 * pi * radius

# Display results
cat("\nCircle Details\n")
cat("Radius:", radius, "\n")
cat("Area:", area, "\n")
cat("Circumference:", circumference, "\n")
