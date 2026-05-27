# 08 — Reproducibility, Replicability, and Open Science

When the user is planning a study with reproducibility in mind, evaluating whether a finding is likely to replicate, or asking what open-science practices apply.

## What this reference covers

The distinct meanings of reproducibility and replicability, the major reform programs (preregistration, registered reports, TOP guidelines), and how to evaluate a finding's credibility in light of replication evidence.

Sources cited:
- Open Science Collaboration, "Estimating the Reproducibility of Psychological Science" (*Science*, 2015)
- Munafò et al., "A Manifesto for Reproducible Science" (*Nature Human Behaviour*, 2017)
- Nosek et al., "Promoting an Open Research Culture" (*Science*, 2015)
- Chambers, "Registered Reports" (*Cortex*, 2013)
- National Academies, *Reproducibility and Replicability in Science* (2019)

## 1. Definitions Matter (National Academies)

The 2019 National Academies report distinguishes:

**Reproducibility (computational)** — given the same data and methods, getting the same result. A computational property: same code + same data → same numbers. Failure here is a failure of documentation, software environment, or numerical determinism.

**Replicability** — given a new study following the same methods, getting consistent results. A scientific property: new data → consistent finding. Failure here may indicate the original was a false positive, the effect is context-dependent, or the methods were under-described.

**Generalizability** — finding holds across different populations, settings, methods. A scientific property: different conditions → still consistent. Failure here may indicate boundary conditions, not error.

**Why this matters:** these are often conflated. A "non-reproducible" result might mean the code is broken (computational), the original was false positive (replicability), or the effect doesn't extend to a new population (generalizability). The remedies are different.

**Diagnostic:** when a study is criticized for "not replicating," ask which sense — computational, replicability, or generalizability — and what the appropriate fix is.

## 2. The Reproducibility Project (OSC 2015)

The Open Science Collaboration ran replications of 100 psychology studies. Findings:
- Of 97 original studies with significant effects, 36 (37%) of replications were significant.
- Mean effect size in replications was about half that of originals.
- Combined original-plus-replication evidence suggested true effects existed, but at smaller magnitudes than originals reported.

**Implications:**
- Single-study significance is weak evidence. Effect-size shrinkage from original to replication is the norm.
- Original effect-size estimates are systematically inflated (selection / publication bias, optional stopping, p-hacking).
- Calibration: take a published positive single-study finding and discount the effect size by ~50% as a working prior.

The OSC paper does not show "psychology is broken." It shows that single-study significance does not warrant strong belief.

## 3. The Manifesto for Reproducible Science (Munafò et al.)

Munafò et al. lay out a structural agenda. Key reforms:

| Stage | Threat | Reform |
|---|---|---|
| Methods | Cognitive bias, low power | Blinding, pre-registration, multiple-team designs |
| Reporting | Selective reporting, undisclosed flexibility | Preregistration, registered reports, full reporting |
| Reproducibility | Inadequate documentation | Open data, open materials, open code |
| Evaluation | Publication bias, novelty bias | Registered reports, results-blind review |
| Incentives | Reward novel positives | Reward reproducibility; replications publishable on same status as originals |
| Training | Inadequate quantitative training | Power analysis, statistics, transparency tools in curricula |

**Use this lens to:**
- Identify which structural problems a given study or field is exposed to.
- Recommend specific reforms aligned with the user's stage in the research process.

## 4. TOP Guidelines (Nosek et al.)

The Transparency and Openness Promotion (TOP) guidelines define eight standards journals can adopt at increasing levels of stringency:

| Standard | What it covers |
|---|---|
| Citation | Cite data, materials, code, not just papers |
| Data transparency | Make data available |
| Analytic methods (code) transparency | Make code available |
| Research materials transparency | Make materials available |
| Design and analysis transparency | Disclose key methods clearly |
| Preregistration of studies | Plan before data collection |
| Preregistration of analysis plans | Plan analyses before seeing data |
| Replication | Encourage and publish replications |

Each standard has three tiers (disclosure, requirement, verification). The TOP framework lets fields and journals adopt reforms at their own pace.

## 5. Preregistration

**What it is:** publicly time-stamped declaration of hypotheses, design, and analysis plan before data collection (or before unblinding).

**What it does:**
- Distinguishes confirmatory from exploratory analyses.
- Constrains researcher degrees of freedom.
- Makes deviations from plan visible (and therefore evaluable).

**What it does not do:**
- Prevent exploration. Exploratory analyses on the same data are valuable; they should be labeled as such.
- Lock the researcher into bad choices. Deviations are allowed; they must be reported and justified.
- Guarantee a study is good. A poorly designed preregistration is still a poorly designed study.

**Levels:**
- *Preregistration* — plan posted publicly before data collection. Reviewable retrospectively.
- *Registered Reports* — plan reviewed and accepted in principle by a journal before data collection (Chambers 2013). The journal commits to publishing the study based on the design's quality, not the eventual results. This eliminates publication bias for the study.

**When to recommend:**
- Confirmatory studies → always.
- Exploratory studies → not required, but the exploratory status should be labeled.
- Mixed studies → preregister the confirmatory hypotheses; label the rest.

## 6. Registered Reports (Chambers)

The registered-report model:
1. Researcher submits introduction, methods, and analysis plan.
2. Journal reviews for theoretical importance and methodological rigor.
3. If accepted: in-principle acceptance.
4. Researcher conducts study.
5. Researcher submits final paper.
6. Journal reviews for adherence to plan, not for results.
7. Publication based on quality of question and design, not on outcome.

**Strengths:**
- Eliminates publication bias for that study.
- Forces methodological scrutiny before data collection, when it can still affect the study.
- Reduces incentive for analytic flexibility.

**Limitations:**
- Long timeline.
- Limited by journals' adoption.
- Best for confirmatory work; awkward fit for exploratory or computationally intensive work where analysis is iterative.

## 7. Reproducibility in Practice

For a study to be computationally reproducible:
- Raw data is preserved with provenance.
- Code that produces all reported outputs is available.
- Software environment is documented (versions, dependencies).
- Results in the paper can be regenerated by an independent person from these artifacts.

For replicability:
- Methods are described in enough detail that an independent team can run a methodologically equivalent study.
- Materials (stimuli, surveys, protocols) are shared.
- Analysis decisions (exclusions, transformations) are pre-specified.

**Practical infrastructure:** Open Science Framework, GitHub, Zenodo, Code Ocean, Docker / containers for environment.

## 8. How to Calibrate Belief in a Single Finding

Combining the lessons of Ioannidis, OSC, Munafò:

| Factor | Increases credibility | Decreases credibility |
|---|---|---|
| Power | High | Low |
| Sample size | Large | Small |
| Effect size | Small / plausible | Implausibly large |
| Pre-registration | Yes | No |
| Open data and code | Yes | No |
| Independent replication | Multiple | None |
| Field-wide replication rate | High | Low |
| Theoretical prior plausibility | Coherent with established theory | Surprising / novel |
| Researcher degrees of freedom | Pre-specified, low | High, undisclosed |
| Conflict of interest | Low | High |

Strong findings score high across these axes. Weak findings score high on novelty and low elsewhere — the false-positive prone profile Ioannidis warned about.

## 9. Common Reproducibility Errors

| Error | Symptom | Fix |
|---|---|---|
| Confusing reproducibility with replicability | "Their study didn't reproduce" with no distinction between code and replication | Disambiguate: same data → same numbers, or new data → consistent? |
| No preregistration on confirmatory work | Hypotheses presented as a priori with no public time stamp | Preregister before data collection |
| HARKing within preregistration framing | Preregistration after data collection | Time-stamp before data, deviations openly reported |
| Selective reporting | Some measures / conditions / analyses omitted | Report all; tables of dropped variables |
| Unshared data and code | "Available on request" that never arrives | Public repository at submission |
| Single positive study cited as established | Field-wide claim from one underpowered study | Wait for or perform direct replication; check meta-analyses |
| Treating replication failure as personal attack | Original authors dismiss replication | Replication is data; integrate it into the evidence base |

## Apply this reference when

- The user is planning confirmatory work
- The user cites a single positive study as evidence of an established effect
- The user is evaluating whether a finding will replicate
- The user is a journal/reviewer asking about reproducibility standards
- The user has open-science questions (data sharing, preregistration, registered reports)
- The user is in a field with a documented replication crisis

## Coaching prompts

- "Will you preregister your hypotheses and analysis plan before collecting data?"
- "Will the data, materials, and code be public at publication?"
- "If the original effect doesn't replicate at half the magnitude, would your conclusion change?"
- "How does this study fit the field's broader replication track record?"
- "Are you reporting all measures and conditions you collected, or only some?"

## Quick checklist (reproducibility)

| # | Item | Status |
|---|---|---|
| 1 | Hypotheses pre-registered before data collection (for confirmatory work) | ✓ / ✗ / ? |
| 2 | Analysis plan pre-registered, deviations reported | ✓ / ✗ / ? |
| 3 | All measured variables and conditions reported | ✓ / ✗ / ? |
| 4 | Data publicly available (or reasoned exception, e.g., privacy) | ✓ / ✗ / ? |
| 5 | Materials publicly available | ✓ / ✗ / ? |
| 6 | Analysis code publicly available | ✓ / ✗ / ? |
| 7 | Computational environment documented | ✓ / ✗ / ? |
| 8 | Replication or robustness evidence reported (or planned) | ✓ / ✗ / ? |
| 9 | Calibration to field replication rate is acknowledged | ✓ / ✗ / ? |

## Cross-references

- For statistical practices that contribute to non-replicability, see [statistics_errors.md](statistics_errors.md)
- For pre-registration as protection against researcher degrees of freedom, see [statistics_errors.md](statistics_errors.md)
- For reporting standards that require transparency, see [reporting_standards.md](reporting_standards.md)
- For evidence synthesis across studies, see [evidence_synthesis.md](evidence_synthesis.md)
