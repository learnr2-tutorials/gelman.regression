# Project guide: gelman.regression

`gelman.regression` is a learnr2 tutorial package with one tutorial per
chapter of *Regression and Other Stories* (2020) by Andrew Gelman,
Jennifer Hill, and Aki Vehtari, covering measurement and visualization,
probability and fake-data simulation, classical and Bayesian linear
regression (**rstanarm**), cross-validation (**loo**), variable
transformations, logistic and count generalized linear models, power and
sample-size design, poststratification and imputation, randomized and
observational causal inference (**MatchIt**, **WeightIt**, **AER**), and
multilevel and nonlinear models.

## Read first: making-tutorials

The rules for every tutorial live in
**[learnr2-tutorials/making-tutorials](https://github.com/learnr2-tutorials/making-tutorials)**
(locally:
[`../making-tutorials/`](https://learnr2-tutorials.github.io/making-tutorials/)):
its
[guide](https://github.com/learnr2-tutorials/making-tutorials/blob/main/guide.md)
and [style
rules](https://github.com/learnr2-tutorials/making-tutorials/blob/main/style.md).
Read them first. They are the default wherever this file is silent.

## The source

**[*Regression and Other
Stories*](https://avehtari.github.io/ROS-Examples/)** (1st edition,
2020; Cambridge University Press) by Andrew Gelman, Jennifer Hill, and
Aki Vehtari, with companion examples at
[avehtari/ROS-Examples](https://github.com/avehtari/ROS-Examples).

**License: Personal use only (“This PDF is free to view and download for
personal use only. Not for re-distribution, re-sale or use in derivative
works.”).**

**The guide’s *restate* rules apply** (§7, *The source’s license*).
Restate every chapter’s points in our own words and write original R
code and graphics rather than copying prose, code, or figures from the
book. There is no license acknowledgment sentence in Summary: the
Introduction’s first sentence names the chapter and links
`<https://avehtari.github.io/ROS-Examples/>`, and the Summary repeats
that link in the past tense. Every tutorial is checked against the
chapter’s extracted PDF text with
`python3 tools/overlap.py <tutorial.qmd> <chapter.txt>`, which must
report `0 copied run(s) of 8+ words`.

Each chapter’s tutorial:

| \# | Directory | Chapter | Book pages | PDF pages |
|----|----|----|----|----|
| 1 | `overview` | Chapter 1: Overview | 3-20 | 17-34 |
| 2 | `data-and-measurement` | Chapter 2: Data and Measurement | 21-34 | 35-48 |
| 3 | `mathematics-and-probability` | Chapter 3: Some Basic Methods in Mathematics and Probability | 35-48 | 49-62 |
| 4 | `statistical-inference` | Chapter 4: Statistical Inference | 49-68 | 63-82 |
| 5 | `simulation` | Chapter 5: Simulation | 69-78 | 83-94 |
| 6 | `regression-background` | Chapter 6: Background on Regression Modeling | 81-92 | 95-106 |
| 7 | `single-predictor` | Chapter 7: Linear Regression with a Single Predictor | 93-102 | 107-116 |
| 8 | `fitting-regression` | Chapter 8: Fitting Regression Models | 103-112 | 117-126 |
| 9 | `prediction-and-bayesian` | Chapter 9: Prediction and Bayesian Inference | 113-130 | 127-144 |
| 10 | `multiple-predictors` | Chapter 10: Linear Regression with Multiple Predictors | 131-152 | 145-166 |
| 11 | `assumptions-and-diagnostics` | Chapter 11: Assumptions, Diagnostics, and Model Evaluation | 153-182 | 167-196 |
| 12 | `transformations` | Chapter 12: Transformations and Regression | 183-214 | 197-230 |
| 13 | `logistic-regression` | Chapter 13: Logistic Regression | 217-240 | 231-254 |
| 14 | `working-with-logistic` | Chapter 14: Working with Logistic Regression | 241-262 | 255-276 |
| 15 | `other-glms` | Chapter 15: Other Generalized Linear Models | 263-288 | 277-304 |
| 16 | `design-and-sample-size` | Chapter 16: Design and Sample Size Decisions | 291-312 | 305-326 |
| 17 | `poststratification-missing` | Chapter 17: Poststratification and Missing-Data Imputation | 313-336 | 327-352 |
| 18 | `randomized-experiments` | Chapter 18: Causal Inference and Randomized Experiments | 339-362 | 353-376 |
| 19 | `regression-on-treatment` | Chapter 19: Causal Inference Using Regression on the Treatment Variable | 363-382 | 377-396 |
| 20 | `observational-studies` | Chapter 20: Observational Studies with All Confounders Assumed to Be Measured | 383-420 | 397-434 |
| 21 | `additional-causal-topics` | Chapter 21: Additional Topics in Causal Inference | 421-454 | 435-470 |
| 22 | `advanced-regression` | Chapter 22: Advanced Regression and Multilevel Models | 457-472 | 471-488 |

## What this package sets

- **Package name:** `gelman.regression` takes lead author Andrew
  Gelman’s surname and `regression` from *Regression and Other Stories*.
- **Fast Bayesian and classical fitting:** Where the chapter teaches
  Bayesian regression and posterior predictive simulation
  (`posterior_epred()`, `posterior_predict()`, `loo()`), fit precompiled
  models with **rstanarm**
  (`stan_glm(..., chains = 2, iter = 1000, refresh = 0, seed = 1)`),
  keeping at most two or three `stan_glm()` calls per tutorial so every
  tutorial renders in under 20 seconds with no `cache: true`.
- **Data:** Use CRAN packages where available
  ([`rstanarm::kidiq`](https://mc-stan.org/rstanarm/reference/rstanarm-datasets.html),
  [`rstanarm::wells`](https://mc-stan.org/rstanarm/reference/rstanarm-datasets.html),
  [`rstanarm::roaches`](https://mc-stan.org/rstanarm/reference/rstanarm-datasets.html),
  [`rstanarm::radon`](https://mc-stan.org/rstanarm/reference/rstanarm-datasets.html),
  [`babynames::babynames`](https://rdrr.io/pkg/babynames/man/babynames.html),
  [`HistData::PearsonLee`](https://friendly.github.io/HistData/reference/PearsonLee.html),
  [`MASS::newcomb`](https://rdrr.io/pkg/MASS/man/newcomb.html),
  [`MatchIt::lalonde`](https://kosukeimai.github.io/MatchIt/reference/lalonde.html)),
  alongside compact published CSVs converted from
  `avehtari/ROS-Examples` (`hibbs.csv` and `electric.csv` in `overview`;
  `health.csv` in `data-and-measurement`; `mile.csv` and `earnings.csv`
  in `mathematics-and-probability`; `riverbay.csv` in
  `statistical-inference`; `congress.csv` in `multiple-predictors`;
  `mesquite.csv` in `transformations`; `SIS.csv` in
  `poststratification-missing`; `sesame.csv` in
  `randomized-experiments`; `cc2.csv` in `observational-studies`;
  `chile.csv` in `additional-causal-topics`; and `golf.csv` in
  `advanced-regression`). Each file ships once in the first tutorial
  that uses it, documented in `data/README.txt`, and later tutorials
  copy it at render via
  `system.file(..., package = "gelman.regression")`.
- **Voice questions:** every tutorial has three
  (`allow_audio = TRUE, allow_text = FALSE, max_seconds = 45`), usually
  one after each topic’s finished plot and one on a recent knowledge
  drop. The Introduction tells students to open the tutorial in Chrome
  or Edge.
- **Help-page exercises:** each of the first two tutorials (Chapters 1
  and 2) has exactly one help-page exercise (`?<dataset_or_function>`);
  Chapters 3 to 22 have none.

## Departures from the guide

None. Record any departure here: name the rule, say what this package
does instead, and why. Mark a known gap that is not yet fixed *not yet
done*.
