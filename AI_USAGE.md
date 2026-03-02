## AI Usage Log

### 2026-03-01 — Lasso or Ridge Regression
- Tool: Cursor Chat
- Prompt: "do you think this data will be best for lasso or ridge"
- Output summary: It suggested lasso due to the high variable count and likely redundancy of those.
- What I used: I used the basis of our lecture 10 code and implemented lasso regression tools in `nested_cv.R` and `model-fit.R`.
- Verification: I ran the code and it worked.

### 2026-03-01 — Lasso engine meanings
- Tool: Cursor Chat
- Prompt: "what is glmnet"
- Output summary: glmnet is an R package that contains type of engine for using lasso
- What I used: I used the basis of our lecture 10 code and implemented this in `model-fit.R` using the set.engine() function.
- Verification: I ran the code and it worked.

### 2026-03-01 — Suppressing outputs
- Tool: Cursor Chat
- Prompt: "how do I change this code so that only MSE: value shows"
- Output summary: It rearranged the base code I used from lecture-10 with my additions (using MSE instead of rMSE and only lasso), and suppressed the outputs so that only MSE: [value] shows.
- What I used: I accepted the file rearrangements it used.
- Verification: I ran the code and it worked.