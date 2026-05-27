# scientific-research-methodology

### A Claude Skill for full-chain scientific research methodology — design, critique, and report.

<p>
  <img src="https://img.shields.io/badge/Claude_Code-black?style=flat-square&logo=anthropic&logoColor=white" alt="Claude Code">
  <img src="https://img.shields.io/badge/Skill_Format-SKILL.md-412991?style=flat-square" alt="SKILL.md">
  <img src="https://img.shields.io/badge/Pass_Rate-93.8%25-success?style=flat-square" alt="Pass Rate">
  <img src="https://img.shields.io/badge/Δ_vs_baseline-+12.3pp-blue?style=flat-square" alt="Delta">
  <img src="https://img.shields.io/badge/Cross--Model-7_LLMs-9cf?style=flat-square" alt="Cross-Model">
  <img src="https://img.shields.io/badge/References-10_modules-orange?style=flat-square" alt="References">
  <img src="https://img.shields.io/badge/Checklists-7_standards-yellow?style=flat-square" alt="Checklists">
  <img src="https://img.shields.io/badge/License-MIT-green?style=flat-square" alt="MIT License">
</p>

> When the user shows up with a half-baked study design, a paper they're skeptical of, or "is this even rigorous?" — this skill makes Claude answer like a methodologist, not a librarian.

A Claude Agent Skill that turns Claude into a methodological co-pilot across the entire research chain — from research-question framing to reporting standards. Three capabilities:

1. **Diagnose** — name the violated principle, cite the source (Cohen, Pearl, Hernán, Cronbach, Messick, Simmons, ASA…)
2. **Coach** — Socratic-style targeted questions for the gaps the user hasn't filled
3. **Run checklists** — CONSORT / STROBE / PRISMA / ARRIVE / SRQR / COREQ / JARS, item-by-item

## What It Does

| Stage | Trigger signals | Reference module |
|---|---|---|
| 0. Research logic | "is this even science", falsifiability, paradigm | `scientific_method.md` |
| 1. Research question | "is my question good", gap-spotting, contribution | `research_question.md` |
| 2. Reasoning | abduction, multiple working hypotheses, IBE | `reasoning.md` |
| 3. Experimental design | randomization, controls, validity threats | `experimental_design.md` |
| 4. Causal inference | DAGs, confounding, target trial, observational claims | `causal_inference.md` |
| 5. Measurement | construct validity, MTMM, scale defense | `measurement_validity.md` |
| 6. Statistics | power, p-values, multiple comparisons, p-hacking | `statistics_errors.md` |
| 7. Reproducibility | preregistration, replication, TOP guidelines | `reproducibility.md` |
| 8. Reporting | CONSORT, STROBE, PRISMA, ARRIVE, SRQR, COREQ, JARS | `reporting_standards.md` |
| 9. Evidence synthesis | GRADE, Cochrane, evidence body | `evidence_synthesis.md` |

The router loads only the modules the user's question touches — no preloading all 10.

## When It Triggers

**Auto-trigger** — methodological judgment work:

| Pattern | Example |
|---|---|
| Study design review | "Here's my pilot RCT plan, what's wrong with it?" |
| Paper critique | "Is this causal claim defensible from cross-sectional data?" |
| Reporting-standard selection | "Which checklist do I use for a meta-analysis?" |
| Statistics audit | "n = 18, p = 0.04 — is this real?" |
| Measurement defense | "Cronbach's α = 0.81, is the scale validated?" |

**Reserved out of scope** (skill stays silent):

| Pattern | Reason |
|---|---|
| Concept lookup ("what is a p-value") | General knowledge, no judgment needed |
| Pure data wrangling / coding | Not methodological |
| Generic literature reading | No claim to evaluate |

The signal is *judgment*, not *information*.

## Two Roles, Three Modes

| Role | Cue | Stance |
|---|---|---|
| **Researcher mode** | "I am building a study / proposal" | Coach forward — make their work stronger |
| **Reader mode** | "I am evaluating someone else's study" | Critique backward — surface weaknesses |

Three output forms (mix to taste):

1. **Critique** — diagnostic report tagged to principle + source
2. **Coaching** — at most 3 Socratic questions on what's missing
3. **Checklist** — a named standard, item-by-item, ✓ / ✗ / ?

## Benchmark — iteration-2

**5 evals × 2 configurations** (with_skill vs no skill, Claude Opus 4.7).

### Summary

| Metric | With Skill | Without Skill | Δ |
|---|---|---|---|
| Pass rate | **93.8%** ± 8.4% | 81.5% ± 21.5% | **+12.3 pp** |
| Variance (stddev) | **8.4 pp** | 21.5 pp | **−61% volatility** |
| Time per response | 230.7s | 200.7s | +29.9s (router cost) |

### Per-eval breakdown

| Eval | Scenario | Without | With | Δ |
|---|---|:---:|:---:|:---:|
| 1 | RCT design — mindfulness pilot | 87.5% | **100%** | +12.5 pp |
| 2 | Causal inference — social-media depression | 50.0% | **84.6%** | **+34.6 pp** |
| 3 | Reporting standard — systematic review | 100% | 100% | 0 |
| 4 | Measurement validity — trust 3-item scale | 70.0% | 84.6% | +14.6 pp |
| 5 | Negative trigger — concept lookup (R²) | 100% | 100% | 0 |

**Key findings:**

- 🎯 **Variance crushed**: stddev drops 21.5pp → 8.4pp. Skill stabilizes outputs more than it raises ceiling.
- 🔥 **Biggest gain on causal inference** (+34.6pp): without the skill, the model misses Pearl/Hernán framing, sensitivity analysis, target trial.
- 💡 **No over-trigger on concept lookup**: eval-5 baseline = 100%, with-skill also = 100% — the skill recognizes "what is R²" doesn't need full machinery.
- ⏱️ **+30s time cost** = router selecting modules + loading references; acceptable for the methodological depth.

Full benchmark: `scientific-research-methodology-workspace/benchmark-example/benchmark.md`. Open viewer for per-eval prompt + response + grading drilldown.

## Cross-Model Benchmark — does the skill generalize?

The single-model results above answer "does the skill help Claude?". The next question is **"does the same skill payload help other LLMs the same way?"** — i.e. is the methodological lift portable, or is it Claude-specific prompt-engineering luck?

To answer it, we ran the skill against **7 frontier LLMs** with a controlled A/B design and an **independent LLM-as-Judge**.

### Methodology — 7 models × 3 evals × 2 configs = 42 runs

![Methodology Flow](assets/benchmark/fig5_methodology.png)

**Models tested** (7 providers, queried in parallel via OpenAI-compatible chat-completions):

| Model | Display name | Endpoint |
|---|---|---|
| `qwen-turbo` | Qwen-Turbo | DashScope compatible-mode |
| `gpt-4o-mini` | GPT-4o-Mini | vectorengine.cn proxy |
| `claude-haiku-4-5-20251001` | Claude-Haiku-4.5 | vectorengine.cn proxy |
| `mimo-v2-flash` | MiMo-v2-Flash | xiaomimimo direct |
| `grok-4` | Grok-4 | vectorengine.cn proxy |
| `MiniMax-M2.1` | MiniMax-M2.1 | vectorengine.cn proxy |
| `glm-4-flash` | GLM-4-Flash | vectorengine.cn proxy |

**Evals selected** (3 representative scenarios from the 5-eval suite):

| ID | Scenario | Mode | What it tests |
|---|---|---|---|
| 1 | RCT design — mindfulness pilot | Researcher | Forward design coaching |
| 2 | Observational causal overclaim | Reader | Backward critique |
| 5 | Concept lookup ("what is R²") | Negative trigger | Skill *should not* over-fire |

**Configurations**: each (model × eval) pair runs twice — once with the full SKILL.md + references injected (`with_skill`), once with only the bare user prompt (`without_skill`). All other parameters (temperature, max_tokens, system instruction shell) are held fixed.

**Judge**: Claude-Haiku-4.5 acts as LLM-as-Judge, blind to which config produced each response. It scores on 5 dimensions, 0–10 each, total 0–50:

| Dimension | What it captures |
|---|---|
| `methodological_depth` | Names principles + cites sources (Cohen, Pearl, Hernán…) |
| `specificity` | Concrete numbers, named tests, named threats — not vague verbs |
| `actionability` | A reader can act on the advice without further help |
| `appropriateness` | Tone + scope match the asker's mode (researcher vs reader vs concept lookup) |
| `accuracy` | Claims are technically correct; citations land in the right era/context |

### Headline result — skill helps 6/7 models, average +8.6%

![Main comparison](assets/benchmark/fig1_main_comparison.png)

| | Without Skill | With Skill | Δ |
|---|---|---|---|
| **Average score (n=21 each)** | 35.05 / 50 | **38.05 / 50** | **+3.00 (+8.6%)** |

### Per-model effect — who benefits most?

![Delta ranking](assets/benchmark/fig2_delta_ranking.png)

| Model | Without | With | Δ | Reading |
|---|:---:|:---:|:---:|---|
| MiMo-v2-Flash | 31.0 | **41.0** | **+10.0** | Largest absolute lift — skill rescues a weaker baseline by giving it methodological vocabulary |
| MiniMax-M2.1 | 36.7 | **42.0** | **+5.3** | Strong baseline gets sharper specificity |
| Claude-Haiku-4.5 | 37.7 | **40.7** | **+3.0** | Already strong; skill adds rigor of citation |
| Grok-4 | 40.0 | **42.0** | **+2.0** | Highest baseline → diminishing returns |
| Qwen-Turbo | 31.7 | 33.0 | +1.3 | Modest lift; weaker base instruction-following |
| GLM-4-Flash | 37.3 | 38.7 | +1.3 | Quiet positive |
| GPT-4o-Mini | 31.0 | 29.0 | **−2.0** | Long prompt actively hurts — small-model context bloat |

### Where does the skill help — eval × model heatmap

![Heatmap split](assets/benchmark/fig3_heatmap_split.png)

The Δ panel (right) shows the lift is concentrated on **eval 1 (RCT design)** and **eval 2 (causal overclaim)** — the two scenarios that demand methodological judgment. **Eval 5 (concept lookup)** stays flat across the board (mean |Δ| = 2.3), confirming the skill correctly stays out of the way when no judgment is needed.

### What does the skill change inside a response?

![Per-dimension](assets/benchmark/fig4_dimensions.png)

The dimension breakdown shows the lift is **not uniform**: `methodological_depth` and `specificity` carry the gain (+0.85 and +0.71 on a 10-point scale), while `appropriateness` and `accuracy` move only modestly. In plain terms: the skill makes responses **deeper and more concrete**, not necessarily more correct on facts the model already knew.

### Scoring integrity — is the Judge fair?

To stress-test the LLM-as-Judge, three independent consistency signals were cross-checked against the raw scores:

| Check | Result |
|---|---|
| Inter-dimension correlation matrix | mean off-diagonal = **0.41** (healthy 0.3–0.7 band — Judge isn't collapsing dimensions) |
| Methodological-term count vs total score | **86%** of pairs consistent (more terms ↔ higher score), 3 outliers explained by "term-drop without depth" |
| Manual sample audit (3 edge cases) | Judge correctly caught Chamberlain-1890 anachronism, flagged power-calc errors, distinguished proposal-writing from critique |
| Negative-trigger restraint (eval 5) | mean \|Δ\| = **2.3** — skill doesn't artificially win on concept-lookup |

**Conclusion**: scoring is internally consistent. ~±2-point noise per cell exists (typical LLM-Judge variance) but the headline ranking is stable.

### Honest caveats on the design

1. **n=1 per cell** — adding 2 more runs would shrink the ±2-point noise floor.
2. **Judge is also Claude family** — a small same-family bias toward Claude-Haiku's outputs cannot be fully ruled out; running the same data through Grok or MiniMax as Judge would close this.
3. **3 evals out of 5** were sampled for parallel-API budget reasons; the other 2 (reporting-standard, measurement-validity) are pending.

## Workspace Structure

```
scientific-research-methodology-workspace/
├── benchmark-example/          # Reference benchmark (read-only)
│   ├── benchmark.json         # Quantitative metrics
│   ├── benchmark.md           # Human-readable summary
│   └── eval-*/                # Individual test case results
└── user-outputs/              # Your personal outputs (gitignored)
    └── README.md              # Usage guide
```

**Note**: `user-outputs/` is for your own testing and experimentation. It's gitignored and won't be committed.

## Quick Start

### Run the evaluation viewer

```bash
./viewer.sh start              # default iteration-2
./viewer.sh start iteration-1
./viewer.sh status             # pid + listening socket
./viewer.sh restart
./viewer.sh stop
./viewer.sh logs
```

Then open <http://127.0.0.1:3117/>.

| Tab | Shows |
|---|---|
| **Outputs** | Per-eval prompt, response, grading, prev-iteration comparison |
| **Benchmark** | Stats summary + per-eval breakdown + analyst observations |

PID file: `.viewer.pid` · Log: `.viewer.log` · Env: `PYTHON` (≥3.10), `PORT` (default 3117)

### Install as a Claude Skill

```bash
# Option 1 — from .skill archive
unzip scientific-research-methodology.skill -d ~/.claude/skills/

# Option 2 — symlink the source directory
ln -s "$(pwd)/scientific-research-methodology" ~/.claude/skills/scientific-research-methodology

# Option 3 — copy into a plugin path
cp -r scientific-research-methodology ~/.claude/plugins/<your-plugin>/skills/
```

Restart Claude Code. Trigger by asking a methodology question — the skill self-activates by description match.

### Re-package as `.skill`

```bash
rm -f scientific-research-methodology.skill
zip -r -q scientific-research-methodology.skill scientific-research-methodology \
  -x "*.DS_Store" "*/__pycache__/*" "*/.git/*"
```

`.skill` is a zip with a custom extension. `unzip` works as-is.

## Anatomy

```
skill/
├── scientific-research-methodology/         skill source
│   ├── SKILL.md                             entry — router + style + scope
│   ├── references/                          10 stage modules (load on demand)
│   │   ├── scientific_method.md          falsifiability, paradigm
│   │   ├── research_question.md          gap-spotting vs problematization
│   │   ├── reasoning.md                  abduction, multi-hypotheses
│   │   ├── experimental_design.md        Fisher principles, validity threats
│   │   ├── causal_inference.md           potential outcomes, DAGs, target trial
│   │   ├── measurement_validity.md       Cronbach-Meehl, MTMM, Messick
│   │   ├── statistics_errors.md          Cohen power, ASA p-values, FDR
│   │   ├── reproducibility.md            preregistration, TOP, replication
│   │   ├── reporting_standards.md        CONSORT/STROBE/PRISMA/ARRIVE...
│   │   └── evidence_synthesis.md         GRADE, Cochrane, body of evidence
│   ├── assets/
│   │   ├── checklists/                      runnable item-by-item checklists
│   │   │   ├── CONSORT.md  STROBE.md  PRISMA.md
│   │   │   ├── ARRIVE.md  SRQR.md  COREQ.md  JARS.md
│   │   │   └── _INDEX.md
│   │   └── templates/
│   │       ├── critique_report.md
│   │       └── preregistration.md
│   ├── evals/evals.json                     5 eval scenarios + expected outputs
│   └── REFERENCES.md                        63 cited sources with DOI/URLs
│
├── scientific-research-methodology.skill    distributable zip (80 KB)
│
├── scientific-research-methodology-workspace/
│   ├── benchmark-example/                   reference benchmark (read-only)
│   │   ├── benchmark.json / benchmark.md
│   │   └── eval-N-<name>/
│   │       ├── eval_metadata.json           prompt + assertions
│   │       ├── with_skill/
│   │       │   ├── grading.json  timing.json
│   │       │   └── run-1/outputs/response.md
│   │       └── without_skill/...
│   └── user-outputs/                        your personal outputs (gitignored)
│
├── assets/
│   └── benchmark/                           cross-model benchmark figures (5 PNGs)
│       ├── fig1_main_comparison.png
│       ├── fig2_delta_ranking.png
│       ├── fig3_heatmap_split.png
│       ├── fig4_dimensions.png
│       └── fig5_methodology.png
│
├── viewer.sh                                background viewer daemon
├── prompt_engineering_guide.md              prompt-writing reference
└── README.md
```

## Output Style — what the skill enforces

| Rule | Why |
|---|---|
| **Cite the principle, name the source** | "Your stats look weak" → ❌. "n=18, ~25% power for medium d, recommend CI + sensitivity (Cohen 1992)" → ✅ |
| **Translate scaffolding into prose** | Stages, role labels, mode names are internal organizers. Reader sees plain prose. |
| **Hedge journal/policy claims** | "BJSM requires X" without source → ❌. "Many sports-medicine journals expect X — check the journal's instructions" → ✅ |
| **Stay in scope** | Reporting question gets reporting answer. Methods upgrade is a separate offer. |
| **Calibrate length to context** | One-page proposal? 300–500 words. Concept lookup? Direct answer, no machinery. |
| **Coaching = real questions** | Stop after 2–3, wait for user. |

## Iteration History

### iteration-2 → current

**Content fixes (5 hedge / framing improvements):**

| Ref | Issue | Fix |
|---|---|---|
| 04 | "Waitlist controls inflate effects" stated as universal | Hedged: "often appears to inflate effects in psychotherapy and digital-health trials" + active-control trade-off |
| 05 | Mechanical "fails on N of 4 criteria" phrasing | Reframe: name *which* element is missing and *why* it matters for the specific claim |
| 07 §10 | "OR = 0.78 not particularly large" without context | New section: effect-size interpretation requires CI + baseline rate + domain benchmarks |
| 07 §10 | "R² ranges 0–1" stated unconditionally | Qualified: "in standard OLS with intercept and in-sample evaluation" + pseudo-R² caveat |
| 09 | "RoB 2 is current expectation" / "sports-medicine overwhelmingly" | Softened to "commonly expected — check the target journal's requirements" |

**SKILL.md prompt-engineering pass** (per [`prompt_engineering_guide.md`](prompt_engineering_guide.md)):

| Before | After |
|---|---|
| "Do not trigger for concept lookups" | "Reserve this skill for judgment calls" + positive condition |
| "Do not lecture" | "Keep it compact" |
| "Never expose tool-internal scaffolding" | "Translate scaffolding into natural prose" |
| "Do not silently upgrade the request" | "If you spot a methods issue along the way, offer it as a separate follow-up" |
| "What this skill is not" | "Scope boundaries" |

**Viewer fix** — created `eval_metadata.json` for all 5 evals (eval_id / eval_name / prompt / assertions), mirrored into `with_skill/` and `without_skill/` subdirs. Resolves the "(No prompt found)" rendering bug.

## Re-running Evals

Standard skill-creator workflow:

```bash
# 1. edit SKILL.md or references
$EDITOR scientific-research-methodology/SKILL.md

# 2. snapshot baseline (optional, for "improving an existing skill" baseline)
cp -r scientific-research-methodology \
      scientific-research-methodology-workspace/iteration-N/skill-snapshot/

# 3. spawn 5 evals × 2 configurations (with_skill / without_skill) via skill-creator

# 4. grade outputs → grading.json per run

# 5. aggregate
python -m scripts.aggregate_benchmark \
       scientific-research-methodology-workspace/iteration-N \
       --skill-name scientific-research-methodology

# 6. view
./viewer.sh restart iteration-N
```

## Scope Boundaries

This skill diagnoses methodology, not domain content. It catches statistical fallacies but leaves statistics pedagogy to general knowledge. It evaluates whether reporting matches design, not prose style. It reasons about methodology of papers the user supplies — it does not search literature.

For high-risk domains (clinical, legal, regulatory), the skill is an aid to expert judgment, not a substitute. It will explicitly hedge when input doesn't support a confident verdict.

## Citation & Sources

All methodological claims carry citations: Cohen 1992 · Pearl 1995 · Hernán & Robins · Rubin 1974 · Cronbach & Meehl 1955 · Messick 1995 · Borsboom et al. 2004 · Simmons et al. 2011 · Wasserstein & Lazar 2016 · Ioannidis 2005 · Page et al. 2021 (PRISMA) · Schulz et al. 2010 (CONSORT) · von Elm et al. 2007 (STROBE), and others.

Aggregated source map: [`scientific_research_methodology_references.md`](scientific_research_methodology_references.md) and [`research_methodology_sources/`](research_methodology_sources/).

## License

MIT for the skill source and tooling. Cited works retain their original copyright.

## Credits

Built with the [`skill-creator`](https://github.com/anthropics/agent-skills) iterative loop. Methodological grounding inspired by Campbell & Stanley, Shadish-Cook-Campbell, Box-Hunter-Hunter, and the EQUATOR Network reporting community.
