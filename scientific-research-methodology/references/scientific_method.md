# 01 — Scientific Method, Logic, and Framing

When the user is asking whether their work counts as science, whether their hypothesis is testable, or how to frame a research program — start here.

## What this reference covers

The philosophical and logical bedrock of scientific inquiry: what makes a claim scientific, how theories relate to evidence, and how to judge whether a research program is making progress.

Sources cited in this file:
- Stanford Encyclopedia of Philosophy, *Scientific Method*
- Popper, *The Logic of Scientific Discovery*
- Kuhn, *The Structure of Scientific Revolutions*
- Lakatos, "Falsification and the Methodology of Scientific Research Programmes"
- Platt, "Strong Inference" (*Science*, 1964)
- Chamberlin, "The Method of Multiple Working Hypotheses" (*Science*, 1890)
- National Academies, *On Being a Scientist*

## 1. Falsifiability (Popper)

A scientific hypothesis is one that could, in principle, be shown false by an observation. The asymmetry between confirmation and refutation is the engine of science: no number of confirming instances proves a universal claim, but a single well-documented disconfirmation refutes it.

**Test to apply:**
- Can you state, in advance, an observation that would lead you to reject the hypothesis?
- If yes, the hypothesis is empirically risky and worth testing.
- If no — if every conceivable outcome is "consistent with" the theory — the hypothesis is unfalsifiable as stated. Reformulate.

**Common failures:**
- "Stress affects performance" — direction unspecified, magnitude unspecified, conditions unspecified. What outcome would refute it? None. Useless as a hypothesis.
- Post-hoc rescue: when data contradicts the prediction, adding a new auxiliary assumption ("the effect only holds for participants high in trait X") to preserve the theory. Lakatos called this a *degenerating* problem-shift.
- Vague qualitative claims that survive any data ("the mechanism is fundamentally about meaning-making").

**Tightening prompts:**
- "In what direction and by roughly how much do you predict the effect?"
- "What pattern in the data would you accept as disconfirmation?"
- "If your effect is null, will you report it the same way as a positive finding?"

## 2. Strong inference (Platt)

Platt's argument: fields advance fastest when researchers explicitly enumerate competing hypotheses and design experiments whose outcomes *exclude* alternatives, rather than running confirmation-seeking studies on a single preferred theory.

**The Platt cycle:**
1. Devise alternative hypotheses (at least two; ideally three or more).
2. Devise a crucial experiment whose possible outcomes will exclude one or more hypotheses.
3. Carry out the experiment cleanly to get a clean result.
4. Recycle, applying the same logic to the surviving hypotheses.

**When to use:**
- Anywhere a researcher has a "favorite theory" they are eager to confirm. The bias is universal; the discipline is the corrective.
- In observational and qualitative work just as much as in experiments — the alternatives are rival explanations, not just rival numerical predictions.

**Coaching question:** "If your data turns out exactly as you hope, what *other* mechanisms are also consistent with that data, and what would you do to rule them out?"

## 3. Multiple working hypotheses (Chamberlin)

Predates Platt by 70+ years and is broader in scope. Chamberlin argues that the human tendency to develop a "ruling theory" produces selective attention, biased data collection, and confirmation-driven interpretation. The remedy is to hold *several* hypotheses in mind simultaneously and let the data adjudicate.

**Difference from Strong Inference:** Chamberlin emphasizes the *cognitive habit* (parental love for one theory is the enemy); Platt emphasizes the *experimental design* (build studies that discriminate). Both are needed.

**Practical move at problem-formulation stage:** before committing to a study, write down at least three plausible explanations for the phenomenon. List, for each, the prediction that distinguishes it from the others. The study's value is proportional to how many it can rule out.

## 4. Paradigms and anomalies (Kuhn)

Research questions are not generated in a vacuum. They are generated against the background of a paradigm — a shared set of assumptions, exemplars, and methods within a community. Most "normal science" is puzzle-solving within the paradigm. The interesting research questions live in the anomalies the paradigm cannot accommodate.

**Use this lens to:**
- Interpret why a question feels "important" or "boring" in a field — usually a function of how it relates to current paradigm tensions.
- Spot when a researcher's question is paradigm-internal (incremental, low risk, low theoretical reward) vs. paradigm-stretching (higher risk, higher reward if successful).
- Recognize when persistent anomalies signal that the field's conceptual framework, not the methodology, is the bottleneck.

## 5. Research programmes (Lakatos)

Lakatos refines Popper. Rather than evaluating individual hypotheses, evaluate research *programmes* — clusters of theories sharing a "hard core" of assumptions, surrounded by a "protective belt" of auxiliary hypotheses.

A programme is **progressive** if its modifications predict novel facts that are subsequently confirmed. It is **degenerating** if modifications only accommodate facts after the fact, without yielding new predictions.

**Diagnostic for a research direction:**
- What novel predictions has this line of work made in the last 5–10 years?
- How many were confirmed?
- How often are findings adjusted post-hoc to preserve the framework?

A programme that only saves itself with epicycles is in trouble. A programme that keeps generating risky, confirmed predictions is healthy.

## 6. Stanford Encyclopedia framing

The SEP entry on *Scientific Method* emphasizes that there is no single algorithmic "scientific method"; rather, there is a family of practices unified by:
- Empirical engagement (observation, experiment, measurement)
- Inferential discipline (controlled reasoning from evidence to claim)
- Public criticism (peer review, replication, error-correction)
- Theoretical organization (models that unify and predict)

Use this to push back against checklist-fetishism. A study that ticks every methodological box but lacks a substantive theoretical structure is still weak.

## 7. Responsible conduct (National Academies)

*On Being a Scientist* establishes the normative dimension that the previous works leave implicit:
- Honesty in data, methods, and reporting
- Fairness in attribution and peer review
- Openness in sharing methods and materials
- Care in protecting research subjects (human and animal)

Methodological soundness without responsible conduct is corrupt; responsible conduct without methodology is naive. Both are required.

## Apply this reference when

- The user's hypothesis is vague, untestable, or post-hoc rescuable
- The user has only one hypothesis in mind and dismisses alternatives
- The user is unsure whether their question is "interesting" or "important"
- The user is evaluating a paper that survives all data through unprincipled adjustment
- The user asks "is this even science?"

## Cross-references

- For *how to formulate the question itself*, see [research_question.md](research_question.md)
- For *how alternative hypotheses are generated and compared*, see [reasoning.md](reasoning.md)
- For *how to design experiments that adjudicate hypotheses*, see [experimental_design.md](experimental_design.md)

## Quick checklist (run this on any hypothesis)

| # | Item | Status |
|---|---|---|
| 1 | The hypothesis specifies a direction, magnitude, and population | ✓ / ✗ / ? |
| 2 | At least one observable outcome would falsify it | ✓ / ✗ / ? |
| 3 | At least two alternative hypotheses are written down | ✓ / ✗ / ? |
| 4 | The planned design can discriminate among them | ✓ / ✗ / ? |
| 5 | Post-hoc auxiliary assumptions are flagged as such | ✓ / ✗ / ? |
| 6 | Novel-prediction track record (for the broader programme) is positive | ✓ / ✗ / ? |
