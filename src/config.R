# ------------------------------------------------------------------------------
# Pipeline configuration: paths, seeds, and tuning parameters
# Sourced by setup.R so all scripts get these when they source setup.
# Used the basis of the config.R file from lecture-10 folder.
# ------------------------------------------------------------------------------

# Reproducibility
SEED <- 42L

# Data paths (relative to project root)
PATH_RAW   <- file.path("data", "raw", "train.csv") # data input from homework assignment
PATH_EVAL   <- file.path("data", "raw", "test.csv") # test data that will be used to evaluate the model
PATH_TRAIN <- file.path("data", "processed", "train_processed.csv") # training data that will be used to train the model
PATH_TEST  <- file.path("data", "processed", "test_processed.csv") # test data that will be used to evaluate the model
DIR_PROCESSED <- file.path("data", "processed") # directory for processed data

# Output directories
DIR_FITS <- file.path("output", "fits") # directory for saved model fits
DIR_TEST <- file.path("output", "test") # directory for test results
DIR_ASSESSMENT <- file.path("output", "assessment") # directory for assessment results

# Train/test split
TEST_FRAC <- 0.20 # 20% of the data will be used for testing

# Cross-validation
N_FOLDS_OUTER <- 5L # 5-fold cross-validation
N_FOLDS_INNER <- 5L # 5-fold cross-validation for hyperparameter tuning

# Lasso tuning grid
PENALTY_RANGE  <- c(-5, 2)
PENALTY_LEVELS <- 25L
