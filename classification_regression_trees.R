# Classification and Regression Trees
library(readxl)
library(rpart)
library(rpart.plot)

sink("Classification_Regression_Trees_Output.txt", split = TRUE)

# PART 1: Classification tree (Mortgage) 
mortgage <- na.omit(as.data.frame(read_excel("Mortgage-2.xlsx")))
mortgage$y <- factor(mortgage$y, levels = c(0, 1))

set.seed(123)
idx <- sample(1:nrow(mortgage), floor(0.7 * nrow(mortgage)))
m_train <- mortgage[idx, ]
m_test  <- mortgage[-idx, ]

class_tree <- rpart(y ~ x1 + x2, data = m_train, method = "class")
print(class_tree)
rpart.plot(class_tree, main = "Classification tree: loan approval")

class_fit <- function(data) {
  pred <- predict(class_tree, data, type = "class")
  prob <- predict(class_tree, data, type = "prob")[, "1"]
  cm <- table(Actual = data$y, Predicted = pred)
  print(cm)
  n   <- sum(cm)
  acc <- sum(diag(cm)) / n
  pe  <- sum(rowSums(cm) * colSums(cm)) / n^2
  pos <- prob[data$y == "1"]
  neg <- prob[data$y == "0"]
  auc <- mean(outer(pos, neg, ">") + 0.5 * outer(pos, neg, "=="))
  round(c(Accuracy    = acc,
          Sensitivity = cm["1", "1"] / sum(cm["1", ]),
          Specificity = cm["0", "0"] / sum(cm["0", ]),
          Precision   = cm["1", "1"] / sum(cm[, "1"]),
          Kappa       = (acc - pe) / (1 - pe),
          AUC         = auc,
          NoInfoRate  = max(rowSums(cm)) / n), 3)
}
cat("\nMortgage - TRAINING\n"); print(class_fit(m_train))
cat("\nMortgage - TESTING\n");  print(class_fit(m_test))

# ANSWER Part 1:
# The tree splits only on x2 (income-to-loan): x2 >= 35.205 predicts approval,
# otherwise not approved.
# Goodness of fit (train / test): Accuracy 0.905 / 0.889, Sensitivity 0.909 / 0.833,
# Specificity 0.900 / 1.000, Kappa 0.809 / 0.769, AUC 0.905 / 0.917.
# The model fits well: it classifies 8 of 9 test cases correctly and shows no clear
# overfitting, although the test set is very small.

# PART 2: Regression tree (College) 
college <- na.omit(as.data.frame(read_excel("College-2.xlsx")))

set.seed(123)
idx <- sample(1:nrow(college), floor(0.7 * nrow(college)))
c_train <- college[idx, ]
c_test  <- college[-idx, ]

reg_tree <- rpart(Earnings ~ Cost + Grad + Debt + City, data = c_train,
                  method = "anova")
print(reg_tree)
rpart.plot(reg_tree, digits = -3, main = "Regression tree: post-college earnings")

reg_fit <- function(data) {
  pred <- predict(reg_tree, data)
  e <- data$Earnings - pred
  round(c(RMSE = sqrt(mean(e^2)),
          MAE  = mean(abs(e)),
          ME   = mean(e),
          MAPE = 100 * mean(abs(e / data$Earnings)),
          R2   = 1 - sum(e^2) / sum((data$Earnings - mean(data$Earnings))^2),
          Baseline_RMSE = sqrt(mean((data$Earnings - mean(c_train$Earnings))^2))), 3)
}
cat("\nCollege - TRAINING\n"); print(reg_fit(c_train))
cat("\nCollege - TESTING\n");  print(reg_fit(c_test))

# ANSWER Part 2:
# The tree uses only Cost and Grad (7 terminal nodes); the first split is Cost at 26529.5.
# Goodness of fit (train / test): RMSE 5265 / 6609, MAE 4002 / 4849,
# MAPE 8.58% / 11.21%, R-squared 0.538 / -0.162.
# The model does not generalize: test RMSE is worse than predicting the training
# mean (6196), which indicates overfitting.

sink()