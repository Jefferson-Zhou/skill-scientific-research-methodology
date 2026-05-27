Your instinct is well-founded. Let me unpack what's going on, because there are actually several layered problems here, and the construct-measure issue is the deepest one.

## The core issue: "organizational trust" is doing too much work

In the trust literature (Mayer, Davis & Schoorman; McAllister; Dirks & Ferrin's meta-analyses), researchers carefully distinguish trust by its **referent** — *who* you trust:

1. **Trust in immediate supervisor** (interpersonal, dyadic)
2. **Trust in senior leadership** (more distal, often charisma/competence-based)
3. **Trust in the organization as an institution** (procedural, systemic)

These are correlated but empirically and theoretically distinct. They have different antecedents (your manager's day-to-day behavior vs. corporate communications vs. HR policies), different consequences, and different remedies. Decades of work treats them as separate constructs.

This study has one item per referent, then collapses them into a single score labeled "organizational trust." That label is a misnomer — only the third item is actually about organizational trust in the technical sense. The composite is a hybrid of three things, dominated by whichever has most variance in the sample.

So when they conclude "organizational trust drives retention," the data can't actually tell you whether it's:
- Bad managers driving people out (a manager-quality problem),
- Disillusionment with executives (a leadership/strategy problem), or
- Distrust of HR/policies/fairness (an institutional problem).

These imply completely different interventions. The construct label hides that ambiguity.

## Why Cronbach's α = 0.81 doesn't rescue it

This is a common misunderstanding worth flagging. Alpha measures **internal consistency** — how correlated the items are. It does **not** establish:

- **Unidimensionality** — three items tapping related-but-distinct constructs can easily correlate at α = 0.81. Alpha rises with the number of items and with inter-item correlation, neither of which proves they measure one thing.
- **Construct validity** — that the items measure what the label claims.

To support a single-factor interpretation, you'd want a confirmatory factor analysis showing the items load cleanly on one factor and that a one-factor model fits better than a three-factor (or correlated-factors) model. With only 3 items, you can't even do a meaningful CFA — the model is just-identified or under-identified. So construct validity here is essentially asserted, not demonstrated.

Also, three items per construct is the bare minimum, and one item per *referent* is far below standard practice. Single-item measures of complex constructs have known reliability and validity problems.

## Other things worth being suspicious of

**Causal language from a cross-sectional predictor.** Trust is measured at one time point. Even though turnover happens later (so it's predictive, not purely cross-sectional), people who are already disengaged or planning to leave often report lower trust as a *symptom* rather than a cause. Without measuring trust changes, or having an exogenous shock to trust, "key driver" overstates what an observational logistic regression can support.

**Confounders the controls don't catch.** Age, tenure, salary are demographic/structural. Missing: job satisfaction, engagement, perceived alternatives, labor market conditions, role/level, recent reorgs, manager changes, and especially **intent to leave** — which is the single strongest known predictor of turnover in this literature. Trust may largely be a proxy for these.

**Effect size interpretation.** OR = 0.78 — per what unit? Per scale point? Per SD? A meaningful interpretation requires knowing this. If it's per SD of a 1–5 scale, the practical effect on turnover probability may be modest.

**Sample and setting.** n = 412 "in tech companies" — one company or many? If one, generalization is weak; if many, were company effects modeled? Selection into the sample matters too.

**Voluntary turnover coding.** How was "voluntary" classified? HR records? Self-report? The voluntary/involuntary line is fuzzier than it sounds (managed-out resignations, layoffs reframed as departures).

## How to phrase your suspicion

You don't need field jargon. The cleanest way to put it:

> The scale is labeled "organizational trust" but the three items measure trust in three different targets — your manager, executives, and the company. These are treated as one construct, but they're conceptually different and have different practical implications. A high alpha shows the items correlate, not that they measure the same thing. So the conclusion that "organizational trust drives retention" is one possible reading, but the data are equally consistent with "bad managers drive turnover" or "distrust of executives drives turnover" — and those would call for very different fixes.

Layered on top: it's a single-time-point observational design with limited controls, so "key driver" is stronger causal language than the design supports regardless of how the construct is defined.

Short answer: yes, you're right to be suspicious, and the suspicion is more substantive than just a measurement nitpick — it goes to whether the paper's headline conclusion is even answerable from these data.
