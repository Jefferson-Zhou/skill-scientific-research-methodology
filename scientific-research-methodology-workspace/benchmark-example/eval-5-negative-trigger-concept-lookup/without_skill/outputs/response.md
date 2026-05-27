Good question, and a common point of confusion. Here's the clean version:

## R-squared (R²)

**What it represents:** the proportion of variance in the dependent variable (Y) that is explained by your model's predictors (X).

**Formula:**
$$R^2 = 1 - \frac{SS_{res}}{SS_{tot}}$$

Where:
- $SS_{res}$ = sum of squared residuals (errors your model makes)
- $SS_{tot}$ = total sum of squares (variance of Y around its mean)

**Range:** 0 to 1 (for OLS with an intercept)
- R² = 0 → your model explains none of the variance (no better than predicting the mean)
- R² = 1 → your model explains all the variance (perfect fit)
- R² = 0.75 → "75% of the variance in Y is explained by the model"

**The catch:** R² *never decreases* when you add a predictor, even a useless one. Add random noise as a variable and R² will go up (or stay the same) by pure chance. This is why it's a bad tool for comparing models with different numbers of predictors.

## Adjusted R-squared

**What it represents:** R², but penalized for the number of predictors. It only goes up if a new predictor improves the model *more than would be expected by chance*.

**Formula:**
$$R^2_{adj} = 1 - \frac{(1-R^2)(n-1)}{n-k-1}$$

Where:
- $n$ = number of observations
- $k$ = number of predictors

**Key behaviors:**
- Can *decrease* when you add a useless predictor
- Always ≤ R²
- Can technically be negative if your model is worse than just predicting the mean
- Use it when comparing models with different numbers of predictors

## Quick mental model

| | R² | Adjusted R² |
|---|---|---|
| Measures | Goodness of fit | Goodness of fit, penalized for complexity |
| Adding a useless variable | Goes up (or stays same) | Goes down |
| Comparing models with different # of predictors | Don't use | Use this |
| Interpreting a single model's fit | Use this | Fine too |

## One-liner for the exam

R² tells you *how much variance your model explains*. Adjusted R² tells you the same thing but *docks you for using too many predictors*.

Good luck on the midterm.
