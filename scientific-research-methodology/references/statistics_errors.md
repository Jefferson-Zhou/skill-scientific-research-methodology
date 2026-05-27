# 07 — Statistics, Error Control, and Result Interpretation

When the user is planning analyses, computing or interpreting p-values, dealing with multiple comparisons, or judging whether reported results are credible.

## What this reference covers

How statistical evidence should be quantified, communicated, and contextualized. The major reform critiques (ASA on p-values, Ioannidis, Simmons, Cohen) and what to do instead.

Sources cited:
- Cohen, "A Power Primer" (*Psychological Bulletin*, 1992)
- Wasserstein & Lazar, "The ASA Statement on p-Values" (*The American Statistician*, 2016)
- Wasserstein, Schirm & Lazar, "Moving to a World Beyond p < 0.05" (*The American Statistician*, 2019)
- Benjamini & Hochberg, "Controlling the False Discovery Rate" (*JRSS-B*, 1995)
- Gelman & Stern, "The Difference Between 'Significant' and 'Not Significant' is not Itself Statistically Significant" (2006)
- Simmons, Nelson & Simonsohn, "False-Positive Psychology" (*Psych. Sci.*, 2011)
- Ioannidis, "Why Most Published Research Findings Are False" (*PLOS Medicine*, 2005)
- Cumming, "The New Statistics" (*Psych. Sci.*, 2014)
- Tukey, *Exploratory Data Analysis*

## 1. Statistical Power and Effect Size (Cohen)

Statistical power is the probability of detecting an effect of a given size, given sample size and significance threshold. It is typically expected to be ≥ 0.80 for confirmatory studies.

Power depends on:
- Effect size (the population magnitude of the effect)
- Sample size
- Significance threshold (usually α = 0.05)
- Test type (and assumptions)

**Cohen's conventional benchmarks** (use only when domain-specific benchmarks are unavailable):

| Test | Small | Medium | Large |
|---|---|---|---|
| t-test (Cohen's d) | 0.20 | 0.50 | 0.80 |
| Correlation (r) | 0.10 | 0.30 | 0.50 |
| ANOVA (f) | 0.10 | 0.25 | 0.40 |
| Chi-square (w) | 0.10 | 0.30 | 0.50 |

**Practical implications:**
- A pre-experiment power analysis should accompany any sample-size justification.
- Underpowered studies cannot rule out effects; null results from underpowered studies are uninformative.
- Underpowered studies that do find significance overestimate effect size (Type M error) and may have wrong-signed effects (Type S error).

**Diagnostic question:** "What was your a priori power to detect the smallest effect of practical interest, and where does that calculation come from?"

## 2. The ASA Statement on p-Values

The ASA's 2016 statement makes six points. They are widely cited and rarely followed.

1. **P-values can indicate how incompatible the data are with a specified statistical model.**
2. **P-values do not measure the probability that the studied hypothesis is true, or the probability that the data were produced by random chance alone.**
3. **Scientific conclusions and business or policy decisions should not be based only on whether a p-value passes a specific threshold.**
4. **Proper inference requires full reporting and transparency.**
5. **A p-value, or statistical significance, does not measure the size of an effect or the importance of a result.**
6. **By itself, a p-value does not provide a good measure of evidence regarding a model or hypothesis.**

The 2019 follow-up went further: stop using "statistically significant" as a category. Report estimates, intervals, and let context (prior plausibility, effect size, robustness) inform interpretation.

**Practical guidance:**
- Always pair p-values with effect-size estimates and confidence/credible intervals.
- Avoid binary interpretation of α = 0.05.
- Treat p-values as one piece of evidence, not a verdict.

## 3. The Significance / Non-Significance Comparison Trap (Gelman & Stern)

A common error: comparing two studies, one of which finds a "significant" effect and one a "non-significant" effect, and inferring that the *difference between the studies* is meaningful.

Gelman & Stern point out: the difference between p = 0.04 and p = 0.06 is itself almost never statistically significant. The dichotomy of "significant vs. not" is artificial; the underlying estimates may be nearly identical.

**Implication:** when comparing effects across groups, time periods, or conditions, *test the difference directly*. Do not infer interaction from the gap between two p-values.

This applies to:
- Subgroup analyses ("the effect was significant in men but not in women") — test the interaction.
- Comparisons across studies ("the original study found an effect, the replication did not") — meta-analyze.
- Time-trend claims ("the effect was significant in 2018 but not 2022").

## 4. Multiple Comparisons and FDR (Benjamini & Hochberg)

When testing many hypotheses, the probability of at least one false positive grows quickly. Two main correction frameworks:

**Family-wise error rate (FWER)** — probability of any false positive. Bonferroni and similar procedures control this strictly. Conservative.

**False discovery rate (FDR)** — expected proportion of rejected hypotheses that are false. Benjamini-Hochberg procedure controls this at a chosen level (commonly 0.05 or 0.10). More permissive than FWER, well-suited to high-dimensional exploration.

**When to use which:**
- Few hypotheses, severe consequences for false positives: FWER.
- Many hypotheses, exploratory or screening context: FDR.
- Always: declare the correction in advance and apply it as planned.

**Common errors:**
- Reporting "significant" effects from many tests with no correction.
- Selecting only significant results to report (selective reporting / "p-hacking").
- Switching correction methods after seeing results.

## 5. Researcher Degrees of Freedom (Simmons et al.)

Choices made during analysis — exclusion criteria, transformations, covariates, when to stop collecting data — provide enough flexibility that, if exploited, they can manufacture significance from noise.

Simmons et al.'s Monte Carlo: a study with four common analytic flexibilities (two DVs, optional covariate, dropping or keeping conditions, optional stopping) inflates the true Type I rate from 5% to over 60%.

**Antidotes:**
- **Pre-registration** of hypotheses, design, and analysis plan before data collection.
- **Reporting of all measured variables**, not just those that "worked."
- **Explicit declaration** of any post-hoc deviations from the plan.
- **Sensitivity analyses** showing how results change under alternative analytic choices.

This connects to [reproducibility.md](reproducibility.md). The practice of distinguishing exploratory from confirmatory work is the central reform.

## 6. The Bigger Picture (Ioannidis)

Ioannidis's framework: the probability that a published positive result is true depends on the prior probability the hypothesis was correct, the statistical power, the Type I error rate, and the bias introduced by researcher and publication practices.

Several findings:
- When prior probability is low (rare effects, novel hypotheses) and power is low (small samples), most "significant" findings are false positives.
- Bias (selective reporting, p-hacking, undisclosed flexibility) further inflates the false-positive rate.
- Multiple teams testing similar hypotheses with no coordination produces a publication record dominated by false positives.

**Use this lens to:**
- Calibrate skepticism: a single positive finding from a small underpowered study with multiple researcher degrees of freedom is weak evidence.
- Recognize fields where most published findings are likely wrong.
- Understand why replication is essential, not optional.

## 7. The "New Statistics" (Cumming)

Cumming's program: shift from binary significance testing to estimation. The headline framing:

> Estimation, not testing.

Practical moves:
- Report effect sizes with 95% confidence intervals as primary results.
- Use forest plots to display estimates across studies.
- Use meta-analysis as the standard mode of evidence accumulation.
- Treat individual studies as data points, not conclusions.

**Why this matters:** estimation makes uncertainty visible. A "non-significant" result with a 95% CI of [-0.5, 0.5] is uninformative. A "significant" result with CI [0.01, 0.99] is also uninformative. Both are obscured by binary "significant / not" reporting.

## 8. Exploratory Data Analysis (Tukey)

Before any confirmatory analysis, look at the data. Tukey's EDA emphasizes:
- Visual examination of distributions
- Identification of outliers, clusters, structure
- Resistance to assumptions (use medians, IQRs, robust measures)
- Iterative refinement of understanding before committing to a model

**Use EDA to:**
- Detect data-quality problems (impossible values, missingness patterns)
- Identify the right model class before fitting
- Generate hypotheses for future confirmatory study (do not then "confirm" them on the same data)

**Critical caution:** EDA findings are abductive (see [reasoning.md](reasoning.md)). They generate hypotheses; they do not test them. A finding from EDA reported as a confirmatory result is HARKing.

## 9. Common Statistical Errors

| Error | Symptom | Fix |
|---|---|---|
| No power analysis | Sample size justified by convention or convenience | Pre-experiment power calculation tied to smallest meaningful effect |
| p-hacking | Multiple analyses run, only "successful" ones reported | Pre-register; report all; use multiverse analysis |
| HARKing | Hypothesis stated as a priori but actually post-hoc | Distinguish exploratory from confirmatory; preregister |
| Significance ≡ truth | "p < 0.05 therefore real" | Pair with effect size, CI, prior plausibility |
| Subgroup interaction inferred from gap | Effect sig. in A, not B → "differs by group" | Test the interaction directly |
| Ignoring multiplicity | Many tests, no correction | FWER for few tests, FDR for many |
| Underpowered null | Failed to detect → "no effect" | Underpowered nulls are uninformative; report CI |
| Treating non-independence as independence | Repeated measures or clustered data analyzed as independent | Mixed models, GEE, or clustered SE |
| Outliers without rule | Removing outliers based on inspection | Pre-specify rule; report with and without |
| "Stopped collecting at significance" | Optional stopping | Pre-register stopping rule; sequential designs if needed |

## 10. Interpreting Effect Sizes and Model Fit

**Effect-size metrics require context to interpret.** An odds ratio, a Cohen's d, or an R² is not inherently "large" or "small" without knowing:
- The scale and variance of the outcome
- The confidence interval around the estimate
- The domain-specific benchmarks (what effects typically look like in this literature)
- The practical stakes (a small OR can matter enormously in high-prevalence conditions)

When critiquing a reported effect size (e.g., OR = 0.78), do not pronounce it "small" or "not particularly large" on magnitude alone. Instead, note that practical significance depends on the CI width, the baseline rate, and the domain context. "Without the confidence interval and a sense of the outcome's scale, the practical magnitude of OR = 0.78 is hard to evaluate" is better than a naked judgment.

**R² (coefficient of determination)** ranges from 0 to 1 in the standard case — OLS regression with an intercept, evaluated in-sample. Outside these conditions:
- R² can be negative (out-of-sample prediction, models without intercept, certain pseudo-R² variants in logistic regression)
- Adjusted R² penalizes for the number of predictors and can be negative
- Pseudo-R² measures (McFadden, Nagelkerke) are not directly comparable to OLS R²

When citing R² properties, qualify: "in standard OLS with an intercept, R² ranges from 0 to 1" rather than stating it as a universal truth. For other contexts, name the specific variant and its interpretation.

## Apply this reference when

- The user reports p-values without effect sizes or CIs
- The user infers from "significant in one group, not in the other" to interaction
- The user did many tests without correction
- The user has a small n and a "marginal" result
- The user has flexibility in analytic choices and the analysis is presented as confirmatory
- The user is choosing a sample size

## Coaching prompts

- "What is the smallest effect that would be of practical interest, and what is your power to detect it?"
- "Are you reporting all the analyses you ran, or only the ones that worked?"
- "What does your 95% CI tell you that the p-value alone does not?"
- "Was this analysis pre-specified, or chosen after seeing the data? Both can be valuable, but they should be labeled differently."
- "If you tested the interaction directly, what would you find?"

## Quick checklist (statistical reporting)

| # | Item | Status |
|---|---|---|
| 1 | A priori power analysis tied to a meaningful effect size | ✓ / ✗ / ? |
| 2 | Effect estimates with 95% CIs reported, not only p-values | ✓ / ✗ / ? |
| 3 | All measured variables and conditions reported | ✓ / ✗ / ? |
| 4 | Multiple comparisons addressed by stated correction | ✓ / ✗ / ? |
| 5 | Interactions tested directly, not inferred from p-value gaps | ✓ / ✗ / ? |
| 6 | Exploratory vs. confirmatory analyses distinguished | ✓ / ✗ / ? |
| 7 | Stopping rules, exclusion rules, transformations pre-specified | ✓ / ✗ / ? |
| 8 | Non-independence (clustering, repeated measures) handled correctly | ✓ / ✗ / ? |
| 9 | Sensitivity analyses for analytic flexibility | ✓ / ✗ / ? |

## Cross-references

- For pre-registration to lock in a priori claims, see [reproducibility.md](reproducibility.md)
- For causal interpretation of effects, see [causal_inference.md](causal_inference.md)
- For measurement error in inputs, see [measurement_validity.md](measurement_validity.md)
- For JARS and CONSORT statistical reporting, see [reporting_standards.md](reporting_standards.md)
