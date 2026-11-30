#1 dataset1
data(mtcars)
model1 <- lm(mpg ~ wt, data = mtcars)
actual1 <- mtcars$mpg
pred1 <- predict(model1)
MSE1 <- mean((actual1 - pred1)^2)
RMSE1 <- sqrt(MSE1)
MAE1 <- mean(abs(actual1 - pred1))
MSE1
RMSE1
MAE1

data(cars)
model2 <- lm(dist ~ speed, data = cars)
actual2 <- cars$dist
pred2 <- predict(model2)
MSE2 <- mean((actual2 - pred2)^2)
RMSE2 <- sqrt(MSE2)
MAE2 <- mean(abs(actual2 - pred2))
MSE2
RMSE2
MAE2
#2
model3 <- lm(mpg ~ wt + hp, data = mtcars)
actual3 <- mtcars$mpg
pred3 <- predict(model3)
MSE3 <- mean((actual3 - pred3)^2)
RMSE3 <- sqrt(MSE3)
MAE3 <- mean(abs(actual3 - pred3))
MSE3
RMSE3
MAE3

data(iris)
model4 <- lm(Sepal.Length ~ Sepal.Width + Petal.Length, data = iris)
actual4 <- iris$Sepal.Length
pred4 <- predict(model4)
MSE4 <- mean((actual4 - pred4)^2)
RMSE4 <- sqrt(MSE4)
MAE4 <- mean(abs(actual4 - pred4))
MSE4
RMSE4
MAE4
#3
data(AirPassengers)
ts_data <- AirPassengers
ses_model <- HoltWinters(ts_data, beta = FALSE, gamma = FALSE)
ses_model$fitted
holt_model <- HoltWinters(ts_data, gamma = FALSE)
holt_model$fitted
arima_model <- arima(ts_data, order = c(1,1,1))
arima_model
plot(ts_data)
