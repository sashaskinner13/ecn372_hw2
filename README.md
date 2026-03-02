# ECN 372 – Homework 2

This is my submission for Homework Assignment 2 for my ECN 372 class. This code utilized the [Online News Popularity] dataset in order to make a predictive model using techniques we've learned in class, such as cross validation and variable selection. I will be predicting **log(shares)** and printing the **MSE** from the test dataset.

## 1. Preprocessing
I knew that I wanted to use our lecture-10 file as a starting point for this assignment, so I chose to use the base of some of the model creation files for this one.
## 2. Variable selection
I used the lasso model for this project, so lasso will drop variables it deems unnecessary during the nested CV process. I chose to use lasso because a lot of the variables like the weekday binary variables seemed redundant. There were also many of these kinds of variables, so I thought that lasso would be good to handle this for me so that I don't have to choose the variables myself.
## 3. Model
Like I said above, we already had a basis for lasso from out `lecture-10` code file, and it would drop unnecessary variables for me, so I thought it would be the best model for this homework assignment. It was very straightforward for me to repurpose the code from the lecture to use the lasso model here. I did still have to use rMSE as the evaluation metric for the CVs, but the output will be MSE.
## 4. Output
The Makefile has two commands, train and evaluate. Train was for my internal usage with the train and test splits. make evaluate should work if you put the `test.csv` in the data/raw section. An output file will be created for the lasso RDS, but will not show up in the terminal output.