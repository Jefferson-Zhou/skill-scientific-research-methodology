# 05 — Causal Inference

When the user is making causal claims — whether from a randomized trial, a quasi-experiment, or observational data. Covers the modern framework for defining, identifying, and estimating causal effects.

## What this reference covers

The conceptual machinery (potential outcomes, counterfactuals), the graphical machinery (DAGs, confounding), and the practical machinery (target trials, g-methods) for causal claims. Especially relevant when randomization is not available.

Sources cited:
- Rubin, "Estimating Causal Effects of Treatments in Randomized and Nonrandomized Studies" (1974)
- Pearl, "Causal Diagrams for Empirical Research" (1995)
- Hernán & Robins, *Causal Inference: What If* (2025)
- Shadish, Cook & Campbell (cross-reference)

## 1. The Potential Outcomes Framework (Rubin)

The causal effect of a treatment is defined as the difference between two *potential outcomes*: what would happen to a unit if treated, and what would happen to the same unit if not treated. Only one is ever observed; the other is the *counterfactual*.

Notation: for unit i, Y_i(1) is the outcome under treatment, Y_i(0) under control. The individual causal effect is Y_i(1) − Y_i(0). It is fundamentally unobservable — the "fundamental problem of causal inference."

We typically estimate *average* causal effects: ATE = E[Y(1) − Y(0)]. Identification of this average requires assumptions.

**Three identification assumptions for randomized trials:**
- **Exchangeability**: treatment is independent of potential outcomes. Random assignment guarantees this.
- **Positivity**: every unit has nonzero probability of receiving each treatment.
- **Consistency**: a unit's observed outcome under their assigned treatment equals their potential outcome under that treatment (the treatment is well-defined).

In observational studies, exchangeability does not hold automatically; it must be argued for, conditional on observed covariates. This is the central challenge.

## 2. Causal Diagrams (Pearl)

A directed acyclic graph (DAG) represents causal relationships. Variables are nodes; arrows represent direct causal effects. The DAG encodes the researcher's qualitative causal assumptions — what causes what — and from those assumptions, the rules of *d-separation* tell us which conditional independencies should hold and, crucially, which variables to control for.

**Three structural patterns:**

**Chain (X → Z → Y):** Z is a mediator. Conditioning on Z blocks the path from X to Y. Often you do *not* want to condition on Z if you want the total effect of X on Y.

**Fork (X ← Z → Y):** Z is a confounder. Conditioning on Z removes the spurious association between X and Y. You *do* want to control for Z.

**Collider (X → Z ← Y):** Z is a collider. Conditioning on Z *creates* a spurious association between X and Y. Common error: throwing all available variables into a regression "just to be safe" can introduce collider bias.

**Practical implications:**
- "Control for everything you measured" is wrong. Some controls remove bias, others introduce it. The DAG tells you which.
- Pre-treatment vs. post-treatment matters: post-treatment controls (especially mediators and colliders) typically bias the effect estimate.
- M-bias: conditioning on a pre-treatment collider that has unmeasured causes can introduce bias.

**Backdoor criterion:** to estimate the causal effect of X on Y, find a set of variables that blocks every "backdoor path" (path from X to Y that starts with an arrow into X) without containing any descendants of X. Conditioning on this set identifies the causal effect.

**Diagnostic question:** When the user includes a variable as a control, ask why. The answer should be a path on the DAG that is being blocked, not "it was significant in a univariate test."

## 3. Modern Causal Inference (Hernán & Robins)

*Causal Inference: What If* operationalizes potential outcomes and DAGs into a workable empirical methodology. Several key concepts:

**The target trial.** Even when only observational data is available, ask: what is the *hypothetical randomized trial* that would answer this causal question? Specify its eligibility criteria, treatment strategies, assignment, follow-up, outcome, and analysis plan. Then evaluate the observational study by how closely it can emulate the target trial. This forces clarity about the causal question and makes implicit assumptions visible.

**Time zero.** When does follow-up start? In a trial, at randomization. In observational data, you must define an analogous time zero. Errors here (immortal time bias, prevalent user bias) distort effect estimates.

**Treatment strategies, not just point treatments.** Most real-world causal questions are about *strategies* over time ("start treatment when X happens") rather than fixed point exposures. These require dynamic methods.

**Confounding by indication.** In observational studies of treatments, the very reason a patient was prescribed a treatment is correlated with their prognosis. This is the dominant source of bias in pharmacoepidemiology and similar settings. Standard regression typically does not handle it adequately.

**G-methods (g-formula, IPW, g-estimation).** Standard regression breaks down when there is time-varying confounding affected by prior treatment. G-methods are designed for this case. If the user is analyzing longitudinal data with time-varying treatment and confounders, standard regression is wrong. Route them to g-methods.

## 4. Identification Strategies (taxonomy)

Different study designs identify causal effects under different assumptions. Each assumption is testable to varying degrees.

| Strategy | Identification assumption | Testability |
|---|---|---|
| Randomized trial | Exchangeability by design | High — the design enforces it |
| Conditional exchangeability (regression / matching / propensity scores) | Conditional on measured covariates, treatment is as-if random | Low — depends on no unmeasured confounders |
| Instrumental variables | Instrument affects outcome only through treatment | Partial — exclusion restriction often untestable |
| Regression discontinuity | At the cutoff, treatment is as-if random | High at the cutoff; low away from it |
| Difference-in-differences | Parallel trends would have held absent treatment | Partial — pre-trend visualization |
| Front-door criterion | Mechanism mediator is fully observed | High when applicable; rare in practice |
| Synthetic control | Donor pool reproduces pre-treatment trajectory | Partial — pre-treatment fit |

**Diagnostic for any causal claim:**
1. What is the identification strategy?
2. What is the key assumption?
3. What evidence is offered for that assumption?
4. What sensitivity analyses test the assumption's violation?

When elements are missing, name *which* ones and explain *why* each gap matters for this specific claim — don't just count how many criteria pass or fail. "The study lacks a sensitivity analysis, which matters here because the confounding-by-indication threat is strong" is more useful than "fails on one of four."

## 5. Common Causal-Inference Errors

| Error | Symptom | Fix |
|---|---|---|
| "Correlation is causation" | Regression coefficient interpreted causally without identification strategy | State strategy, defend assumption, run sensitivity |
| Throw-everything-in regression | All available covariates added "to control for confounding" | Draw DAG, use backdoor criterion |
| Conditioning on mediator | Adjusting for a post-treatment variable that is on the causal path | Distinguish total vs. direct effect; remove mediator from total-effect estimation |
| Conditioning on collider | Adjusting for a common consequence of treatment and outcome | Identify colliders via DAG; do not condition |
| Selection bias from outcome-dependent sampling | Sample defined by an outcome-related variable | Re-weight or re-sample to undo selection |
| Immortal time bias | Time during which outcome could not occur misclassified | Define time zero precisely; emulate target trial |
| No sensitivity analysis | Causal effect reported as point estimate; no test of unmeasured confounding | E-value or Rosenbaum bounds; quantify required confounding |
| Mistaking statistical significance for causal evidence | Significant association labeled as causal | Identification, not significance, makes a claim causal |

## 6. Sensitivity Analysis

Causal claims rest on assumptions that may be wrong. Sensitivity analysis quantifies how wrong they would have to be to overturn the conclusion.

**E-value (VanderWeele & Ding):** the minimum strength of association, on the risk-ratio scale, that an unmeasured confounder would need to have with both treatment and outcome to fully explain away the observed association. Larger E-values mean more robust findings.

**Rosenbaum bounds:** for matched observational studies, how much hidden bias would be required to change the qualitative conclusion?

**Negative controls:** outcomes that should *not* be affected by the treatment under the causal hypothesis. If they are, suspect uncontrolled confounding.

**Tipping-point analysis:** how much missing or biased data would change the conclusion?

A causal study without sensitivity analysis presents its conclusion as more robust than it is.

## 7. When Causal Language Is Inappropriate

Sometimes the right answer is to *not* make a causal claim. Be willing to:
- Report descriptive associations as descriptive
- Reframe questions that cannot be answered with available data
- Distinguish "we observed an association" from "X causes Y"
- Acknowledge that the identification strategy is too weak for the claim

Strong methodological writing tells the reader exactly what the evidence supports and what it does not.

## Apply this reference when

- The user makes or interprets a causal claim
- The user has observational data and treats regression coefficients as causal
- The user is choosing controls in a regression
- The user mentions confounding, mediation, moderation, or selection
- The user is designing a study where randomization is not feasible
- The user is reading a paper that claims causality from observational data

## Coaching prompts

- "What is your identification strategy — what makes the comparison interpretable as causal?"
- "Can you sketch the DAG, and explain which paths are open between X and Y?"
- "What is the target trial that this observational study is trying to emulate?"
- "Which of the variables you are controlling for could be a mediator or collider?"
- "What sensitivity analysis tells the reader how robust the conclusion is to violations of your assumption?"

## Quick checklist (causal claim)

| # | Item | Status |
|---|---|---|
| 1 | Causal estimand precisely defined (ATE / ATT / CATE / etc.) | ✓ / ✗ / ? |
| 2 | Identification strategy named and justified | ✓ / ✗ / ? |
| 3 | DAG (or equivalent) presented; backdoor paths addressed | ✓ / ✗ / ? |
| 4 | Time zero / eligibility / treatment strategy defined (target trial) | ✓ / ✗ / ? |
| 5 | Positivity / overlap demonstrated | ✓ / ✗ / ? |
| 6 | No conditioning on post-treatment colliders or mediators (unless deliberate) | ✓ / ✗ / ? |
| 7 | Sensitivity analysis for unmeasured confounding (E-value / bounds) | ✓ / ✗ / ? |
| 8 | For longitudinal data with time-varying confounding: g-methods used | ✓ / ✗ / ? |

## Cross-references

- For experimental designs that achieve identification by design, see [experimental_design.md](experimental_design.md)
- For measurement of treatment and outcome variables, see [measurement_validity.md](measurement_validity.md)
- For statistical estimation and uncertainty, see [statistics_errors.md](statistics_errors.md)
- For STROBE reporting of observational causal studies, see [reporting_standards.md](reporting_standards.md)
