#1
# Create HR dataset
hr <- data.frame(
  Attrition = c("Yes","No","Yes","No","No","Yes","No","Yes"),
  MonthlyIncome = c(20000, 45000, 18000, 50000, 42000, 22000, 48000, 19000),
  JobSatisfaction = c(1, 4, 2, 4, 3, 1, 4, 2),
  YearsAtCompany = c(1, 6, 2, 8, 5, 1, 7, 2)
)

# Attrition count
table(hr$Attrition)

# Attrition percentage
prop.table(table(hr$Attrition)) * 100

# Salary vs Attrition
aggregate(MonthlyIncome ~ Attrition, data = hr, mean)

# Job Satisfaction vs Attrition
table(hr$JobSatisfaction, hr$Attrition)

# Plot
barplot(table(hr$Attrition),
        main = "Employee Attrition",
        xlab = "Attrition",
        ylab = "Count")
#2
# Create Healthcare dataset
health <- data.frame(
  Age = c(65, 45, 70, 30, 60, 55, 75, 40),
  Length_of_Stay = c(3, 6, 2, 5, 3, 7, 2, 6),
  Readmitted = c("Yes","No","Yes","No","Yes","No","Yes","No")
)

# Readmission count
table(health$Readmitted)

# Readmission percentage
prop.table(table(health$Readmitted)) * 100

# Age vs Readmission
aggregate(Age ~ Readmitted, data = health, mean)

# Length of stay vs Readmission
aggregate(Length_of_Stay ~ Readmitted, data = health, mean)

# Plot
barplot(table(health$Readmitted),
        main = "Patient Readmission",
        xlab = "Readmitted",
        ylab = "Count")
#3
# Create Manufacturing dataset
manufacturing <- data.frame(
  Machine_ID = c("M1","M2","M1","M3","M2","M1","M3","M2"),
  Downtime = c(4, 2, 5, 1, 3, 6, 2, 4),
  Failure_Type = c("Mechanical","Electrical","Mechanical",
                   "Software","Electrical","Mechanical",
                   "Software","Electrical"),
  Maintenance = c("Low","High","Low","High","Medium","Low","High","Medium")
)

# Downtime per machine
aggregate(Downtime ~ Machine_ID, data = manufacturing, sum)

# Failure type count
table(manufacturing$Failure_Type)

# Maintenance vs Downtime
aggregate(Downtime ~ Maintenance, data = manufacturing, mean)

# Plot
barplot(table(manufacturing$Failure_Type),
        main = "Failure Types",
        xlab = "Failure Type",
        ylab = "Count")
#4
# Create Retail dataset
retail <- data.frame(
  CustomerID = c(101,102,101,103,104,102,105,103),
  Product = c("Mobile","Laptop","Earphones","Mobile",
              "Laptop","Earphones","Mobile","Laptop"),
  Quantity = c(1,1,2,1,1,3,2,1),
  UnitPrice = c(15000,50000,2000,16000,52000,1800,15500,51000),
  Country = c("India","India","India","USA","USA","India","India","USA")
)

# Total sales
retail$TotalPrice <- retail$Quantity * retail$UnitPrice
sum(retail$TotalPrice)

# Sales by product
aggregate(TotalPrice ~ Product, data = retail, sum)

# Customer spending
aggregate(TotalPrice ~ CustomerID, data = retail, sum)

# Sales by country
aggregate(TotalPrice ~ Country, data = retail, sum)

# Plot
barplot(aggregate(TotalPrice ~ Country, data = retail, sum)$TotalPrice,
        names.arg = aggregate(TotalPrice ~ Country, data = retail, sum)$Country,
        main = "Sales by Country",
        ylab = "Total Sales")

