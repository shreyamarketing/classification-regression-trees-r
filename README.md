# Classification and Regression Trees in R

Coursework for **BIS 471: Advanced Business Analytics** at Illinois State University (Fall 2026). Two tree models built with `rpart`: a classification tree for loan approval and a regression tree for post-college earnings. Each is fit on a 70% training sample (`set.seed(123)`) and checked on the remaining 30%.

## Results

### 1. Classification tree: mortgage approval

The tree splits on one variable, `x2`: approval is predicted when `x2 >= 35.205`.

| Metric | Training (21) | Testing (9) |
|--------|---------------|-------------|
| Accuracy | 0.905 | 0.889 |
| Sensitivity | 0.909 | 0.833 |
| Specificity | 0.900 | 1.000 |
| Kappa | 0.809 | 0.769 |
| AUC | 0.905 | 0.917 |

The model fits well and shows no clear sign of overfitting, but the test set has only 9 cases, so the numbers are not very stable.

### 2. Regression tree: post-college earnings

The tree used only `Cost` and `Grad` (7 terminal nodes). The first split is on `Cost` at 26,529.5.

| Metric | Training | Testing |
|--------|----------|---------|
| RMSE | 5,265 | 6,609 |
| MAE | 4,002 | 4,849 |
| MAPE | 8.58% | 11.21% |
| R² | 0.538 | -0.162 |

![Regression tree: post-college earnings](regression_tree.png)

The model **does not generalize**. Test RMSE (6,609) is worse than just predicting the training mean (6,196), a sign of overfitting. The result shows why a model has to be tested on data it has not seen.

## Skills shown

- Fitting and plotting trees with `rpart` and `rpart.plot`
- Train and test split, with a fixed seed for reproducibility
- Classification metrics: accuracy, sensitivity, specificity, precision, kappa and AUC (AUC computed by hand)
- Regression metrics: RMSE, MAE, ME, MAPE, R² and a baseline comparison
- Reading results critically, including a model that fails on test data

## Files

- `classification_regression_trees.R`: the R script
- `console_output.txt`: the output from running it
- `regression_tree.png`: the regression tree plot

## Notes

The course datasets (`Mortgage-2.xlsx`, `College-2.xlsx`) are not included because they belong to the course. To run the script, put them next to it and install `readxl`, `rpart` and `rpart.plot`.

---

Shreya Pokharel, MS Marketing Analytics (STEM), Illinois State University. Portfolio: https://shreyamarketing.github.io
