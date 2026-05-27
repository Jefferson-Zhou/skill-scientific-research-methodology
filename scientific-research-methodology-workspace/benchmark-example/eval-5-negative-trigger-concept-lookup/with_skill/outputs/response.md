R-squared (R²) is the proportion of variance in your dependent variable that's explained by your independent variable(s). It ranges from 0 to 1. If R² = 0.75, that means 75% of the variation in Y is accounted for by the model, and 25% is unexplained (residual).

Mechanically, it's calculated as 1 minus the ratio of residual sum of squares to total sum of squares:

R² = 1 - (SS_res / SS_tot)

The key distinction from adjusted R-squared:

- **R²** always increases (or stays the same) when you add more predictors, even useless ones. It never penalizes you for throwing in junk variables.
- **Adjusted R²** corrects for this by penalizing additional predictors that don't improve the model enough. It can actually decrease if you add a variable that doesn't pull its weight.

So adjusted R² is what you want when comparing models with different numbers of predictors. Plain R² is fine when you have a single predictor (simple linear regression) or when you're not doing model comparison.

A quick way to remember: R² answers "how much variance does my model explain?" Adjusted R² answers "how much variance does my model explain, accounting for the fact that I might be overfitting by using too many predictors?"

One more thing for your midterm: R² does not tell you whether the relationship is causal, whether the model is correctly specified, or whether the coefficient estimates are unbiased. A high R² with a misspecified model is still a bad model.

Good luck tomorrow.
