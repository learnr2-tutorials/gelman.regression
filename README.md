
<!-- README.md is generated from README.Rmd. Edit ONLY this file if you need to make a change in README.md. But, after you edit it, you run `rmarkdown::render("README.Rmd")` in order to create the new README.md, which is the thing which is actually used. -->

# Regression and Other Stories Tutorials

<!-- badges: start -->

[![R build
status](https://github.com/learnr2-tutorials/gelman.regression/workflows/R-CMD-check/badge.svg)](https://github.com/learnr2-tutorials/gelman.regression/actions)
<!-- badges: end -->

Package website:
<https://learnr2-tutorials.github.io/gelman.regression/>

## About this package

**gelman.regression** is a collection of tutorials, one per chapter,
accompanying [*Regression and Other
Stories*](https://avehtari.github.io/ROS-Examples/) by Andrew Gelman,
Jennifer Hill, and Aki Vehtari. Students work through measurement,
simulation, classical and Bayesian linear regression (**rstanarm**),
diagnostics and cross-validation (**loo**), transformations, logistic
and generalized linear models, study design, poststratification and
missing-data imputation, causal inference from experiments and
observational data (**MatchIt**, **WeightIt**), and multilevel and
nonlinear models in R, using AI to build an analysis in their own Quarto
document. Built with **[learnr2](https://github.com/PPBDS/learnr2)**.

## Installation

``` r
remotes::install_github("learnr2-tutorials/gelman.regression", dependencies = TRUE)
```

## Suggested paths

Adapted from the course outlines in the preface of [*Regression and
Other Stories*](https://avehtari.github.io/ROS-Examples/):

- **Basic linear regression:** Tutorials 1 through 5 for statistical and
  simulation foundations, followed by Tutorials 6 through 9 on
  single-predictor linear and Bayesian regression and Tutorials 10
  through 12 on multiple predictors, diagnostics, and transformations.
- **Applied regression and causal inference:** Tutorials 1 through 12 on
  linear regression, Tutorial 13 on logistic regression, Tutorials 16
  and 17 on study design and poststratification, and Tutorials 18
  through 21 on randomized and observational causal inference.
- **Generalized linear and advanced models:** Tutorials 1 through 12 for
  review, Tutorials 13 through 15 on logistic, count, and robust
  generalized linear models, Tutorials 16 through 21 on design,
  poststratification, and causal inference, and Tutorial 22 on
  multilevel and nonlinear models.
- **Causal inference focus:** Tutorials 1, 7, 10, 11, and 13 for
  regression foundations, followed by Tutorials 18 through 21 in detail.

Note on shared data files: Tutorials 5 and 12 download `earnings.csv`
shipped by Tutorial 3 (`mathematics-and-probability`); Tutorials 7, 8,
and 9 download `hibbs.csv` shipped by Tutorial 1 (`overview`); Tutorials
16 and 19 download `electric.csv` shipped by Tutorial 1 (`overview`);
and Tutorial 21 downloads `sesame.csv` shipped by Tutorial 18
(`randomized-experiments`).

## Tutorials

    learnr2::run_tutorial(name = "overview",
                         package = "gelman.regression")

- *Overview* (“overview”). Chapter 1.
- *Data and Measurement* (“data-and-measurement”). Chapter 2.
- *Some Basic Methods in Mathematics and Probability*
  (“mathematics-and-probability”). Chapter 3.
- *Statistical Inference* (“statistical-inference”). Chapter 4.
- *Simulation* (“simulation”). Chapter 5.
- *Background on Regression Modeling* (“regression-background”). Chapter
  6.
- *Linear Regression with a Single Predictor* (“single-predictor”).
  Chapter 7.
- *Fitting Regression Models* (“fitting-regression”). Chapter 8.
- *Prediction and Bayesian Inference* (“prediction-and-bayesian”).
  Chapter 9.
- *Linear Regression with Multiple Predictors* (“multiple-predictors”).
  Chapter 10.
- *Assumptions, Diagnostics, and Model Evaluation*
  (“assumptions-and-diagnostics”). Chapter 11.
- *Transformations and Regression* (“transformations”). Chapter 12.
- *Logistic Regression* (“logistic-regression”). Chapter 13.
- *Working with Logistic Regression* (“working-with-logistic”). Chapter
  14.
- *Other Generalized Linear Models* (“other-glms”). Chapter 15.
- *Design and Sample Size Decisions* (“design-and-sample-size”). Chapter
  16.
- *Poststratification and Missing-Data Imputation*
  (“poststratification-missing”). Chapter 17.
- *Causal Inference and Randomized Experiments*
  (“randomized-experiments”). Chapter 18.
- *Causal Inference Using Regression on the Treatment Variable*
  (“regression-on-treatment”). Chapter 19.
- *Observational Studies with All Confounders Assumed to Be Measured*
  (“observational-studies”). Chapter 20.
- *Additional Topics in Causal Inference* (“additional-causal-topics”).
  Chapter 21.
- *Advanced Regression and Multilevel Models* (“advanced-regression”).
  Chapter 22.
