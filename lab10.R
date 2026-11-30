#1
if(!require(rpart)){
  install.packages("rpart")
  library(rpart)
}
data(iris)
model_dt <- rpart(Species ~ ., data = iris)
print(model_dt)
plot(model_dt)
text(model_dt)

#2
if(!require(class)){
  install.packages("class")
  library(class)
}
data(iris)
x <- iris[,1:4]
y <- iris$Species
train_x <- x[1:100,]
test_x <- x[101:150,]
train_y <- y[1:100]
test_y <- y[101:150]
pred_knn <- knn(train_x, test_x, train_y, k = 3)
table(pred_knn, test_y)

#3
data(iris)
x <- iris[,1:4]
model_kmeans <- kmeans(x, centers = 3)
print(model_kmeans$cluster)
table(model_kmeans$cluster, iris$Species)

#4
if(!require(randomForest)){
  install.packages("randomForest")
  library(randomForest)
}
data(iris)
model_rf <- randomForest(Species ~ ., data = iris)
print(model_rf)
pred_rf <- predict(model_rf, iris)
table(pred_rf, iris$Species)

#5
data(iris)
x <- iris[,1:4]
pca_model <- prcomp(x, scale. = TRUE)
summary(pca_model)
print(pca_model$rotation)
plot(pca_model$x[,1], pca_model$x[,2])

#6
if(!require(MASS)){
  install.packages("MASS")
  library(MASS)
}
data(iris)
model_lda <- lda(Species ~ ., data = iris)
print(model_lda)
pred_lda <- predict(model_lda, iris)
table(pred_lda$class, iris$Species)