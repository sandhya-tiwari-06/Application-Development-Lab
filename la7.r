#1
# Load libraries
library(tidyverse)
library(caret)   # performance metrics

# 1. Load dataset
df1 <- read.csv("student_performance.csv")   # replace with actual path
df2 <- read.csv("WHO_life_expectancy.csv")

# 2. Simple Linear Regression (example)
model1 <- lm(G3 ~ studytime, data=df1)

# make predictions
pred1 <- predict(model1, df1)

# compute errors
rmse1 <- RMSE(pred1, df1$G3)
mse1  <- mean((pred1 - df1$G3)^2)
mae1  <- mean(abs(pred1 - df1$G3))

cat("Linear Regression Results (Student):\n", rmse1, mse1, mae1, "\n")

# 3. Multiple Linear Regression
model2 <- lm(Life.expectancy ~ Adult.Mortality + GDP + Schooling, data=df2)

pred2 <- predict(model2, df2)
rmse2 <- RMSE(pred2, df2$Life.expectancy)
mse2  <- mean((pred2 - df2$Life.expectancy)^2)
mae2  <- mean(abs(pred2 - df2$Life.expectancy))

cat("Multiple Regression Results (Life Expectancy):\n", rmse2, mse2, mae2, "\n")
