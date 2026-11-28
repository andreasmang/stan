# least_squares_by_hand.jl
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
# Needs the package Plots; LinearAlgebra comes with Julia.
#
# Run:  include("least_squares_by_hand.jl")   (at the Julia REPL, from this folder)

using LinearAlgebra, Statistics, Printf
using Plots

# 1. Read the file. The data start on the line after the one that begins with DAY.
#    A day's name contains spaces, so keep the LAST two fields of each line.
L = readlines("iced_drinks.dat")
start = findfirst(s -> startswith(s, "DAY"), L) + 1
rows = [split(s)[end-1:end] for s in L[start:end] if !isempty(strip(s))]   # skip empty lines
data = [parse(Float64, r[j]) for r in rows, j in 1:2]
temp = data[:, 1]                      # the input
y = data[:, 2]                         # the response, SALES
n = length(y)

# 2. The design matrix: a column of ones (for the intercept), then one column per input.
X = [ones(n) temp]
k = size(X, 2)                         # the number of coefficients, here 2

# 3. Least squares: solve the normal equations (X^T X) beta = X^T y.
beta = (X' * X) \ (X' * y)

# 4. Fitted values, residuals, and the estimate of sigma^2, which divides by n - k.
fitted = X * beta
resid = y - fitted
sigma2 = sum(resid .^ 2) / (n - k)

# 5. Standard errors: the square roots of the diagonal of sigma2 * (X^T X)^(-1).
se = sqrt.(diag(sigma2 * inv(X' * X)))
W = beta ./ se                         # the Wald statistics for H0: beta_j = 0

# 6. R^2: the fraction of the variation of y around its mean that the fit explains.
R2 = 1 - sum(resid .^ 2) / sum((y .- mean(y)) .^ 2)

@printf("n = %d days, k = %d coefficients\n", n, k)
for (name, b, s, w) in zip(["intercept", "TEMP"], beta, se, W)
    @printf("%-10s estimate %8.3f   se %7.3f   W %6.2f\n", name, b, s, w)
end
@printf("sigma-hat = %.3f, R^2 = %.3f\n", sqrt(sigma2), R2)

# 7. The residual plot.
pl = scatter(fitted, resid; label = "", xlabel = "fitted value", ylabel = "residual",
             title = "residuals against fitted values")
hline!(pl, [0]; color = :black, linestyle = :dash, label = "")
display(pl)

# -----------------------------------------------------------------------------
# This script is part of STAN (Statistics: Theory, Applications & Numerics),
# the code repository for MATH 166 at Tufts University:
# https://github.com/andreasmang/stan
