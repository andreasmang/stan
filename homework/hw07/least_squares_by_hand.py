# least_squares_by_hand.py
# MATH 166 -- Statistics (Prof. Andreas Mang)
# Homework 7 helper: a least squares fit in matrix form, its standard errors, and
# a residual plot.
#
# Read a data file whose header has to be skipped and whose names contain spaces,
# fit the line  SALES = b0 + b1 * TEMP  by least squares, print each coefficient
# with its standard error and Wald statistic, print sigma-hat and R^2, and plot the
# residuals against the fitted values. The data, in iced_drinks.dat in this folder,
# are made up: the daily high temperature and the number of iced drinks a coffee
# shop sold, on 15 days.
# Needs numpy and matplotlib.
#
# Run:  python3 least_squares_by_hand.py

import numpy as np
import matplotlib.pyplot as plt

# 1. Read the file. The data start on the line after the one that begins with DAY.
#    A day's name contains spaces, so keep the LAST two fields of each line.
lines = open("iced_drinks.dat").read().splitlines()
start = next(i for i, s in enumerate(lines) if s.startswith("DAY")) + 1
rows = [s.split()[-2:] for s in lines[start:] if s.strip()]   # skip empty lines
data = np.array(rows, dtype=float)
temp = data[:, 0]                         # the input
y = data[:, 1]                            # the response, SALES
n = len(y)

# 2. The design matrix: a column of ones (for the intercept), then one column per input.
X = np.column_stack([np.ones(n), temp])
k = X.shape[1]                            # the number of coefficients, here 2

# 3. Least squares: solve the normal equations (X^T X) beta = X^T y.
beta = np.linalg.solve(X.T @ X, X.T @ y)

# 4. Fitted values, residuals, and the estimate of sigma^2, which divides by n - k.
fitted = X @ beta
resid = y - fitted
sigma2 = np.sum(resid**2) / (n - k)

# 5. Standard errors: the square roots of the diagonal of sigma2 * (X^T X)^(-1).
se = np.sqrt(np.diag(sigma2 * np.linalg.inv(X.T @ X)))
W = beta / se                             # the Wald statistics for H0: beta_j = 0

# 6. R^2: the fraction of the variation of y around its mean that the fit explains.
R2 = 1 - np.sum(resid**2) / np.sum((y - np.mean(y))**2)

print(f"n = {n} days, k = {k} coefficients")
for name, b, s, w in zip(["intercept", "TEMP"], beta, se, W):
    print(f"{name:10s} estimate {b:8.3f}   se {s:7.3f}   W {w:6.2f}")
print(f"sigma-hat = {np.sqrt(sigma2):.3f}, R^2 = {R2:.3f}")

# 7. The residual plot.
plt.scatter(fitted, resid)
plt.axhline(0, color="black", linestyle="--")
plt.xlabel("fitted value")
plt.ylabel("residual")
plt.title("residuals against fitted values")
plt.show()                                # the script finishes when you close the window

# -----------------------------------------------------------------------------
# This script is part of STAN (Statistics: Theory, Applications & Numerics),
# the code repository for MATH 166 at Tufts University:
# https://github.com/andreasmang/stan
