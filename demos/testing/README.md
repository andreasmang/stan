# Hypothesis testing: the examples in the lecture notes

Several examples in Section 2.10 of the lecture notes (Hypothesis Testing and p-Values)
work with specific numbers. These notebooks recompute every one of those numbers, say
where the data come from, and add a simulation or a plot where one helps.

| Notebook                | Example in the notes                                   | What it covers                                                                 |
|-------------------------|--------------------------------------------------------|--------------------------------------------------------------------------------|
| `mean-test.ipynb`       | a test for a mean                                      | a data set with mean 0.3 and variance 1; the Wald test, w = 3, p-value 0.0027; where 1.96 comes from; how good the normal approximation is for skewed data |
| `coin.ipynb`            | is this coin fair?; statistically significant, or important? | 575 heads in 1000 flips; how unusual that is for a fair coin; the four coins; why a tiny effect becomes significant with enough data |
| `mendel.ipynb`          | Mendel's peas                                          | where 9 : 3 : 3 : 1 comes from; the MLE and expected counts; Pearson's statistic t = 0.47 and p-value 0.93; the p-value checked by simulation |
| `multinomial-mle.ipynb` | the multinomial MLE and its figure                     | the counts (3, 7); why the log-likelihood has no maximum without the constraint; the figure; the Lagrange condition; a check with Mendel's counts |

Read them in any order.

The plots and printed results are saved inside the notebooks, so you can read them
(on GitHub, for example) without running anything. To run them, click the
**Open in Colab** link at the top of a notebook, or install Jupyter with
`python3 -m pip install notebook` and start it with `python3 -m notebook`, or open the
notebooks in VS Code. They need only `numpy` and `matplotlib`, and each one runs in a
few seconds. Each notebook ends with a few things to try.
