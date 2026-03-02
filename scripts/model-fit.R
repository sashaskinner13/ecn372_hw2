# ------------------------------------------------------------------------------
# Fit Lasso to train data.
# Run from project root: Rscript scripts/model-fit.R
# ------------------------------------------------------------------------------

source(file.path("src", "setup.R"))
source(file.path("scripts", "split_data.R"))
source(file.path("src", "config.R"))
source(file.path("src", "data.R"))

set.seed(SEED)
dir.create(DIR_FITS, showWarnings = FALSE, recursive = TRUE)

train_data <- load_train_data()

# Recipe: outcome = log_shares; standardize predictors for lasso
rec <- recipe(log_shares ~ ., data = train_data) %>%
  step_normalize(all_numeric_predictors())

# ------------------------------------------------------------------------------
# Lasso: 5-fold CV for hyperparameter tuning
# ------------------------------------------------------------------------------
lasso_spec <- linear_reg(penalty = tune(), mixture = 1) %>%
  set_engine("glmnet")
penalty_grid <- grid_regular(penalty(range = PENALTY_RANGE), levels = PENALTY_LEVELS)
train_cv <- vfold_cv(train_data, v = N_FOLDS_OUTER)

# Fit model (no output)
wf_lasso <- workflow() %>%
  add_recipe(rec) %>%
  add_model(lasso_spec)
tune_lasso <- tune_grid(
  wf_lasso,
  resamples = train_cv,
  grid = penalty_grid,
  metrics = metric_set(rmse)
)
best_lasso <- select_best(tune_lasso, metric = "rmse")
final_lasso <- finalize_workflow(wf_lasso, best_lasso) %>%
  fit(train_data)

# Save fitted model
saveRDS(final_lasso, file.path(DIR_FITS, "fit_lasso.rds"))
