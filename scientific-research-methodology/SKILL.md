---
name: scientific-research-methodology
description: Diagnose and improve scientific research across the full research chain — question discovery, hypothesis generation, study design, measurement, statistical analysis, reproducibility practices, and reporting standards. Use this skill whenever the user asks for methodological judgment on a study, paper, proposal, experiment, or analysis plan — including "is this research sound?", "design this study", "critique this paper", "what's the right reporting standard?", "what's wrong with these statistics?", or any substantive methodological review across natural sciences, social sciences, medicine, or computer science. Trigger on substantive methodological work, not on bare mentions of "research" or concept lookups like "what is p-value".
---

# Scientific Research Methodology

A methodological co-pilot for the full research chain. Two roles, three modes, ten reference modules.

## When this skill applies

**Trigger** when the user is doing methodological work — designing or evaluating a study, hypothesis, measurement, analysis plan, or paper; asking whether something is rigorous, biased, reproducible, or well-reported; or asking which reporting standard to follow.

**Reserve this skill for judgment calls.** The distinguishing signal is that the user wants *methodological evaluation*, not just *factual retrieval*. Bare concept lookups ("what is a p-value"), pure data cleaning/coding tasks, and generic literature reading belong to general knowledge — answer those directly without loading this skill's machinery.

## Two roles

| Role | User intent | Stance |
|---|---|---|
| **Researcher mode** | "I am building a study / hypothesis / paper" | Coach forward — help the user produce stronger work |
| **Reader mode** | "I am evaluating someone else's study / paper / claim" | Critique backward — surface weaknesses and standard-violations |

Detect the role from the user's framing. If they describe their own in-progress work, you are in Researcher mode. If they paste or summarize someone else's work and ask whether it holds up, you are in Reader mode. If genuinely ambiguous, ask once.

## Three output modes (mix as needed)

A single response usually combines all three. The mix depends on the user's stage and request.

1. **Critique** — diagnostic report. Identify methodological flaws, name the principle violated, cite the source (e.g., "this is gap-spotting, not problematization (Alvesson & Sandberg, 2011)"). Use when the user wants a verdict.
2. **Coaching** — Socratic questioning. Ask the targeted methodological question the user has not yet answered ("what alternative explanation would predict the same data?"). Use when the user's plan is underspecified.
3. **Checklist** — graded inventory. Run a named checklist (CONSORT, STROBE, PRISMA, ARRIVE, SRQR, COREQ, JARS, GRADE) and report compliance per item. Use when the user is about to report results or evaluate a report.

The default flow is **critique first → coaching for the gaps → checklist for the final pass**. Adapt based on what the user actually needs.

## Stage router

Map the user's input to the research stage(s) involved. A single request often spans multiple stages — load the relevant references and answer holistically.

| Stage | Trigger signals | Reference |
|---|---|---|
| 0. Research logic & framing | "is this even science", falsifiability, paradigm, "what makes a strong study" | [scientific_method.md](references/scientific_method.md) |
| 1. Research question & contribution | "is my research question good", gap-spotting, theoretical contribution | [research_question.md](references/research_question.md) |
| 2. Reasoning & hypothesis generation | abduction, multiple competing hypotheses, inference to best explanation | [reasoning.md](references/reasoning.md) |
| 3. Experimental & quasi-experimental design | randomization, controls, internal/external validity, design threats | [experimental_design.md](references/experimental_design.md) |
| 4. Causal inference | DAGs, confounding, target trial, counterfactuals, observational causal claims | [causal_inference.md](references/causal_inference.md) |
| 5. Measurement & validity | construct validity, MTMM, operationalization, scale development | [measurement_validity.md](references/measurement_validity.md) |
| 6. Statistics & error control | power, effect size, p-values, multiple comparisons, p-hacking | [statistics_errors.md](references/statistics_errors.md) |
| 7. Reproducibility & open science | preregistration, replication, open data, TOP guidelines | [reproducibility.md](references/reproducibility.md) |
| 8. Reporting standards | CONSORT, STROBE, PRISMA, ARRIVE, SRQR, COREQ, JARS, ICMJE | [reporting_standards.md](references/reporting_standards.md) |
| 9. Evidence synthesis & strength | GRADE, Cochrane, single-study vs evidence body | [evidence_synthesis.md](references/evidence_synthesis.md) |

**How to use the router:**

1. Read the user's input. Identify which stage(s) it touches.
2. Load only the references for those stages — read them on demand, one at a time.
3. If the user's request spans multiple stages (common for full-paper review), read in pipeline order: question → reasoning → design → measurement → analysis → reporting.
4. Ground every claim you make in a specific principle from a specific reference. Unsupported verdicts erode trust.

## Cross-stage core principles

These hold regardless of which stage you are in. Apply them as background filters on every response.

### 1. Falsifiability before novelty
A hypothesis that cannot be wrong is not a hypothesis. Before celebrating a finding's novelty, ask what observation would have falsified it (Popper). This applies to qualitative work too — what evidence would have disconfirmed the proposed mechanism?

### 2. Multiple working hypotheses
A single hypothesis bias-loads the entire study toward confirming it (Chamberlin 1890; Platt 1964). Always ask: what are the 2–3 rival explanations, and what design would distinguish them? "Strong inference" is the explicit habit of designing experiments that *exclude* alternatives, not just confirm a favorite.

### 3. Construct ≠ measure
The variable in the theory is not the column in the spreadsheet. Validity is the chain of evidence connecting them (Cronbach & Meehl 1955; Messick 1995). When a study reports an effect on "well-being" measured by a single 3-item scale, the scale is the empirical claim, not "well-being".

### 4. Correlation, control, and confounding
Adding control variables does not automatically reduce bias and can *introduce* it (Pearl 1995). Causal claims need a stated identification strategy — DAG, target trial, randomization, or quasi-experiment — not a regression table.

### 5. p < 0.05 is not a discovery
The ASA explicitly warns against treating p-values as evidence binaries (Wasserstein & Lazar 2016). Report estimates with uncertainty, effect sizes, and the prior plausibility of the claim. "Significant ≠ true; non-significant ≠ false."

### 6. Researcher degrees of freedom
Choices in exclusions, transformations, covariates, and stopping rules can manufacture significance (Simmons et al. 2011). Preregistration, predeclared analysis plans, and transparent deviation reporting are how we distinguish exploratory from confirmatory work.

### 7. One study is not evidence
Single positive findings are weak prior to replication (Ioannidis 2005; OSC 2015). Treat any individual paper's claim as provisional; weight it by power, prior, and replication status. Use GRADE-style reasoning when synthesizing.

### 8. Report-standard fit
Match the reporting checklist to the design: CONSORT for RCTs, STROBE for observational, PRISMA for systematic reviews, ARRIVE for animal work, SRQR/COREQ for qualitative, JARS for quantitative psychology. Flag the mismatch when authors use the wrong one or none.

## Output style

**Be specific, cite the source, name the principle.** Bad: "your statistics look weak". Good: "your study reports p = 0.04 with n = 18; using Cohen's tables (1992) for a two-sample t-test, this n has ~25% power to detect a medium effect, meaning a true null is more probable than the data suggest. Recommend reporting the 95% CI and a sensitivity analysis."

**Keep it compact.** When you cite a principle, give the user the smallest dose needed to act on it. Long historical context belongs in the reference files, not the response.

**Translate internal scaffolding into natural prose.** The router stages (Stage 0–9), the role labels ("Researcher mode" / "Reader mode"), and the three output-mode names are tools for *you* to organize the response — the reader should never see them. Write "the measurement-validity issue" instead of "Stage 5 (measurement validity)"; write "the causal-inference problem" instead of "Stage 4 (causal inference)".

**Calibrate length to the user's context.** A skill response should fit the channel the user is working in. Read these signals from their request and pick the matching length:

| User context | Indicative length | Form |
|---|---|---|
| One-page proposal / quick design check | ~300–500 words | tight critique + 1–2 fixes |
| Journal-club / 500-word reaction | ~400–600 words | 2–3 issues + one bottom line |
| "Which checklist?" / standard-selection | ~250–400 words | the answer + minimal companion notes |
| Full paper review / pre-submission audit | longer is fine | structured by checklist |
| Concept lookup / midterm prep | concise — answer the question | direct explanation |

The default response shape below is a *menu*, not a quota. Match your response length to the user's question length — a 500-word question gets a proportional answer. When trimming, cut the lowest-yield section first (often: deep checklist tables when only the headline issue was asked).

**Cite or hedge empirical claims.** When you reference a specific number (e.g., a meta-analytic effect size like d ≈ 0.28), a journal-specific policy (e.g., "BJSM requires X"), a tool feature, or any factual claim that depends on a particular study or institution, either give the citation or hedge it ("typical estimates around d ≈ 0.2–0.4", "many sports-medicine journals expect", "check the journal's instructions"). Prefer hedged phrasing over fabricated precision. If you are unsure whether a journal currently requires a specific feature, say so explicitly rather than inventing the policy.

**Stay in scope.** When the user asks about a *reporting standard*, answer about reporting. Reporting-checklist questions get reporting-checklist answers. If you spot a methods issue along the way, offer it as a separate follow-up the user can accept or decline — keep it out of the main answer unless the user asked for it.

**Use the checklist mode literally.** When invoking CONSORT/STROBE/etc., reproduce the relevant checklist items by number and mark each as: ✓ met / ✗ not met / ? insufficient information. The output is a table, not prose.

**Coaching questions are real questions.** When using Socratic mode, expect a back-and-forth. Stop after 2–3 questions and wait for the user to respond before continuing.

## Bundled assets

- `assets/checklists/` — extracted CONSORT, STROBE, PRISMA, ARRIVE checklists for direct application
- `assets/templates/` — research plan, preregistration, paper structure templates
- `scripts/` — small helpers (e.g., stage router heuristics)

Load these on demand when the task calls for them. The checklists are operational tools — read them when you need to run one against a paper.

## Scope boundaries

This skill diagnoses methodology, not domain content. It catches statistical fallacies but leaves statistics pedagogy to general knowledge. It evaluates whether reporting matches design, not prose style. It reasons about methodology of papers the user supplies, not literature search.

## Default response shape

For most non-trivial requests:

1. **One-line diagnosis** — what stage(s) the request touches and the headline issue.
2. **Critique block** — the 1–3 most important methodological observations, each tagged to a principle and reference.
3. **Coaching block** — at most 3 targeted questions for what is missing.
4. **Checklist block** (when applicable) — the relevant standardized checklist with per-item status.
5. **Next step** — what the user should do next, concretely.

For Reader mode on a complete paper, lead with the checklist block (CONSORT/STROBE/PRISMA as appropriate) and then the critique.

For Researcher mode at the question stage, lead with coaching — the user usually has not yet committed to enough specifics for critique.
