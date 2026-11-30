# Input meters
total_meters <- as.integer(readline(prompt = "Enter total meters: "))

# Calculate kilometers and remaining meters
kilometers <- total_meters %/% 1000
meters <- total_meters %% 1000

# Display result
cat(total_meters, "meter =", kilometers, "Km and", meters, "meter\n")
