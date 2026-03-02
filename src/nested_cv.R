# ------------------------------------------------------------------------------
# Nested cross-validation helpers for tidymodels workflows.
# Source after setup.R: source(file.path("src", "nested_cv.R"))
# Used the basis of the nested_cv.R file from lecture-10 folder.
# ------------------------------------------------------------------------------

tune_inner <- function(outer_split, inner_resamples, model_spec, rec, grid, metric = "rmse") {
  # Use rmse for tuning (like lecture-10), but we'll compute MSE in eval_outer
  wf <- workflow() %>%
    add_recipe(rec) %>%
    add_model(model_spec)
  tune_res <- tune_grid(
    wf,
    resamples = inner_resamples,
    grid = grid,
    control = control_grid(save_workflow = FALSE),
    metrics = metric_set(rmse)
  )
  best <- select_best(tune_res, metric = metric)
  best$penalty
}

eval_outer <- function(outer_split, penalty_val, model_spec, rec, outcome = "shares") {
  # Create a fresh workflow for each evaluation
  wf <- workflow() %>%
    add_recipe(rec) %>%
    add_model(model_spec)
  
  # Finalize workflow with the penalty value
  wf_final <- finalize_workflow(wf, tibble(penalty = penalty_val))
  
  # Fit on analysis set and predict on assessment set
  fit <- fit(wf_final, data = analysis(outer_split))
  pred <- predict(fit, new_data = assessment(outer_split))
  truth <- assessment(outer_split)[[outcome]]
  
  # Compute MSE manually (mean of squared errors)
  tibble(
    mse = mean((truth - pred$.pred)^2)
  )
}
