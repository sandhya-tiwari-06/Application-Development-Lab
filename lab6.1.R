#1
blood <- c("A","O","A","B","B","AB","B","B","O","A",
           "O","O","O","AB","B","AB","AB","A","O","A")
freq <- table(blood)                 # Frequency
prop <- prop.table(freq)             # Proportion
percent <- prop * 100                # Percentage
cumfreq <- cumsum(freq)              # Cumulative Frequency
freq_table <- data.frame(
  Blood_Group = names(freq),
  Frequency = as.vector(freq),
  Proportion = round(prop, 2),
  Percent = round(percent, 2),
  Cumulative_Frequency = cumfreq
)

freq_table
#2
class <- c(5,15,25,35,45,55,65,75)
freq <- c(6,12,22,48,56,32,18,6)

mean_val <- sum(class * freq) / sum(freq)

cumfreq <- cumsum(freq)
median_class <- class[which(cumfreq >= sum(freq)/2)[1]]

sd_val <- sqrt(sum(freq * (class - mean_val)^2) / sum(freq))

skewness <- 3 * (mean_val - median_class) / sd_val
skewness
#3
x1 <- c(14, 14, 14, 14, 14)

mean(x1)
median(x1)
table(x1)
x2 <- c(11, 12, 14, 16, 17)

mean(x2)
median(x2)
table(x2)
#4
# Data before dispute
before <- data.frame(
  Mean = 850,
  Median = 820,
  Employees = 600,
  SD = 30,
  Q1 = 750,
  Q3 = 920,
  Mode = 760
)

# Data after dispute
after <- data.frame(
  Mean = 900,
  Median = 800,
  Employees = 550,
  SD = 110,
  Q1 = 750,
  Q3 = 950,
  Mode = 600
)

# Combine both for comparison
comparison <- rbind(
  Before_Dispute = before,
  After_Dispute = after
)

comparison
# Data before dispute
before <- data.frame(
  Mean = 850,
  Median = 820,
  Employees = 600,
  SD = 30,
  Q1 = 750,
  Q3 = 920,
  Mode = 760
)

# Data after dispute
after <- data.frame(
  Mean = 900,
  Median = 800,
  Employees = 550,
  SD = 110,
  Q1 = 750,
  Q3 = 950,
  Mode = 600
)

# Combine both for comparison
comparison <- rbind(
  Before_Dispute = before,
  After_Dispute = after
)

comparison
if (after$SD > before$SD) {
  print("Wage inequality increased after dispute")
}

if (after$Mean > before$Mean) {
  print("Average wages increased after dispute")
}

if (after$Employees < before$Employees) {
  print("Number of employees decreased after dispute")
}
#5
# Class intervals (mid-points)
class_mid <- c(11, 13, 15, 17, 19)

# First distribution
freq1 <- c(27, 20, 12, 6, 3)

mean1 <- sum(class_mid * freq1) / sum(freq1)
median1 <- class_mid[which(cumsum(freq1) >= sum(freq1)/2)[1]]

# Second distribution
freq2 <- c(3, 6, 12, 20, 27)

mean2 <- sum(class_mid * freq2) / sum(freq2)
median2 <- class_mid[which(cumsum(freq2) >= sum(freq2)/2)[1]]

mean1; median1
mean2; median2
#6
marks <- c(55,75,65,30,90,55,40,50,60,80,80,76,95,
           75,55,45,65,80,30,50,75,85,80,90,75,75,
           90,65,78,72,82,52,62,67,66,65,88,45,70)
table(marks)
mean(marks)
median(marks)

# Mode
uniq <- unique(marks)
uniq[which.max(tabulate(match(marks, uniq)))]
range(marks)
var(marks)
sd(marks)
quantile(marks)
summary(marks)
#7
# Given data
x <- c(0, 3, 4, 1, 2, 3, 0, 2, 1, 3,
       2, 0, 2, 2, 3, 2, 5, 2, 3, 999)

# Mean and standard deviation
mean_x <- mean(x)
sd_x <- sd(x)

# Kurtosis calculation
kurtosis <- mean((x - mean_x)^4) / (sd_x^4)

kurtosis
#8
# Gestational age in weeks
age <- c(34.7, 36, 29.3, 40.1, 35.7, 42.4, 40.3, 37.3,
         40.9, 38.3, 38.5, 41.4, 39.7, 39.7, 41.1, 38.0, 38.7)

# Birth weight in grams
weight <- c(1895, 2030, 1440, 2835, 3090, 3827, 3260, 2690,
            3285, 2920, 3430, 3657, 3685, 3345, 3260, 2680, 2005)

# Correlation coefficient
correlation <- cor(age, weight)

correlation
#9
# Breath holding time after normal breathing (seconds)
normal <- c(56, 56, 65, 65, 50, 25, 87, 44, 35)

# Breath holding time after hyperventilation (seconds)
hypervent <- c(87, 91, 85, 91, 75, 28, 122, 66, 58)

# Calculate correlation coefficient
correlation <- cor(normal, hypervent)

correlation
#10
# Data reconstructed from the bar chart
data <- c(0,0,0,0,
          1,
          2,2,
          3,
          4,4,4,
          5,5,
          6,
          7)

# Five Number Summary
summary(data)

# Quartiles
quantile(data)

# Mean and Standard Deviation
mean(data)
sd(data)

# Standard Scores (Z-scores)
z_scores <- scale(data)
z_scores
#11
# Return of Stock A
stockA <- c(2.3, 2.5, 1.9, 2.4, 2.1)

# Return of Market Index
market <- c(1.3, 5.0, 0.8, 1.9, 1.1)

# Covariance
cov(stockA, market)

# Correlation coefficient
cor(stockA, market)
#12
# Load faithful dataset
data(faithful)

# Covariance
cov(faithful$eruptions, faithful$waiting)

# Correlation coefficient
cor(faithful$eruptions, faithful$waiting)




