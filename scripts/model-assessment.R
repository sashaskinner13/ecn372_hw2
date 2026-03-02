# ------------------------------------------------------------------------------
# Model assessment: Lasso (nested 5x5 CV).
# Target: log(shares). Outputs assessment MSE (in log space) and SD to output/assessment/.
# Run from project root: Rscript scripts/model-assessment.R
# ------------------------------------------------------------------------------

source(file.path("src", "setup.R"))
source(file.path("src", "nested_cv.R"))
source(file.path("src", "data.R"))

set.seed(SEED)
dir.create(DIR_ASSESSMENT, showWarnings = FALSE, recursive = TRUE)

train_data <- load_train_data()

# Recipe: outcome = log_shares; standardize predictors for lasso
rec <- recipe(log_shares ~ ., data = train_data) %>%
  step_normalize(all_numeric_predictors())

# ------------------------------------------------------------------------------
# Nested CV: aggregate as mean(fold MSE)
# ------------------------------------------------------------------------------
outer_folds <- vfold_cv(train_data, v = N_FOLDS_OUTER)
nested_splits <- nested_cv(
  train_data,
  outside = outer_folds,
  inside  = vfold_cv(v = N_FOLDS_INNER)
)

# ------------------------------------------------------------------------------
# Lasso: nested CV (inner for tuning), outer evaluation on outer_folds
# ------------------------------------------------------------------------------
lasso_spec <- linear_reg(penalty = tune(), mixture = 1) %>%
  set_engine("glmnet")
penalty_grid <- grid_regular(penalty(range = PENALTY_RANGE), levels = PENALTY_LEVELS)

# Run nested CV (no output)
best_penalty_lasso <- map_dbl(
  seq_len(nrow(nested_splits)),
  function(i) {
    tune_inner(
      nested_splits$splits[[i]],
      nested_splits$inner_resamples[[i]],
      lasso_spec, rec, penalty_grid
    )
  }
)
nested_splits_lasso <- nested_splits %>%
  mutate(best_penalty = best_penalty_lasso)
outer_metrics_lasso <- map2_dfr(
  nested_splits_lasso$splits,
  nested_splits_lasso$best_penalty,
  ~ eval_outer(.x, .y, lasso_spec, rec, outcome = "log_shares")
)

# Aggregation: mean of fold MSE
assessment_mse_lasso    <- mean(outer_metrics_lasso$mse)
assessment_mse_sd_lasso <- sd(outer_metrics_lasso$mse)

# Write output (no messages printed)
out_assessment <- tibble(
  model = "lasso",
  assessment_mse = assessment_mse_lasso,
  assessment_mse_sd = assessment_mse_sd_lasso
)
write_csv(out_assessment, file.path(DIR_ASSESSMENT, "assessment_mse.csv"))
