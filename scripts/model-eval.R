# ------------------------------------------------------------------------------
# Compute evaluation MSE for Lasso using test.csv from raw folder.
# Target: log(shares). Outputs only "MSE: [value]"
# Run from project root: Rscript scripts/model-eval.R
# (Run model-fit.R first to create output/fits/*.rds)
# ------------------------------------------------------------------------------

# Suppress all output except final MSE
suppressMessages({
  source(file.path("src", "setup.R"))
  source(file.path("src", "data.R"))
})

set.seed(SEED)

# Load fitted model
final_lasso <- readRDS(file.path(DIR_FITS, "fit_lasso.rds"))

# Load evaluation data from raw folder
eval_data <- load_eval_data()

# Predict (in log space) and compute MSE
pred_lasso <- suppressMessages(predict(final_lasso, new_data = eval_data))
eval_mse_lasso <- mean((eval_data$log_shares - pred_lasso$.pred)^2)

# Only output: MSE: [value]
cat("MSE:", round(eval_mse_lasso, 4), "\n")
