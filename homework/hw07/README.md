# Homework 7: helper script

One short script with the pieces you need for the computational problem on Homework 7,
the passenger car mileage data: reading a data file that has a header of text and names
with spaces in them, a least squares fit in matrix form, standard errors, Wald
statistics, R², and a plot of the residuals. It is not the solution: it fits a line with
one input to a small made-up data set, and it interprets nothing. The script exists in
Python, MATLAB, Julia, and R, and the versions do the same thing, so use whichever
language you have installed. If loops, plots, or reading files are new to you, start
with the Homework 1 helpers in `../hw01`.

| File                    | What it is                                                                                     |
|-------------------------|------------------------------------------------------------------------------------------------|
| `least_squares_by_hand` | read `iced_drinks.dat`, fit SALES = b0 + b1 · TEMP, print the estimates, standard errors, Wald statistics, σ̂ and R², and plot the residuals |
| `iced_drinks.dat`       | made-up data: the daily high temperature (TEMP, °F) and the number of iced drinks a coffee shop sold (SALES), on 15 days |

The fit uses the formulas from Section 2.13 of the notes and Wasserman, Theorem 13.13.
With the design matrix X (a column of ones, then one column per input), k its number of
columns, and the residuals ε̂ᵢ,

    beta-hat   = (X^T X)^(-1) X^T y            (solve the normal equations X^T X beta = X^T y)
    sigma2-hat = (1/(n - k)) * sum of the squared residuals
    se_j       = square root of the j-th diagonal element of sigma2-hat * (X^T X)^(-1)
    W_j        = beta-hat_j / se_j              (the Wald statistic for H0: beta_j = 0)
    R^2        = 1 - (sum of squared residuals) / (sum of squared deviations of y from its mean)

## Running it

Run the script from this folder, so that it finds `iced_drinks.dat`.

| Language | File                       | Run it from this folder                             | Needs                 |
|----------|----------------------------|-----------------------------------------------------|-----------------------|
| Python   | `least_squares_by_hand.py` | `python3 least_squares_by_hand.py`                  | `numpy`, `matplotlib` |
| MATLAB   | `least_squares_by_hand.m`  | type `least_squares_by_hand` at the prompt          | R2020b or later       |
| Julia    | `least_squares_by_hand.jl` | `include("least_squares_by_hand.jl")` at the REPL   | `Plots`               |
| R        | `least_squares_by_hand.R`  | `source("least_squares_by_hand.R")` in R or RStudio | nothing extra         |

The script prints four lines and shows a plot in a window. The R version also prints
the output of `lm()` for the same fit, as a check.

## Putting the pieces together

Write the program in English first. A least squares analysis has seven steps, and the
script marks each of them with a comment:

| Step                                         | What to look at in the script                      |
|----------------------------------------------|----------------------------------------------------|
| 1. read the numbers from the file            | the lines that find `DAY` and keep the last two fields |
| 2. build the design matrix                   | the line that builds `X`, and `k`                  |
| 3. solve the normal equations                | the line that computes `beta`                      |
| 4. fitted values, residuals, σ̂²              | `fitted`, `resid`, `sigma2`                        |
| 5. standard errors and Wald statistics       | `se` and `W`                                       |
| 6. R²                                        | `R2`                                               |
| 7. the residual plot                         | the scatter plot and the line at 0                 |

What changes for the homework:

* the file, and the line just before the data, which begins with `MAKE` there;
* the number of fields to keep at the end of each line: five, not two;
* which column is the response: read the header of the file, because MPG is not the
  last of the five columns;
* the design matrix: a column of ones and one column for each of the four inputs, so
  k = 5;
* the names in the printout.

Steps 3 to 7 do not change at all: the same lines work for any number of columns.

## Which function does what

| Task                                   | Python (`numpy`)                         | MATLAB                          | R                                | Julia                             |
|----------------------------------------|------------------------------------------|---------------------------------|----------------------------------|-----------------------------------|
| read the lines of a file               | `open(f).read().splitlines()`            | `readlines(f)`                  | `readLines(f)`                   | `readlines(f)`                    |
| find the line that begins with `DAY`   | `next(i for i, s in enumerate(lines) if s.startswith("DAY"))` | `find(startsWith(L, "DAY"))` | `grep("^DAY", L)`          | `findfirst(s -> startswith(s, "DAY"), L)` |
| split a line at spaces and tabs        | `s.split()`                              | `split(s)`                      | `strsplit(s, "[[:space:]]+")`    | `split(s)`                        |
| the last two fields                    | `s.split()[-2:]`                         | `f(end-1:end)`                  | `tail(f, 2)`                     | `split(s)[end-1:end]`             |
| a column of ones next to the inputs    | `np.column_stack([np.ones(n), x])`       | `[ones(n, 1) x]`                | `cbind(1, x)`                    | `[ones(n) x]`                     |
| solve A b = c                          | `np.linalg.solve(A, c)`                  | `A \ c`                         | `solve(A, c)`                    | `A \ c`                           |
| the inverse of A                       | `np.linalg.inv(A)`                       | `inv(A)`                        | `solve(A)`                       | `inv(A)`                          |
| the diagonal of A                      | `np.diag(A)`                             | `diag(A)`                       | `diag(A)`                        | `diag(A)` (`LinearAlgebra`)       |
| scatter plot with a line at 0          | `plt.scatter(u, v)`, `plt.axhline(0)`    | `scatter(u, v)`, `yline(0)`     | `plot(u, v)`, `abline(h = 0)`    | `scatter(u, v)`, `hline!([0])`    |

For a check, the same fit is one line in each language: `lm(y ~ x)` with `summary()` in
R, `fitlm` in MATLAB (it needs the Statistics and Machine Learning Toolbox), and `OLS`
in the Python package `statsmodels`. All of them add the intercept for you, except
`statsmodels`, which needs the column of ones, like the script.

A few things to watch for:

* **Keep the column of ones.** Without it, the fit is forced through the origin, which
  is a different model.
* **Divide by n - k, where k counts the intercept.** Here k = 2; with four inputs and an
  intercept, k = 5.
* **Keep the last fields of a line, not the first.** The names have spaces in them, so
  the number of fields differs from line to line, and the first fields are words.
* **Solve, do not invert, to get the estimate.** `solve` and `\` are more accurate than
  multiplying by the inverse. The inverse is needed only for the standard errors.

## Checking your output

* The script prints

      n = 15 days, k = 2 coefficients
      intercept  estimate  -56.181   se  21.288   W  -2.64
      TEMP       estimate    2.712   se   0.280   W   9.70
      sigma-hat = 9.410, R^2 = 0.879

  in every language: there is nothing random in it.
* In R, the columns `Estimate`, `Std. Error` and `t value` of the `lm()` output match the
  estimates, the standard errors and W, and `Residual standard error` is σ̂.
* In these data, each additional degree goes with about 2.7 more iced drinks sold, and
  the fit explains about 88% of the variation in sales. The residual plot shows no
  trend: the points scatter around 0, above and below, across the whole range of
  fitted values, with one day (Sat Jun 13) about 23 drinks below the line. That is what
  the plot looks like when a straight line is a reasonable model. Make the same plot
  for the car data and describe what you see.
