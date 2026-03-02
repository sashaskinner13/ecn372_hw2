# full pipeline for the train data: train the model, assess the model, and test the model: make train
# evaluate the model using test.csv: make evaluate

train: data/processed/train_processed.csv
	Rscript scripts/model-fit.R
	Rscript scripts/model-assessment.R
	Rscript scripts/model-test.R

evaluate:
	Rscript scripts/model-fit.R
	Rscript scripts/model-eval.R

# Create processed data files if they don't exist
data/processed/train_processed.csv: data/raw/train.csv
	Rscript scripts/split_data.R