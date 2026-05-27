# 06 — Measurement, Validity, and Operationalization

When the user is choosing what to measure, defending a measure as valid, or evaluating whether a study's measures actually capture the constructs it claims to study.

## What this reference covers

The chain from theoretical construct to empirical indicator. The kinds of validity that have to be defended for measures to support inferences. Why "we used a published scale" is not by itself a validity argument.

Sources cited:
- Cronbach & Meehl, "Construct Validity in Psychological Tests" (*Psychological Bulletin*, 1955)
- Campbell & Fiske, "Convergent and Discriminant Validation by the Multitrait-Multimethod Matrix" (*Psychological Bulletin*, 1959)
- Messick, "Validity of Psychological Assessment" (*American Psychologist*, 1995)
- Borsboom, Mellenbergh & van Heerden, "The Concept of Validity" (*Psychological Review*, 2004)
- Kelley, "The Selection of Upper and Lower Groups" (1939)

## 1. Construct Validity (Cronbach & Meehl)

A *construct* is a theoretical concept (anxiety, organizational commitment, network density). A *measure* is the empirical indicator (a 7-item scale, a behavioral count, a network metric). Construct validity is the evidence that the measure captures the construct.

**Key insight from Cronbach & Meehl**: construct validity is established through a *nomological network* — the construct's theoretically expected relationships with other constructs. We validate a measure by showing it behaves as the theory of the construct says it should: correlating with what it should correlate with, varying across conditions where it should vary, and not correlating where it should not.

**Validation is not a one-shot event.** It is a continuing program. Each new study using the measure adds to (or undermines) the validity argument. Reporting "this scale was previously validated" is necessary but not sufficient.

**Diagnostic:** when a study uses a measure, ask:
- What is the theoretical construct?
- What is the operational definition of the measure?
- What evidence — theoretical and empirical — links the two?

## 2. Convergent and Discriminant Validity (Campbell & Fiske)

The Multitrait-Multimethod (MTMM) matrix tests whether a measure captures the right construct *and* is not confounded with method.

For each construct, use multiple methods (self-report, behavioral, peer-report, physiological). For each method, measure multiple constructs.

**Convergent validity**: same construct measured by different methods should correlate highly.
**Discriminant validity**: different constructs measured by the same method should correlate less than the convergent correlations.

**Method effects** are visible when same-method correlations exceed cross-method correlations even for different constructs. This is a major threat in self-report-heavy fields: respondents' tendencies (acquiescence, social desirability, common rater bias) inflate correlations among any constructs measured by the same method.

**Use this lens to:**
- Spot studies that establish only convergent and ignore discriminant validity
- Identify when a "structural model" of two correlated self-report measures is mostly capturing common method variance
- Push for multi-method designs when stakes are high

## 3. Modern Validity Theory (Messick)

Messick's framework integrates content, criterion, and construct validity into a unified concept. The crucial move: **validity is a property of the *interpretation and use* of test scores, not of the test itself**. The same instrument can be valid for one inference and invalid for another.

Six aspects of validity that all should be argued:

| Aspect | Question |
|---|---|
| Content | Does the measure cover the relevant content domain? |
| Substantive | Are the response processes consistent with the construct theory? |
| Structural | Does the internal structure of the measure match the construct's theoretical structure? |
| Generalizability | Does the score generalize across raters, occasions, contexts? |
| External | Does the score relate to external variables as theory predicts? |
| Consequential | What are the social consequences of using the measure for its intended purpose? |

**Practical implication:** validity arguments should explicitly state the *interpretive use* being validated and present evidence aligned to it. "This scale measures depression" is not a validity claim — "scores on this scale support inferences about clinical depression severity in adult outpatient samples" is.

## 4. The Concept of Validity Tightened (Borsboom et al.)

Borsboom et al. argue that the proliferation of validity types has obscured the core question. They reduce it to:

> A test is valid for measuring an attribute if and only if (a) the attribute exists, and (b) variations in the attribute causally produce variations in the measurement outcomes.

This frames validity as a *causal* claim about what the measure responds to. The correct way to validate a measure is to study the response process: when the construct varies, does the measure track the variation, and through what mechanism?

**Implications:**
- Validity is not just a matter of correlations among scores. It is a matter of the data-generating process.
- Cognitive interviewing, think-aloud protocols, and process-tracing are validity evidence — they probe whether the measure is actually responding to what we think it is.
- Reliability without validity is a real possibility: a measure can be highly reliable (consistent) while measuring the wrong thing.

## 5. Reliability vs. Validity

| Concept | Question | Indices |
|---|---|---|
| Reliability | Does the measure produce consistent scores across occasions, items, raters? | Test-retest r, Cronbach's α, ICC, inter-rater κ |
| Validity | Do the scores support the inferences we want to draw? | Construct validation, MTMM, response-process evidence |

Reliability is necessary but not sufficient for validity. A reliable thermometer that consistently reads 5° too high is reliable but invalid.

**Common misuses:**
- Reporting only Cronbach's α as "evidence for the scale." α only measures internal consistency, which depends on the number of items and inter-item correlation. High α can coexist with multidimensionality, narrow content, and construct invalidity.
- Treating reliability ceiling (~0.7) as adequate when high precision is needed (e.g., individual diagnostic decisions require higher reliability than group comparisons).

## 6. Operational Definitions and Item Construction (Kelley)

Kelley's classic work on item analysis introduced the practice of selecting items based on their ability to discriminate between high and low scorers on the underlying construct. The general principle: items should be informative — they should distinguish people who differ on the construct.

**Item analysis basics:**
- Item difficulty (proportion endorsed)
- Item discrimination (correlation with total score; or with external criterion)
- Item-level differential functioning (do items behave the same across groups?)
- Local independence (after conditioning on the construct, items should be independent)

For modern scale development, IRT (Item Response Theory) extends these into a probabilistic framework that estimates item and person parameters separately.

## 7. Common Measurement Errors

| Error | Symptom | Fix |
|---|---|---|
| Construct-measure conflation | "We measured X" stated as if measure ≡ construct | State the operational definition; defend the link to the construct |
| Single-method monoculture | All variables measured by self-report | Add behavioral, observational, or archival measures |
| α as the only validity evidence | High α reported; no other validation | Add convergent, discriminant, response-process evidence |
| Borrowing a scale without recontextualization | Scale validated in one population used in another without re-validation | Re-validate in the new population |
| Composite without justification | Items summed into a total score with no measurement model | IRT or factor analysis to defend dimensionality |
| Ignoring measurement invariance | Comparing groups without checking that the measure works the same way in both | Test for measurement invariance before comparing means |
| Treating administrative data as measurement-error-free | Diagnoses, billing codes, performance ratings used as if they directly reflect the construct | Account for measurement error in modeling |

## 8. Practical Sequence for Defending a Measure

1. **State the construct** and its theoretical structure (unidimensional, multidimensional, hierarchical).
2. **State the operational definition** — items, scoring, administration.
3. **Cite content-validity evidence** — expert review, content sampling.
4. **Report reliability** — internal consistency, test-retest, inter-rater as applicable.
5. **Report convergent and discriminant evidence** — correlations with related and distinct constructs.
6. **Report response-process evidence** — cognitive interviews, response-time analyses.
7. **Report measurement invariance** if comparing groups.
8. **State the population and use case** for which the measure is being validated.
9. **Acknowledge limits** — populations or uses for which the validity argument is not yet established.

## Apply this reference when

- The user is selecting or constructing a measure
- The user reports an effect on a construct, and the measure of that construct is questionable
- The user uses self-report for everything
- The user reports only Cronbach's α as validity evidence
- The user compares groups on a measure without checking invariance
- The user treats administrative or behavioral data as if it directly equaled the construct

## Coaching prompts

- "What is the construct, and what is the measure? Give me both definitions, separately."
- "What evidence — beyond Cronbach's α — links the measure to the construct?"
- "If you used a different method (behavioral, observational, peer report), would you expect the same pattern of results?"
- "Has the scale been validated in your specific population, or in one similar?"
- "What would the validity argument *not* support — what use cases are out of scope?"

## Quick checklist (measurement defense)

| # | Item | Status |
|---|---|---|
| 1 | Construct stated separately from operational definition | ✓ / ✗ / ? |
| 2 | Reliability reported (and appropriate for use) | ✓ / ✗ / ? |
| 3 | Convergent validity evidence presented | ✓ / ✗ / ? |
| 4 | Discriminant validity evidence presented | ✓ / ✗ / ? |
| 5 | Multi-method validation, not single-method only | ✓ / ✗ / ? |
| 6 | Response-process evidence (cognitive interviews / process data) | ✓ / ✗ / ? |
| 7 | Validity argument scoped to specific population and use | ✓ / ✗ / ? |
| 8 | Measurement invariance tested if groups are compared | ✓ / ✗ / ? |

## Cross-references

- For why measurement choices encode theory, see [reasoning.md](reasoning.md) (theory-laden observation)
- For statistical handling of measurement error in models, see [statistics_errors.md](statistics_errors.md)
- For reporting requirements, see [reporting_standards.md](reporting_standards.md) (JARS, COREQ for qualitative)
