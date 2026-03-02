# ------------------------------------------------------------------------------
# Compute test MSE for Lasso. Target: log(shares).
# Writes output/test/test_mse.csv (MSE in log space).
# Run from project root: Rscript scripts/model-test.R
# (Run model-fit.R first to create output/fits/*.rds)
# ------------------------------------------------------------------------------

# Suppress all output except final MSE
suppressMessages({
  source(file.path("src", "setup.R"))
  source(file.path("src", "data.R"))
})

set.seed(SEED)
dir.create(DIR_TEST, showWarnings = FALSE, recursive = TRUE)

# Load fitted models
final_lasso <- readRDS(file.path(DIR_FITS, "fit_lasso.rds"))

# Load test data
test_data <- load_test_data()

# Predict (in log space) and compute test MSE
pred_lasso <- suppressMessages(predict(final_lasso, new_data = test_data))
test_mse_lasso <- mean((test_data$log_shares - pred_lasso$.pred)^2)

# Only output: MSE: [value]
cat("MSE:", round(test_mse_lasso, 4), "\n")
