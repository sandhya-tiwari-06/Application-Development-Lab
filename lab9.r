#1
data(mtcars)
model1 <- lm(mpg ~ wt, data = mtcars)
summary(model1)
plot(mtcars$wt, mtcars$mpg)
abline(model1, col="red")

data(pressure)
model2 <- lm(pressure ~ temperature, data = pressure)
summary(model2)
plot(pressure$temperature, pressure$pressure)
abline(model2, col="blue")

salary <- data.frame(
  Experience = c(1,2,3,4,5,6,7,8),
  Salary = c(20000,25000,30000,35000,40000,45000,50000,55000)
)
model3 <- lm(Salary ~ Experience, data = salary)
summary(model3)
plot(salary$Experience, salary$Salary)
abline(model3, col="green")

#2
model_multi1 <- lm(mpg ~ wt + hp, data = mtcars)
summary(model_multi1)

library(MASS)
data(Boston)
model_multi2 <- lm(medv ~ lstat + rm + ptratio, data = Boston)
summary(model_multi2)

student <- data.frame(
  StudyHours = c(2,3,4,5,6,7,8,9),
  Attendance = c(60,65,70,75,80,85,90,95),
  Marks = c(50,55,60,65,70,75,85,90)
)
model_multi3 <- lm(Marks ~ StudyHours + Attendance, data = student)
summary(model_multi3)

#3
mtcars$am <- as.factor(mtcars$am)
model_log1 <- glm(am ~ wt + hp,
                  data = mtcars,
                  family = binomial)
summary(model_log1)

diabetes <- data.frame(
  Glucose = c(80,120,140,90,160,130,150,100),
  BMI = c(22,30,35,25,40,32,38,28),
  Outcome = c(0,1,1,0,1,1,1,0)
)


diabetes$Outcome <- as.factor(diabetes$Outcome)
model_log2 <- glm(Outcome ~ Glucose + BMI,
                  data = diabetes,
                  family = binomial)
summary(model_log2)

titanic <- data.frame(
  Age = c(22,38,26,35,28,40,19,50),
  Fare = c(7,71,8,53,8,26,7,35),
  Survived = c(0,1,1,1,0,1,0,1)
)


titanic$Survived <- as.factor(titanic$Survived)
model_log3 <- glm(Survived ~ Age + Fare,
                  data = titanic,
                  family = binomial)
summary(model_log3)

#4
install.packages("e1071")
library(e1071)
data(iris)
model_svm <- svm(Species ~ Sepal.Length + Sepal.Width,
                 data = iris,
                 kernel = "linear")
summary(model_svm)

#5
library(e1071)
model_nb <- naiveBayes(Species ~ .,
                       data = iris)
summary(model_nb)
predict(model_nb, iris[1:10,])

#6
# Create nonlinear dataset
set.seed(1)
x <- 1:10
y <- 3 * exp(0.4 * x) + rnorm(10, 0, 5)   # exponential growth with small noise
nonlinear <- data.frame(x, y)
# Fit Non-Linear Regression Model
model_nl <- nls(y ~ a * exp(b * x),
                data = nonlinear,
                start = list(a = 3, b = 0.4),
                control = nls.control(maxiter = 200))
# Model Summary
summary(model_nl)
# Plot
plot(x, y, main="Non-Linear Regression",
     xlab="X values", ylab="Y values")
lines(x, predict(model_nl), col="red", lwd=2)

