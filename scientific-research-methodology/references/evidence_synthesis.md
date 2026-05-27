# 10 — Evidence Synthesis and Strength of Conclusions

When the user is integrating findings across studies, judging the strength of an evidence base, or asking how confident a recommendation should be.

## What this reference covers

How to assess the certainty of an evidence body (not just a single study), how to perform systematic synthesis, and how to translate that into appropriately calibrated conclusions.

Sources cited:
- Guyatt et al., "GRADE: An Emerging Consensus on Rating Quality of Evidence and Strength of Recommendations" (*BMJ*, 2008)
- Cochrane Handbook for Systematic Reviews of Interventions (current edition)
- Greenhalgh, *How to Read a Paper*

## 1. Single Studies vs. Evidence Bodies

A common error: citing a single positive study as if it established a fact. The unit of evidence in mature science is the *evidence body* — multiple studies, possibly of different designs, integrated.

**Three problems with single-study reasoning:**
- Single positive findings are often inflated and may not replicate (see [reproducibility.md](reproducibility.md)).
- Single studies cannot establish boundary conditions, mechanism, or dose-response.
- Single studies are vulnerable to context, sampling, and analytic flexibility.

**Three reasons to integrate:**
- Increase precision (smaller pooled CI than any single study).
- Reveal heterogeneity (effects vary by population, setting, intervention details).
- Distinguish robust effects from publication-bias artifacts.

**Practical move:** before citing a finding, ask: "How many independent studies show this, and how heterogeneous are the effects?"

## 2. GRADE Framework

GRADE (Grading of Recommendations Assessment, Development and Evaluation) is the dominant framework for rating evidence certainty in clinical/health research. It is adopted by Cochrane, WHO, NICE, and many guideline organizations.

**Two products:**
1. **Certainty of evidence** for each outcome, on four levels (high / moderate / low / very low).
2. **Strength of recommendation** (strong / weak), considering certainty plus values, preferences, costs, equity.

**How certainty is rated.** Start with a baseline:
- Randomized trials → high
- Observational studies → low

Then **downgrade** for:
1. **Risk of bias** in the included studies
2. **Inconsistency** across studies (heterogeneity not explained by subgroup analysis)
3. **Indirectness** (studies don't match the population / intervention / outcome of interest)
4. **Imprecision** (wide confidence intervals, small sample)
5. **Publication bias** (asymmetric funnel plots, missing studies)

And **upgrade** observational evidence for:
1. **Large effect** (RR > 2 or < 0.5)
2. **Dose-response gradient**
3. **All plausible confounders would bias against the observed effect**

The framework prevents both under- and over-rating: a tightly run RCT with imprecise results may end up moderate; well-designed observational evidence with a strong dose-response may rise above its baseline.

**Use GRADE-style reasoning even outside clinical fields.** The principle — start from design, adjust for risk of bias, inconsistency, indirectness, imprecision, publication bias — applies broadly.

## 3. From Certainty to Recommendation

Strong recommendations require high certainty *and* clear net benefit. Weak recommendations apply when certainty is lower or when values and preferences vary across users.

| Recommendation | Conditions |
|---|---|
| Strong | High certainty + benefits clearly outweigh harms / costs |
| Weak | Lower certainty, or close balance, or substantial variability in values/costs |
| No recommendation | Insufficient evidence for any directional advice |

**For research-methodology evaluation**, the parallel: do not write a directive "always do X" recommendation when the evidence base is moderate or below. Calibrate language ("there is moderate-certainty evidence that..." rather than "X works").

## 4. Cochrane Handbook Methodology

The Cochrane Handbook is the authoritative methodological reference for systematic reviews of interventions. Key elements:

**Pre-specified protocol.** Question (PICO: Population, Intervention, Comparator, Outcome), eligibility, search, extraction, synthesis, and bias-risk assessment plans declared before data extraction.

**Search.** Sensitive (high recall) search across multiple databases, registers, grey literature, with full reproducible search strings. Hand-search of key journals. Reference checking. Contact with authors for unpublished data.

**Selection.** At least two independent reviewers screen titles/abstracts and full texts. Disagreement resolved by discussion or third reviewer. Reasons for exclusion at full-text stage documented in PRISMA flow diagram.

**Risk of bias.** Per-study assessment using a structured tool:
- **RoB 2** for randomized trials, across five domains (randomization process, deviations from intended interventions, missing outcome data, measurement of outcome, selection of reported result).
- **ROBINS-I** for non-randomized studies of interventions, across seven domains.
- **QUADAS-2** for diagnostic accuracy studies.

Each domain is rated low / some concerns or moderate / high / no information; an overall judgment is derived per outcome.

**Synthesis.** Where studies are sufficiently similar, statistical meta-analysis. Otherwise, structured narrative synthesis. Heterogeneity assessed via I², τ², visual inspection. Subgroup and sensitivity analyses pre-specified.

**Reporting bias / publication bias.** Funnel plot, Egger's test, comparison of registered protocols with published results.

**Certainty.** GRADE applied to each main outcome.

## 5. Critical Appraisal of Individual Studies

Even outside formal systematic review, the user often needs to evaluate a paper. Greenhalgh's *How to Read a Paper* organizes appraisal by study type, with a few generalizable questions:

1. **Why was the study done? What was the research question?**
2. **What type of study was it?** (Match to reporting standard, see [reporting_standards.md](reporting_standards.md).)
3. **Was the design appropriate to the question?**
4. **Was the study set up to avoid systematic bias?** (Selection, performance, detection, attrition, reporting.)
5. **Was systematic error excluded as far as possible?** (Confounding, measurement error, miscategorization.)
6. **Was random error assessed?** (Power, CIs, statistical methods.)
7. **Were the analyses appropriate to the data?**
8. **Were the conclusions justified by the evidence?**
9. **Are the findings applicable to my situation / population?**

These questions complement the formal checklists. A paper can pass CONSORT/STROBE on item-level reporting and still fail at the level of "are the conclusions justified?"

## 6. Heterogeneity and Why It Matters

Different studies often produce different effect estimates. Two reasons:
- **Sampling variation** — studies are noisy estimates of a common true effect. Pool them.
- **True heterogeneity** — the true effect varies across populations, settings, interventions. The pooled estimate is a weighted average of different things; subgroup analysis is needed.

**Diagnostics:**
- I² > 50% suggests substantial heterogeneity.
- τ² estimates the variance of true effects across studies.
- Forest plot inspection often reveals patterns (one outlier, a bimodal distribution).

**When heterogeneity is large**, a single pooled estimate may be misleading. Investigate sources via subgroup or meta-regression. Pre-specify these analyses in the protocol.

## 7. Publication Bias and Reporting Bias

Studies with positive results are more likely to be published, published faster, and cited more. The literature systematically overestimates effects.

**Detection:**
- Funnel plot — asymmetric funnels suggest missing small / null studies.
- Egger's test — formal test of funnel asymmetry.
- Comparison of registered protocols with published reports — outcome switching.
- Trim-and-fill — adjusts the pooled estimate for plausible missing studies.

**Mitigation at the source:** registered reports, trial registration with results posting, preprint publication.

## 8. Translating Synthesis Into Conclusions

When writing up a synthesis, the conclusion language should track the evidence:

| Evidence level | Conclusion language |
|---|---|
| High certainty | "X reduces / increases Y" |
| Moderate certainty | "X probably reduces / increases Y" |
| Low certainty | "X may reduce / increase Y" |
| Very low certainty | "It is uncertain whether X affects Y" |

Avoid:
- Overstatement of single-study findings ("X works")
- Confusing absence of evidence with evidence of absence ("non-significant" → "no effect")
- Selective citation of supportive studies
- Citing one's own preferred study while ignoring meta-analyses

## 9. Common Synthesis Errors

| Error | Symptom | Fix |
|---|---|---|
| Cherry-picking | Cite supportive studies, ignore null/contradictory | Run a systematic search; report all qualifying studies |
| Vote counting | Number of "significant" studies / total | Use effect-size meta-analysis |
| Mixing apples and oranges | Pooling studies with very different populations / interventions | Pre-specify eligibility tightly; subgroup if needed |
| Ignoring heterogeneity | Reporting pooled estimate when I² is high | Investigate subgroups, do not rely on the pooled estimate alone |
| Skipping risk-of-bias | Just counting studies, not weighting by quality | RoB 2 / ROBINS-I; sensitivity analysis excluding high-risk studies |
| One review, one conclusion | Treating a single SR as definitive | Compare across reviews, watch for overlapping authors and outdated searches |

## Apply this reference when

- The user is doing a systematic review or meta-analysis
- The user is making a recommendation based on multiple studies
- The user cites a single study as if it were established fact
- The user encounters conflicting findings across studies
- The user needs to calibrate confidence language in writing

## Coaching prompts

- "How many independent studies show this effect, and how consistent are the magnitudes?"
- "What does the GRADE-style assessment give for certainty here?"
- "Have you tested for heterogeneity, and if so, what's driving it?"
- "Is your conclusion language calibrated to the certainty of the evidence?"
- "Does a registered systematic review exist on this question, and if so, what does it find?"

## Quick checklist (synthesis quality)

| # | Item | Status |
|---|---|---|
| 1 | Pre-specified protocol with PICO and eligibility | ✓ / ✗ / ? |
| 2 | Comprehensive, reproducible search across multiple sources | ✓ / ✗ / ? |
| 3 | Independent dual screening | ✓ / ✗ / ? |
| 4 | Risk of bias assessed per study with appropriate tool | ✓ / ✗ / ? |
| 5 | Heterogeneity quantified and investigated | ✓ / ✗ / ? |
| 6 | Publication / reporting bias addressed | ✓ / ✗ / ? |
| 7 | Certainty rated (GRADE or equivalent) per outcome | ✓ / ✗ / ? |
| 8 | Conclusion language calibrated to certainty | ✓ / ✗ / ? |
| 9 | Review prospectively registered (e.g., PROSPERO) | ✓ / ✗ / ? |

## Cross-references

- For PRISMA reporting of systematic reviews, see [reporting_standards.md](reporting_standards.md)
- For the statistical machinery of meta-analysis, see [statistics_errors.md](statistics_errors.md)
- For replication evidence as part of an evidence body, see [reproducibility.md](reproducibility.md)
- For risk-of-bias assessment grounded in design, see [experimental_design.md](experimental_design.md), [causal_inference.md](causal_inference.md)
