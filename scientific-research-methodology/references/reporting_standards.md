# 09 — Reporting Standards

When the user is writing up a study, evaluating whether a paper meets reporting standards, or unsure which checklist applies. Covers the major reporting guidelines maintained by EQUATOR Network plus discipline-specific equivalents.

## What this reference covers

Which checklist applies to which study type, what each major checklist requires, and how to use them in critique and authoring.

Sources cited:
- EQUATOR Network — directory of reporting guidelines
- Schulz, Altman & Moher, "CONSORT 2010 Statement" (*BMJ*, 2010)
- von Elm et al., "STROBE Statement" (*PLOS Medicine*, 2007)
- Page et al., "PRISMA 2020 Statement" (*BMJ*, 2021)
- Percie du Sert et al., "ARRIVE Guidelines 2.0" (*PLOS Biology*, 2020)
- O'Brien et al., "SRQR" (*Academic Medicine*, 2014)
- Tong, Sainsbury & Craig, "COREQ" (*Int J Qual Health Care*, 2007)
- Appelbaum et al., "APA JARS Quantitative" (*American Psychologist*, 2018)
- ICMJE Recommendations

## 0. Scope of this reference (read first)

This reference is about **reporting** — what items a manuscript must contain so a reader can evaluate the work. It is *not* a methods-improvement guide.

When a user asks "which checklist applies?" or "am I reporting this correctly?", answer with the checklist and its items. Do **not** silently expand into recommendations to redo the methods (e.g., "and you should also re-run the meta-analysis with HKSJ adjustment"). Methodological upgrades belong in the design / analysis references (04, 05, 07, 10) and should only be raised when the user has asked, or when a reporting-checklist item is failing *because* the underlying method is missing (in which case, name the failing checklist item and offer the method fix as a separate, optional step).

A useful self-check before answering a reporting question: would my answer change if the user said "the methods are fixed and final, I just want to know what to write up"? If yes, you have drifted out of scope — strip the methods-upgrade content.

**Hedge journal-specific claims.** Reporting requirements vary by journal and change over time. When you say "Journal X requires Y", either give the source (e.g., the journal's instructions-to-authors URL) or hedge ("many sports-medicine journals expect", "check the journal's current author guidelines"). Do not invent specific policies. The EQUATOR-endorsed checklists in this reference are stable; the journal-by-journal expectations on top of them are not.

## 1. Standard-to-Design Decision Tree

Pick the standard from the design, not from the field. This decision tree covers the dominant cases.

```
What kind of study?
├── Randomized controlled trial → CONSORT
│   └── Animal experiment? → ARRIVE (use alongside or instead, depending on subject)
├── Non-randomized intervention → TREND (not detailed here; see EQUATOR)
├── Observational (cohort / case-control / cross-sectional) → STROBE
├── Diagnostic accuracy → STARD
├── Systematic review / meta-analysis → PRISMA
├── Qualitative study
│   ├── Interview / focus group → COREQ
│   └── Broader qualitative → SRQR
├── Animal experiment → ARRIVE
├── Case report → CARE
├── Quality improvement → SQUIRE
└── Quantitative psychology / behavioral → APA JARS-Quant
```

**For all empirical studies**, ICMJE recommendations apply to authorship, conflicts of interest, and publication ethics.

**For health/medical research broadly**, EQUATOR Network's site (https://www.equator-network.org/) is the directory; consult it for niche designs.

## 2. CONSORT (RCTs)

CONSORT 2010 is a 25-item checklist for randomized controlled trials. The flow diagram showing participant flow at each stage is a hallmark element.

**Major sections and items:**

| Section | Key items |
|---|---|
| Title and abstract | 1a, 1b — identify as RCT; structured summary |
| Introduction | 2a (background), 2b (objectives) |
| Methods – Trial design | 3a (description, inc. allocation ratio), 3b (changes after start) |
| Methods – Participants | 4a (eligibility), 4b (settings) |
| Methods – Interventions | 5 (sufficient detail to replicate) |
| Methods – Outcomes | 6a (pre-specified primary/secondary), 6b (any changes after start) |
| Methods – Sample size | 7a (how determined), 7b (interim analyses, stopping) |
| Methods – Randomization | 8a (sequence generation), 8b (type, blocking, restriction) |
| Methods – Allocation | 9 (concealment mechanism), 10 (who generated, enrolled, assigned) |
| Methods – Blinding | 11a (who was blinded), 11b (similarity of interventions) |
| Methods – Statistical methods | 12a (primary/secondary outcomes), 12b (subgroup, adjusted) |
| Results – Participant flow | 13a–13b (flow diagram, losses) |
| Results – Recruitment | 14a (dates of recruitment and follow-up), 14b (why ended) |
| Results – Baseline data | 15 (table) |
| Results – Numbers analyzed | 16 (n per group; ITT or per-protocol) |
| Results – Outcomes / estimation | 17a (estimates, precision), 17b (binary outcomes: both absolute and relative) |
| Results – Ancillary analyses | 18 (subgroup, adjusted; pre-specified vs. exploratory) |
| Results – Harms | 19 |
| Discussion | 20 (limitations), 21 (generalizability), 22 (interpretation) |
| Other | 23 (registration), 24 (protocol availability), 25 (funding) |

**When critiquing an RCT**, walk these items. Mark each ✓ / ✗ / ?. Common shortfalls: blinding details (11), allocation concealment (9), sample size calculation (7a), ITT analysis (16), pre-specification of subgroups (12b/18).

**Extensions:** CONSORT has extensions for cluster trials, non-inferiority, abstracts, harms, pragmatic trials, herbal interventions, n-of-1, etc. Use the relevant extension where applicable.

## 3. STROBE (Observational)

STROBE 2007 is a 22-item checklist with three variants: cohort, case-control, and cross-sectional. The structure parallels CONSORT but lacks randomization-specific items and adds observational-specific items (e.g., handling of missing data, confounding).

**Distinctive STROBE items:**

| Item | Focus |
|---|---|
| 6 | Eligibility, sources, methods of selection (cohort/cc/cs variants differ) |
| 7 | Variables — outcomes, exposures, predictors, potential confounders, effect modifiers |
| 8 | Data sources, measurement methods (and validity/reliability) |
| 9 | Bias — efforts to address potential sources |
| 10 | Study size — how arrived at |
| 11 | Quantitative variables — handling, choice of categorization |
| 12 | Statistical methods — confounding control, subgroups, missing data, sensitivity |
| 13–17 | Results: participants, descriptive, outcome, main results, other analyses |
| 18–21 | Discussion: key results, limitations, interpretation, generalizability |
| 22 | Funding |

**Common STROBE failure points:**
- Item 9 (bias) — boilerplate rather than specific.
- Item 12 (confounding) — covariates added without justification.
- Item 12 (missing data) — silent or "complete case" without sensitivity analysis.
- Item 16 (main results) — confidence intervals omitted.

For causal observational studies, pair STROBE with the causal-inference framing (see [causal_inference.md](causal_inference.md)).

## 4. PRISMA (Systematic Reviews and Meta-Analyses)

PRISMA 2020 is the current version. It is a 27-item checklist plus a flow diagram showing study identification, screening, eligibility, and inclusion at each stage.

**Major requirements:**

| Section | Key items |
|---|---|
| Title / Abstract | 1, 2 — identify as SR; structured summary |
| Introduction | 3 (rationale), 4 (objectives — PICO or equivalent) |
| Methods – Eligibility | 5 (inclusion/exclusion criteria) |
| Methods – Sources | 6 (databases, registers, dates of last search) |
| Methods – Search | 7 (full search strategy for at least one database) |
| Methods – Selection | 8 (process, including reviewer independence) |
| Methods – Data collection | 9 (process), 10a–10b (data items, including primary outcomes) |
| Methods – Risk of bias | 11 (tool used, e.g., Cochrane RoB 2 for RCTs / ROBINS-I for non-randomized; these are commonly expected but check the target journal's requirements) |
| Methods – Effect measures | 12 |
| Methods – Synthesis | 13a–13f (eligibility, tabulation, pre-synthesis prep, meta-analytic methods, heterogeneity, subgroup/sensitivity, certainty of evidence) |
| Methods – Reporting bias | 14 |
| Methods – Certainty | 15 (e.g., GRADE — see [evidence_synthesis.md](evidence_synthesis.md)) |
| Results | 16–22 (study selection, characteristics, RoB, individual results, syntheses, reporting bias, certainty) |
| Discussion | 23 (interpretation, limitations) |
| Other | 24 (registration), 25 (protocol), 26 (support), 27 (competing interests) |

**Common PRISMA failure points:**
- Item 7 — search strategy not fully reproducible.
- Item 11 — RoB tool not aligned with study designs reviewed.
- Item 13 — heterogeneity and subgroup choices not pre-specified.
- Item 24 — review not registered (e.g., on PROSPERO).

**Extensions:** PRISMA has extensions for abstracts, scoping reviews, network meta-analysis, individual patient data, etc.

## 5. ARRIVE (Animal Research)

ARRIVE 2.0 organizes items into "Essential 10" and "Recommended Set."

**Essential 10:**
1. Study design (groups, experimental unit)
2. Sample size (and how determined)
3. Inclusion / exclusion criteria
4. Randomization
5. Blinding
6. Outcome measures
7. Statistical methods
8. Experimental animals (species, strain, sex, age, weight, source)
9. Experimental procedures (the 5Rs of animal experimentation: replacement, reduction, refinement; routes; timing)
10. Results

**Recommended:**
- Abstract, background, objectives, ethical statement, housing and husbandry, animal care and monitoring, interpretation, generalizability, protocol registration, data access, declaration of interests, funding.

**When evaluating animal studies**, the most common failures are sample-size justification (2), randomization (4), blinding (5), and inclusion / exclusion of subjects.

## 6. SRQR and COREQ (Qualitative)

**SRQR (Standards for Reporting Qualitative Research)** — broader, design-agnostic checklist of 21 items. Covers research problem, paradigmatic stance, sampling, data collection, analysis, trustworthiness, ethical issues, reflexivity, and conflict of interest.

**COREQ (Consolidated Criteria for Reporting Qualitative Research)** — 32 items across three domains, specifically for interviews and focus groups:

| Domain | Coverage |
|---|---|
| 1. Research team and reflexivity | Personal characteristics, relationship with participants |
| 2. Study design | Theoretical framework, participant selection, setting, data collection |
| 3. Analysis and findings | Data analysis, reporting |

**For qualitative work, the central rigor demands are:**
- Stated method (grounded theory, thematic analysis, phenomenology, ethnography...) and adherence to its standards.
- Visible coding structure and audit trail.
- Saturation argument.
- Researcher reflexivity (positionality and its influence on interpretation).
- Trustworthiness via member checking, peer debriefing, triangulation, or comparable strategies.

See [research_question.md](research_question.md) for the methodological framing of qualitative analysis.

## 7. APA JARS-Quant (Quantitative Psychology)

The Journal Article Reporting Standards distinguish:
- Common items applicable to all quantitative work
- Module A: studies without experimental manipulation
- Module B: experimental manipulation
- Module C: clinical trial (overlaps with CONSORT)

**Distinctive emphases:**
- Hypothesis statement (a priori vs. post-hoc)
- Sample-size justification
- Materials and procedures detail
- Effect sizes and confidence intervals (not only p-values)
- Handling of missing data
- Pre-registration status

JARS aligns with the statistical-reform agenda — see [statistics_errors.md](statistics_errors.md).

## 8. ICMJE (Publication Ethics)

The International Committee of Medical Journal Editors recommendations cover roles and responsibilities, conflicts of interest, manuscript preparation, peer review, and publication ethics.

**Key elements applicable across fields:**

**Authorship.** Four criteria, all required:
1. Substantial contribution to conception/design or acquisition/analysis/interpretation.
2. Drafting or revising critically for important intellectual content.
3. Final approval of the version to be published.
4. Agreement to be accountable for all aspects of the work.

Acquisition of funding, supervision, or general support alone does not justify authorship.

**Conflicts of interest.** Disclose financial and non-financial.

**Trial registration.** Required for clinical trials before enrollment.

**Data sharing statement.** Required.

**Misconduct.** Falsification, fabrication, plagiarism are bright-line violations.

## 9. How to Use This Reference

**For a Researcher** (planning a paper):
1. Identify the design.
2. Pick the matching standard from §1 decision tree.
3. Use the standard's items as a planning checklist *before* writing the paper.
4. Cross-reference the relevant ref module for methodological depth (e.g., CONSORT + ref 04 + ref 07).

**For a Reader / Reviewer** (evaluating a paper):
1. Identify the design.
2. Pick the matching standard.
3. Walk the checklist; mark each item ✓ / ✗ / ?.
4. Group failures into categories: design (✗ on items 5–7 of CONSORT), reporting (✗ on items 13–17), interpretation (✗ on items 20–22).
5. Pair the checklist output with methodological critique grounded in the relevant reference modules.

## 10. Common Reporting Errors

| Error | Symptom | Fix |
|---|---|---|
| Wrong checklist | RCT reported under STROBE | Match checklist to design |
| No flow diagram | Numbers don't reconcile across stages | Add CONSORT/PRISMA flow |
| Boilerplate "limitations" | Generic limitations paragraph | List specific threats from the relevant ref module |
| Selective outcome reporting | Reported outcomes differ from registered protocol | Compare to registry; explain deviations |
| ITT silent | Per-protocol analysis without ITT | Report ITT as primary; per-protocol as sensitivity |
| No registration | Trial / SR conducted without prior registration | Register prospectively |
| Authorship inflation | Listed authors do not meet ICMJE criteria | Use Contributorship taxonomy (CRediT); narrow author list |

## Apply this reference when

- The user is preparing to write up a study
- The user is reviewing or being asked to review a paper
- The user asks "what should I report?"
- The user is unsure whether a study followed reporting standards
- The user encounters acronyms (CONSORT, STROBE, PRISMA, etc.) and needs to know what they require

## Quick checklist (which standard?)

| # | Item | Status |
|---|---|---|
| 1 | Study design correctly identified | ✓ / ✗ / ? |
| 2 | Matching reporting standard selected | ✓ / ✗ / ? |
| 3 | All checklist items addressed in paper, with cross-reference to page/section | ✓ / ✗ / ? |
| 4 | Flow diagram included (CONSORT / PRISMA) | ✓ / ✗ / ? |
| 5 | Pre-registration / protocol cited | ✓ / ✗ / ? |
| 6 | Deviations from protocol disclosed | ✓ / ✗ / ? |
| 7 | Authorship and conflicts disclosed per ICMJE | ✓ / ✗ / ? |
| 8 | Data and code sharing statement | ✓ / ✗ / ? |

## Cross-references

- For RCT design behind CONSORT, see [experimental_design.md](experimental_design.md)
- For observational causal interpretation behind STROBE, see [causal_inference.md](causal_inference.md)
- For meta-analytic statistics behind PRISMA, see [statistics_errors.md](statistics_errors.md), [evidence_synthesis.md](evidence_synthesis.md)
- For preregistration that aligns with CONSORT/PRISMA registration items, see [reproducibility.md](reproducibility.md)
- For qualitative analysis behind COREQ/SRQR, see [research_question.md](research_question.md)
