Quick diagnosis: the bones of a parallel-group RCT are fine, but the design has four issues that will hurt either your statistical conclusions or your ability to interpret them. None require throwing the project out — most are fixable before Friday.

**1. The sample is likely underpowered, and the comparison is the wrong one.** Self-guided digital mindfulness vs. *waitlist* trials in non-clinical undergrads typically show small-to-moderate effects on anxiety symptoms — meta-analyses in this space tend to land somewhere around Cohen's d ≈ 0.3 (hedge: check a recent meta-analysis like Linardon et al. or a Cochrane review for a defensible number). At n = 30/arm, a two-sample t-test has roughly 80% power for d ≈ 0.75 and far less for anything smaller. So if you find nothing, you cannot conclude "no effect"; if you find something, it is likely an overestimate (Type M error; Cohen 1992; Gelman). Run an a priori power analysis tied to the smallest effect of practical interest and report what your design can and cannot detect.

**2. Waitlist controls inflate effects.** Waitlist comparisons confound the intervention with expectancy, demand, and resentful demoralization in the control arm (Campbell & Stanley internal-validity threats). The literature in psychotherapy/mindfulness has flagged this repeatedly — waitlist-controlled effects are systematically larger than active-control effects. If feasible, use a credible active control (e.g., a psychoeducation podcast or a sham app with comparable time/attention). If you must use waitlist for feasibility, frame the claim accordingly and don't generalize beyond it.

**3. Floor effects and selection.** SONA undergrads recruited without a symptom-severity threshold will skew low on the GAD-7. If most participants start near floor, there is little room to move and the effect compresses. Pre-screen for at least mild anxiety (e.g., GAD-7 ≥ 5 or 8, justify the cutoff) so the construct you are claiming to move is actually present at baseline.

**4. Analysis and protocol details.** A t-test on change scores is not wrong, but ANCOVA with baseline GAD-7 as a covariate is more efficient and is the standard CONSORT-aligned analysis. Pre-specify it. Also pre-specify: ITT vs. per-protocol, attrition handling, an adherence definition (what counts as "completed Calm"?), and a usage measure from app data. Preregister the protocol on OSF before recruitment — this is what lets you call the test confirmatory rather than exploratory (Simmons et al. 2011).

**Two questions before you write Friday's draft:**
- What is the smallest GAD-7 change you would call clinically meaningful, and where does that number come from?
- Is an active control feasible within one quarter, or are you locked into waitlist?

Do not consider a crossover here. Mindfulness is a learning-based intervention; once a participant practices the skill, it does not wash out, so any "control period" after the active period is contaminated. Stay with parallel groups and address power instead.

Next step: rebuild the proposal around (a) a justified effect-size target, (b) an active or psychoeducation control if at all possible, (c) a screening cutoff, and (d) a preregistered ANCOVA. That is still a one-pager, and it is defensible.
