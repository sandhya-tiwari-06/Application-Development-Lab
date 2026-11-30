#Q1
# Load required library
library(e1071)

# Load iris dataset
data(iris)

# Set seed for reproducibility
set.seed(123)

# Split dataset (75% train, 25% test)
train_index <- sample(1:nrow(iris), 0.75 * nrow(iris))
train_data <- iris[train_index, ]
test_data  <- iris[-train_index, ]

# Train Linear SVM model
svm_model <- svm(Species ~ ., 
                 data = train_data, 
                 kernel = "linear", 
                 cost = 1)

# Make predictions
predictions <- predict(svm_model, test_data)

# Confusion matrix
conf_matrix <- table(Predicted = predictions, 
                     Actual = test_data$Species)
print(conf_matrix)

# Accuracy
accuracy <- sum(diag(conf_matrix)) / sum(conf_matrix)
print(paste("Accuracy:", accuracy))

# Tune cost parameter for Linear SVM
tune_result <- tune(svm,
                    Species ~ .,
                    data = train_data,
                    kernel = "linear",
                    ranges = list(cost = c(0.01, 0.1, 1, 10, 100)))

# Best cost value
print(tune_result$best.parameters)

# Best model summary
summary(tune_result$best.model)

#2
# Load required library
library(e1071)

# Load iris dataset
data(iris)

# Set seed for reproducibility
set.seed(123)

# Split dataset (75% training, 25% testing)
train_index <- sample(1:nrow(iris), 0.75 * nrow(iris))
train_data <- iris[train_index, ]
test_data  <- iris[-train_index, ]

# Train Naive Bayes model
nb_model <- naiveBayes(Species ~ ., data = train_data)

# Make predictions
predictions <- predict(nb_model, test_data)

# Confusion Matrix
conf_matrix <- table(Predicted = predictions,
                     Actual = test_data$Species)
print(conf_matrix)

# Calculate Accuracy
accuracy <- sum(diag(conf_matrix)) / sum(conf_matrix)
print(paste("Accuracy:", accuracy))

#Q3
# Given data
actual <- c('Disease', 'Disease', 'No Disease', 'No Disease', 'Disease', 'No Disease',
            'Disease', 'No Disease', 'No Disease', 'Disease', 'No Disease', 'Disease',
            'No Disease', 'Disease', 'Disease', 'No Disease', 'No Disease', 'Disease',
            'No Disease', 'No Disease')

predicted <- c('Disease', 'No Disease', 'No Disease', 'Disease', 'Disease', 'No Disease',
               'No Disease', 'No Disease', 'Disease', 'Disease', 'No Disease', 'Disease',
               'No Disease', 'No Disease', 'Disease', 'Disease', 'No Disease', 'Disease',
               'Disease', 'No Disease')

# Convert to factor
actual <- factor(actual)
predicted <- factor(predicted)

# Confusion Matrix
cm <- table(Predicted = predicted, Actual = actual)
print("Confusion Matrix:")
print(cm)

# Extract values
TP <- cm["Disease", "Disease"]
TN <- cm["No Disease", "No Disease"]
FP <- cm["Disease", "No Disease"]
FN <- cm["No Disease", "Disease"]

# Print matrix values
print(paste("True Positive (TP):", TP))
print(paste("True Negative (TN):", TN))
print(paste("False Positive (FP):", FP))
print(paste("False Negative (FN):", FN))

# Calculate performance metrics
accuracy <- (TP + TN) / sum(cm)
precision <- TP / (TP + FP)
recall <- TP / (TP + FN)
specificity <- TN / (TN + FP)

print(paste("Accuracy:", accuracy))
print(paste("Precision:", precision))
print(paste("Recall (Sensitivity):", recall))
print(paste("Specificity:", specificity))

#Q4
# Load dataset
data(USArrests)

# -----------------------------
# Step 1: Scale the data
# -----------------------------
scaled_data <- scale(USArrests)

# -----------------------------
# Step 2: Compute Euclidean Distance Matrix
# -----------------------------
dist_matrix <- dist(scaled_data, method = "euclidean")

# -----------------------------
# Step 3: Perform Hierarchical Clustering
# (Using complete linkage method)
# -----------------------------
hc <- hclust(dist_matrix, method = "complete")

# -----------------------------
# Step 4: Plot Dendrogram
# -----------------------------
plot(hc, 
     main = "Hierarchical Clustering Dendrogram (USArrests)",
     xlab = "States",
     sub = "",
     cex = 0.6)

# -----------------------------
# Step 5: Draw rectangles around clusters
# (Example: 4 clusters)
# -----------------------------
rect.hclust(hc, k = 4, border = "red")

#Q5
# Step 1: Create the lower triangular distance matrix
mat <- matrix(c(
  0.00,
  0.10, 0.00,
  0.41, 0.64, 0.00,
  0.55, 0.47, 0.44, 0.00,
  0.35, 0.98, 0.85, 0.76, 0.00
), nrow = 5, byrow = TRUE)

# Step 2: Make the matrix symmetric
mat[upper.tri(mat)] <- t(mat)[upper.tri(mat)]

# Step 3: Assign row and column names
rownames(mat) <- colnames(mat) <- c("P1","P2","P3","P4","P5")

# Step 4: Convert to distance object
dist_matrix <- as.dist(mat)

# Step 5: Perform Hierarchical Clustering
# (Using single linkage to clearly show merge order)
hc <- hclust(dist_matrix, method = "single")

# Step 6: Plot dendrogram
plot(hc,
     main = "Hierarchical Clustering Dendrogram",
     xlab = "Points",
     sub = "",
     hang = -1)

# Step 7: Display merge order numerically
hc$merge