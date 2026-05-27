# 03 — Reasoning: Abduction, Deduction, Induction

When the user is moving between data and theory — generating hypotheses from observations, deriving predictions from theories, or evaluating which of several explanations best fits the evidence.

## What this reference covers

The three modes of inference and how to use each in research practice. Most methodological errors come from confusing them.

Sources cited:
- Stanford Encyclopedia of Philosophy, *Abduction*
- Stanford Encyclopedia of Philosophy, *Charles Sanders Peirce*
- Lipton, *Inference to the Best Explanation*
- Hempel & Oppenheim, "Studies in the Logic of Explanation" (*Phil. Sci.*, 1948)
- Hanson, *Patterns of Discovery*

## 1. The three modes of inference (Peirce)

Charles Sanders Peirce distinguished three modes of inference. Each plays a different role in research.

**Deduction** — from general rule + specific case to specific result.
- Rule: All A are B. Case: x is A. Therefore: x is B.
- Truth-preserving: if premises are true, conclusion is necessarily true.
- Use: deriving testable predictions from a theory.

**Induction** — from observed cases to general rule.
- These instances of A are B. Therefore (probably): all A are B.
- Ampliative but uncertain: conclusion goes beyond evidence.
- Use: generalizing from samples; extracting patterns from data.

**Abduction** — from observation to best explanation.
- Surprising fact C is observed. If hypothesis H were true, C would follow as a matter of course. Therefore, there is reason to suspect H.
- Hypothesis-generating, not hypothesis-confirming.
- Use: producing candidate explanations for unexpected data.

**Why this matters in practice:**
A common error is to treat abduction as if it were deduction or induction. "I saw a pattern in the data, so the theory is true" conflates abduction (the data suggests this hypothesis is worth considering) with confirmation (the data establishes the hypothesis). Abduction generates *candidates*; deduction yields *predictions*; induction *generalizes from samples*. None of them, alone, confirms a theory.

## 2. Abduction in detail

The SEP entry on Abduction makes three points worth carrying into practice:

**(a) Abduction's logic is non-monotonic.** Adding new evidence can overturn the best explanation, even without contradicting any prior evidence. This is a feature: explanations are revisable.

**(b) "Best" requires a comparison set.** "Inference to the best explanation" only works when alternatives are explicitly enumerated. An explanation that is "best" out of one is meaningless. This connects directly to multiple working hypotheses (Chamberlin) and Strong Inference (Platt) — see [scientific_method.md](scientific_method.md).

**(c) Beware "inference to the only explanation I thought of."** This is the dominant failure mode. When a researcher proposes an explanation for an observation without enumerating alternatives, they have not done abductive work; they have done confirmation seeking.

**Coaching prompt:** "What are at least two other explanations consistent with this observation? For each, what additional evidence would distinguish it from your preferred explanation?"

## 3. Inference to the best explanation (Lipton)

Lipton's framework for choosing among competing explanations rests on several quality criteria. An explanation is *better* if it:

| Criterion | Question |
|---|---|
| Simplicity | Does it require fewer ad hoc auxiliary assumptions? |
| Scope | Does it explain a wider range of phenomena? |
| Precision | Does it make sharper predictions? |
| Mechanism | Does it specify how the cause produces the effect? |
| Coherence | Does it fit with what else we know? |
| Predictive success | Has it correctly predicted novel observations? |

These are not algorithmic — they trade off and require judgment. But naming them lets the reasoning be inspected.

**Use when:** the user has multiple candidate hypotheses for an observation. Rather than picking by intuition, score each against these criteria.

## 4. Description vs. prediction vs. explanation (Hempel & Oppenheim)

Hempel & Oppenheim's deductive-nomological model frames *explanation* as deductive derivation from laws plus initial conditions. While later work (Salmon, Woodward) refined this into mechanism-based and counterfactual accounts, the basic distinction holds:

- **Description** — what is the case (this distribution, this correlation)
- **Prediction** — what will be the case (under these conditions, given the model)
- **Explanation** — *why* it is the case (the mechanism that necessitates it)

A study can succeed at description and fail at explanation. A model can predict accurately without explaining (e.g., a black-box ML model). Conflating these is a common rhetorical move that hides weakness.

**Diagnostic:** when the user says they have "explained" something, ask: "Have you specified the mechanism, or have you only described/predicted?"

## 5. Theory-laden observation (Hanson)

Hanson argues that "raw observation" is a myth — observers see *as*, not just *see*. What counts as data, what counts as signal vs. noise, what is salient vs. ignored — all are shaped by the theoretical framework the observer brings. Two observers with different frameworks looking at the same instrument may report different observations.

**Implication for research practice:**
- Operational definitions are not neutral. The choice of what to measure encodes theory.
- "Just look at the data" is rarely innocent advice. Visualization, filtering, and aggregation choices have theoretical content.
- When evaluating a study, examine *what was measured and how*, not just *what was found*.

This connects directly to construct validity (see [measurement_validity.md](measurement_validity.md)).

## 6. Putting the modes together — the standard research arc

A well-formed study uses all three modes in sequence:

1. **Abduction** — an unexpected observation suggests a candidate explanation. Multiple candidates are entertained.
2. **Deduction** — from each candidate, derive a specific, testable prediction. Identify predictions where candidates *disagree*.
3. **Induction** — collect data on the discriminating predictions; generalize from sample to population; quantify uncertainty.
4. **Loop** — surviving candidates feed back into refined explanation; new anomalies seed new abductions.

This is the cycle Platt's "Strong Inference" formalizes. The three modes are not in competition — they are sequential roles in a single research process.

**Diagnostic on a research plan:**
- Where in the plan is abduction (where do hypotheses come from)?
- Where is deduction (what specific, falsifiable predictions are derived)?
- Where is induction (what data, how analyzed, with what generalization claim)?
- If any phase is missing, flag it.

## 7. Common reasoning errors

| Error | Description | Fix |
|---|---|---|
| Affirming the consequent | "If H, then P. P observed. Therefore H." (deductively invalid) | Treat as abductive support only; consider rivals |
| HARKing | Hypothesizing After Results are Known — presenting an abduction as a prediction | Distinguish exploratory from confirmatory; preregister |
| Inference to the only explanation | Treating one's preferred explanation as best when no alternatives were considered | Enumerate alternatives explicitly |
| Description as explanation | Reporting a correlation and claiming a mechanism | Specify and test the mechanism |
| Generalizing beyond sample | Inducing from a narrow sample to a broad claim | State scope conditions; sample for variation |
| Theory-blind data presentation | Treating choices in measurement / visualization as neutral | Make framework choices explicit |

## Apply this reference when

- The user has data and is generating candidate explanations
- The user has a theory and needs to derive testable predictions
- The user is choosing among competing explanations of the same phenomenon
- The user conflates "predicted" with "explained" or "described"
- The user presents an abductive hunch as a confirmed result

## Coaching prompts

- "Is your reasoning here moving from theory to prediction, from data to generalization, or from observation to candidate explanation? Each calls for different evidence."
- "If your hypothesis is one good explanation, what are two others, and what would distinguish them?"
- "Have you specified the mechanism, or only the correlation?"
- "Was this prediction made before you saw the data, or after?"

## Quick checklist (reasoning quality)

| # | Item | Status |
|---|---|---|
| 1 | Mode of inference (abductive/deductive/inductive) is named for each step | ✓ / ✗ / ? |
| 2 | Multiple candidate explanations enumerated before "best" is chosen | ✓ / ✗ / ? |
| 3 | Predictions derived deductively are precise enough to be falsified | ✓ / ✗ / ? |
| 4 | Inductive generalizations have stated scope conditions | ✓ / ✗ / ? |
| 5 | Mechanism specified, not just correlation reported | ✓ / ✗ / ? |
| 6 | Hypothesis status (a priori vs. post-hoc) is transparent | ✓ / ✗ / ? |

## Cross-references

- For falsifiability and Strong Inference, see [scientific_method.md](scientific_method.md)
- For how research questions invite abductive vs. deductive framings, see [research_question.md](research_question.md)
- For experimental designs that adjudicate between hypotheses, see [experimental_design.md](experimental_design.md)
- For pre-registration to lock in a priori predictions, see [reproducibility.md](reproducibility.md)
