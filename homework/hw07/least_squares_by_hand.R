# least_squares_by_hand.R
# MATH 166 -- Statistics (Prof. Andreas Mang)
# Homework 7 helper: a least squares fit in matrix form, its standard errors, and
# a residual plot.
#
# Read a data file whose header has to be skipped and whose names contain spaces,
# fit the line  SALES = b0 + b1 * TEMP  by least squares, print each coefficient
# with its standard error and Wald statistic, print sigma-hat and R^2, and plot the
# residuals against the fitted values. The data, in iced_drinks.dat in this folder,
# are made up: the daily high temperature and the number of iced drinks a coffee
# shop sold, on 15 days. At the end, lm() does the same fit in one line, as a check.
# Base R only; no packages needed.
#
# Run:  source("least_squares_by_hand.R")     (in R or RStudio, from this folder)

# 1. Read the file. The data start on the line after the one that begins with DAY.
#    A day's name contains spaces, so keep the LAST two fields of each line.
L <- readLines("iced_drinks.dat")
L <- L[(grep("^DAY", L) + 1):length(L)]
L <- trimws(L[nzchar(trimws(L))])                  # skip empty lines
fields <- strsplit(L, "[[:space:]]+")              # split at any run of spaces and tabs
data <- t(sapply(fields, function(f) as.numeric(tail(f, 2))))
temp <- data[, 1]                                  # the input
y <- data[, 2]                                     # the response, SALES
n <- length(y)

# 2. The design matrix: a column of ones (for the intercept), then one column per input.
X <- cbind(1, temp)
k <- ncol(X)                                       # the number of coefficients, here 2

# 3. Least squares: solve the normal equations (X^T X) beta = X^T y.
beta <- solve(t(X) %*% X, t(X) %*% y)

# 4. Fitted values, residuals, and the estimate of sigma^2, which divides by n - k.
fitted <- X %*% beta
resid <- y - fitted
sigma2 <- sum(resid^2) / (n - k)

# 5. Standard errors: the square roots of the diagonal of sigma2 * (X^T X)^(-1).
se <- sqrt(diag(sigma2 * solve(t(X) %*% X)))
W <- beta / se                                     # the Wald statistics for H0: beta_j = 0

# 6. R^2: the fraction of the variation of y around its mean that the fit explains.
R2 <- 1 - sum(resid^2) / sum((y - mean(y))^2)

cat(sprintf("n = %d days, k = %d coefficients\n", n, k))
names <- c("intercept", "TEMP")
for (j in 1:k) {
  cat(sprintf("%-10s estimate %8.3f   se %7.3f   W %6.2f\n", names[j], beta[j], se[j], W[j]))
}
cat(sprintf("sigma-hat = %.3f, R^2 = %.3f\n", sqrt(sigma2), R2))

# 7. The residual plot.
plot(fitted, resid, xlab = "fitted value", ylab = "residual",
     main = "residuals against fitted values")
abline(h = 0, lty = 2)

# The same fit with lm(), which adds the intercept by itself: compare the columns
# "Estimate", "Std. Error" and "t value" with the numbers printed above.
print(summary(lm(y ~ temp)))

# -----------------------------------------------------------------------------
# This script is part of STAN (Statistics: Theory, Applications & Numerics),
# the code repository for MATH 166 at Tufts University:
# https://github.com/andreasmang/stan
