# 04 — Experimental and Quasi-Experimental Design

When the user is designing a study to test a hypothesis, comparing groups, or evaluating an intervention. Covers true experiments, quasi-experiments, and the threats to validity each is exposed to.

## What this reference covers

How to translate a hypothesis into a defensible study design. Covers the three Fisher principles, internal/external validity, design threats, and iterative experimentation.

Sources cited:
- Fisher, *The Design of Experiments* (1935)
- Campbell & Stanley, *Experimental and Quasi-Experimental Designs for Research* (1963)
- Shadish, Cook & Campbell, *Experimental and Quasi-Experimental Designs for Generalized Causal Inference* (2002)
- Montgomery, *Design and Analysis of Experiments*
- Box, Hunter & Hunter, *Statistics for Experimenters*

## 1. Fisher's three principles

Every defensible experimental design rests on three principles articulated by Fisher:

**Randomization** — random assignment of treatment ensures that, in expectation, treatment groups are equivalent on all variables (measured and unmeasured) prior to intervention. Randomization is what makes the comparison interpretable as causal.

**Replication** — repeating the experiment (or running multiple units per condition) provides the variation needed to estimate uncertainty and to distinguish signal from noise.

**Blocking (local control)** — group similar units together and randomize within blocks, so that variation due to known sources (sex, site, time, batch) is absorbed rather than confounded with treatment.

**A design that violates any of these is not a true experiment.** It may still be valuable, but the inferential strength is lower and must be argued for, not assumed.

**Diagnostic:**
- Is treatment assigned by a random mechanism the researcher controls? If no, this is observational or quasi-experimental.
- Are there enough replications per condition to estimate the relevant variance? See [statistics_errors.md](statistics_errors.md) for power.
- Are known sources of variability blocked or controlled?

## 2. Internal vs. external validity (Campbell & Stanley)

**Internal validity** — does the design support the inference that the intervention caused the observed change in the outcome, in this study?

**External validity** — does the inference generalize to other populations, settings, times, and operationalizations?

The two often trade off. Tightly controlled lab experiments score high on internal but may score low on external. Field studies score higher on external but introduce internal threats. Neither is universally preferable; the appropriate trade-off depends on the research question.

## 3. Threats to internal validity (Campbell & Stanley; Shadish et al.)

These are the canonical threats. Run through them on any design. For each, ask whether the design rules it out.

| Threat | What it is | Common antidote |
|---|---|---|
| History | Events between pretest and posttest other than the intervention | Control group exposed to same period |
| Maturation | Subjects change over time independent of intervention | Control group |
| Testing | The pretest itself changes the posttest | Solomon four-group design; no-pretest control |
| Instrumentation | Measurement procedure changes between pre and post | Same instruments, calibration |
| Statistical regression | Subjects selected on extreme scores regress to the mean | Avoid selection on extreme; use control group |
| Selection | Treatment and control groups differ at baseline | Random assignment; matching; covariate adjustment |
| Mortality (attrition) | Differential dropout across conditions | Track attrition; intent-to-treat analysis; sensitivity analysis |
| Selection × maturation | Groups grow at different rates | Random assignment |
| Diffusion of treatment | Control group receives the treatment informally | Physical/temporal separation; placebo |
| Compensatory equalization | Administrators add resources to control group | Blinding of administrators |
| Compensatory rivalry / resentful demoralization | Control subjects react to their assignment | Blinding; minimize awareness of conditions |

When evaluating someone else's study, walk this list and mark each threat as ruled out, partially addressed, or open.

## 4. Threats to external validity

| Threat | What it is | Mitigation |
|---|---|---|
| Selection × treatment | Effect holds only in this population | Sample for variation; replicate across populations |
| Setting × treatment | Effect holds only in this context | Multi-site designs |
| History × treatment | Effect holds only in this historical moment | Replicate over time |
| Operationalization × treatment | Effect holds only with this version of the intervention | Vary operationalizations |

External-validity claims should be argued, not assumed. A study on undergraduates does not, by itself, license claims about working adults.

## 5. Design typology

**True experiments** (random assignment to conditions):
- Posttest-only control group
- Pretest-posttest control group
- Solomon four-group (controls for testing effect)
- Factorial designs (cross multiple factors; estimate main effects and interactions)
- Crossover / within-subject (each unit serves as own control; controls for individual differences but introduces order effects)

**Crossover designs are not free.** They assume the treatment can be "washed out" between periods. They are appropriate for chronic, stable conditions with short-acting treatments (a single dose of a drug with a known half-life on stable hypertension). They are usually **inappropriate** for:

- Mindfulness, psychotherapy, skills training, education, and similar **learning-based interventions** — once a participant has learned a skill, the skill does not unlearn during a washout period. Carryover into the "control" arm contaminates the comparison.
- Behavioral, attitudinal, or identity-level interventions where exposure changes the participant durably.
- Interventions with plausible spillover via memory, habit, or expectation.
- Conditions that themselves change over the period (acute illness, developmental processes).

Before recommending a crossover, ask whether a credible washout exists and whether the treatment effect can plausibly disappear when exposure stops. If not, recommend a parallel-group design instead and accept the larger sample size that requires.

**Quasi-experiments** (no random assignment, but structured comparison):
- Nonequivalent control group (matched groups; group differences are an open threat)
- Interrupted time series (multiple pre and post measurements; controls for some history threats)
- Regression discontinuity (assignment based on cutoff on a continuous variable; strong inferential properties when assumptions hold)
- Difference-in-differences (treatment and control both observed before and after; identifies effect under parallel-trends assumption)

**Pre-experiments** (weakest):
- One-shot case study (single group, single posttest)
- One-group pretest-posttest (single group, no control)
- Static-group comparison (treatment vs. control, no random assignment, no pretest)

These pre-experimental designs cannot support causal inference and should usually be reframed as descriptive or exploratory.

### Choosing the control condition

The control arm defines what the treatment is being compared *to*, and that choice changes the meaning of the effect estimate.

**Waitlist / no-treatment controls** measure the treatment effect against *no contact at all*. In psychotherapy, behavioral, and digital-intervention trials, this comparison **often appears to inflate effects** relative to active comparisons — meta-analyses in those fields (Furukawa et al. 2014; Cuijpers et al. on psychotherapy controls) tend to find larger between-group effects vs. waitlist than vs. an active alternative, plausibly because expectancy, demand characteristics, and resentful demoralization in the waitlist arm pull the contrast wider. Treat this as a tendency in many psychotherapy and digital-health trials, not a universal law: hedge the claim ("waitlist comparisons often inflate effects in this literature") rather than asserting it categorically.

**Active controls** (sham app, psychoeducation, attention-matched activity) hold expectancy roughly constant and yield a more conservative, more interpretable estimate of *specific* treatment effect. They are usually preferable when the research question is "does this intervention work *better than a credible alternative*" rather than "does anything happen at all."

**Placebo / sham controls** are the analog in drug and device trials and serve the same function: separate specific from non-specific effects.

When critiquing a design that uses a waitlist control, recommend an active alternative *as an option* and acknowledge the practical trade-off (active controls cost more, are harder to design, and can shrink detectable effect sizes — which then feeds back into power).

## 6. Factorial designs (Montgomery)

When studying multiple factors, a full factorial design varies all combinations. Advantages:
- Estimates main effects of each factor and their interactions
- More efficient than testing factors one at a time
- Reveals when one factor's effect depends on the level of another

For k factors at 2 levels, a full factorial requires 2^k runs. When this is too many, fractional factorial designs trade resolution (which interactions can be estimated) for fewer runs.

**Use when:** the user is doing engineering/physical-science experimentation with multiple manipulable factors.

**Sequential design:** Box, Hunter & Hunter argue strongly that experimentation is iterative — early experiments screen for important factors with low resolution, later experiments characterize the response surface for the remaining factors. A single big experiment is rarely the right approach.

## 7. Iterative experimentation (Box)

Box's framing: experimentation is *learning under uncertainty*. The full design space is not known in advance. Experiments come in phases:

1. **Screening** — many factors, few runs each, low resolution. Identify which factors matter.
2. **Characterization** — fewer factors, more runs, estimate effects and interactions.
3. **Optimization** — response surface methods, find optimal levels.
4. **Confirmation** — independent runs at the optimum to verify.

Each phase informs the next. Treat any single experiment as a step in this loop, not a final answer.

## 8. Common design errors

| Error | Symptom | Fix |
|---|---|---|
| One-shot case study | "We did X and observed Y; X works" | Add comparison group (concurrent or counterfactual) |
| Underpowered design | Small n, "marginal" results | Pre-experiment power analysis (see ref 07) |
| Confounded factors | Time, site, or batch perfectly aligned with treatment | Randomize over confounders or block |
| Pseudo-replication | Multiple measurements on same unit treated as independent | Use the unit of randomization as the unit of analysis |
| No baseline | Posttest only with no pre-treatment measure | Add pretest or strong control |
| Selection on outcome | Including only "successful" cases | Define inclusion criteria a priori |
| Missing intent-to-treat | Excluding subjects who didn't comply | ITT analysis preserves randomization |

## Apply this reference when

- The user is choosing or evaluating a study design
- The user proposes a comparison without random assignment and assumes causal interpretation
- The user has results from a one-group, one-shot study
- The user is unsure whether their design supports the causal claim they want to make
- The user is doing factorial / engineering experimentation

## Coaching prompts

- "What is the unit of randomization, and is it the same as the unit of analysis?"
- "What threats to internal validity does your design rule out, and which are still open?"
- "If you observe the predicted effect, what alternative explanations remain, and what would distinguish them?"
- "Is this the final experiment, or one phase of a sequence?"
- "What is your expected effect size, and is your sample large enough to detect it?" (then route to ref 07)

## Quick checklist (study design)

| # | Item | Status |
|---|---|---|
| 1 | Treatment assignment mechanism is specified (random / quasi / observational) | ✓ / ✗ / ? |
| 2 | All Campbell-Stanley internal validity threats considered | ✓ / ✗ / ? |
| 3 | External validity / generalization claims have stated scope | ✓ / ✗ / ? |
| 4 | Sample size justified by a priori power analysis | ✓ / ✗ / ? |
| 5 | Unit of analysis matches unit of randomization | ✓ / ✗ / ? |
| 6 | Pre-registered design / analysis plan exists for confirmatory work | ✓ / ✗ / ? |
| 7 | For factorial: factor structure and resolution stated | ✓ / ✗ / ? |
| 8 | Attrition handling pre-specified (ITT) | ✓ / ✗ / ? |

## Cross-references

- For causal inference when randomization is impossible, see [causal_inference.md](causal_inference.md)
- For measurement decisions inside a design, see [measurement_validity.md](measurement_validity.md)
- For sample size and power, see [statistics_errors.md](statistics_errors.md)
- For pre-registration, see [reproducibility.md](reproducibility.md)
- For RCT reporting, see [reporting_standards.md](reporting_standards.md) (CONSORT)
- For observational reporting, see [reporting_standards.md](reporting_standards.md) (STROBE)
