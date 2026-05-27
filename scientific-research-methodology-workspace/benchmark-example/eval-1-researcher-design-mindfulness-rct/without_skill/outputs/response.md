Good instinct to pressure-test this before Friday. The design as stated has several issues that will haunt you at proposal defense and again at publication. Let me break them down by severity.

## Major problems

### 1. The sample size is almost certainly underpowered, and "what I can recruit" is not a power justification

A two-sample t-test with n=30/arm, alpha=.05, power=.80 detects a between-group Cohen's d of about 0.74. That's a *large* effect. The most credible meta-analyses of mindfulness app RCTs in non-clinical or subclinical samples (e.g., Linardon 2020; Gál et al. 2021) put the between-group effect on anxiety at roughly d = 0.25–0.40 at post-intervention, often smaller against active controls. With 30/arm you have somewhere around 20–35% power to detect a realistic effect. You will almost certainly get a null and won't be able to interpret it.

What to do: run a real a priori power analysis in G*Power based on a defensible effect size from the literature, not on what SONA can deliver. If the honest answer is n=200, write the proposal as a *pilot/feasibility* study with explicitly feasibility-focused primary outcomes (recruitment rate, adherence, retention, acceptability), and treat GAD-7 change as a secondary/exploratory outcome with effect-size estimation rather than hypothesis testing. This reframing is defensible, gets you a publishable paper, and matches what your sample can actually support. CONSORT has an extension for pilot/feasibility trials (Eldridge et al. 2016) that your committee will recognize.

### 2. Waitlist control inflates effects and is increasingly frowned on

Waitlist controls produce nocebo-like effects: participants told to wait often get *worse* or stagnate because they're holding out for treatment. This artificially widens the gap and you can't separate "mindfulness worked" from "active engagement with anything worked." Cunningham et al. (2013) and Furukawa et al. (2014) document this clearly.

Better options, ranked:
- **Active control**: a sham app with comparable time demand (e.g., audiobook listening, psychoeducation podcast, or a "relaxation" app without mindfulness components). This isolates the mindfulness mechanism.
- **Attention-matched control**: same check-ins, same app-use expectation, different content.
- If feasibility forces waitlist, at minimum acknowledge the limitation and consider a delayed-treatment crossover so waitlist participants eventually get the intervention (helps recruitment too).

### 3. Recruiting unselected undergrads will give you floor effects on GAD-7

If you take all comers from SONA, your baseline GAD-7 mean will sit around 6–8 (mild range). There's not much room to move down, and ceiling/floor effects shrink your detectable effect. This compounds problem #1.

Fix: screen for *elevated* anxiety at baseline. A common cutoff is GAD-7 >= 10 (moderate) or >= 8. This (a) gives you clinically meaningful targets, (b) leaves room for change, (c) makes the question more interesting ("does this help anxious students?" vs "does this help students on average?"), and (d) aligns with how the intervention would actually be deployed. You will need to over-recruit at screening; budget for that.

### 4. Two-timepoint t-test on raw difference scores is suboptimal

Several issues:
- A simple t-test on change scores ignores baseline regression to the mean and is less powerful than ANCOVA with baseline as a covariate (Vickers & Altman 2001 is the canonical cite). Use ANCOVA.
- Two timepoints can't model trajectory. Add at least a mid-point (week 2) and ideally a follow-up (week 8 or 12) to test maintenance. Mindfulness effects often decay; a follow-up is where the interesting story lives.
- With repeated measures, a linear mixed model (group x time, with random intercept per participant) handles missing data under MAR better than complete-case ANCOVA, which matters because attrition in app studies runs 20–40%.

### 5. No engagement / adherence measurement

If half the treatment arm never opens Calm past day 3, you're testing "being assigned to download an app" not "doing mindfulness." Pull usage data from Calm (minutes, sessions, days active) and pre-register both ITT and per-protocol analyses. Define a priori what "adherence" means (e.g., >= 50% of prescribed sessions).

## Secondary issues to address in the proposal

- **Blinding**: participants can't be blinded to condition, but the outcome assessor and analyst can and should be. State this.
- **Randomization**: how? Block randomization stratified by baseline GAD-7 severity and gender is standard. Don't just alternate or coin-flip.
- **Pre-registration**: register on OSF or AsPredicted before you collect data. Specify primary outcome, analysis plan, and stopping rules. Your committee will love this and reviewers will demand it.
- **Multiple comparisons**: if you also collect PHQ-9, PSS, sleep, etc., declare one primary outcome (GAD-7) and treat the rest as secondary with appropriate correction or as exploratory.
- **Attrition plan**: pre-specify how you'll handle missing data (multiple imputation? mixed model with FIML?). Don't decide after seeing the data.
- **Diversity / generalizability**: undergrad psych pool at UC Davis is not the population mindfulness apps are marketed to. Acknowledge it; report demographics; don't overgeneralize.
- **Conflict / IP with Calm**: you're using a commercial product. Note whether Calm is providing free access, what version, and that results don't generalize to other apps. Consider whether an open intervention (e.g., a Headspace-equivalent protocol you deliver via standardized recordings) would be more reproducible. For a pilot it's fine to use Calm; just be explicit.
- **IRB considerations**: anxiety screening means you'll identify students with clinically significant symptoms. Have a referral protocol for participants who screen at severe levels or endorse suicidal ideation (GAD-7 doesn't include SI, but if you're adding PHQ-9, item 9 requires a protocol).

## What I'd actually propose for Friday

Reframe as a **pilot RCT** with these features:
1. n = 30/arm of *screened* undergrads with GAD-7 >= 8 at baseline.
2. Active control (psychoeducation podcast or sham relaxation app) instead of waitlist, or delayed-treatment waitlist with a clear rationale.
3. Primary outcomes: feasibility (recruitment, retention >= 75%, adherence >= 50%) and acceptability (CSQ-8 or similar). Secondary: GAD-7 change, with effect size and 95% CI to power a future trial.
4. Measurement at baseline, week 2, week 4, week 8 (follow-up).
5. Block-randomized, stratified by baseline severity, with blinded outcome assessment.
6. Analysis: linear mixed model (group x time), ITT primary, per-protocol secondary. ANCOVA on week-4 GAD-7 with baseline as covariate as a sensitivity analysis.
7. Pre-registered on OSF before recruitment opens.

This is a one-quarter project that produces (a) a publishable feasibility paper, (b) effect-size estimates to justify a properly powered R-level grant or dissertation study, and (c) a defensible proposal. It avoids the trap of running an underpowered confirmatory trial and reporting a null as if it's evidence of no effect.

## One last thing

Ask your advisor explicitly: is this meant to be a confirmatory test of efficacy, or a pilot to set up the dissertation? The answer changes everything about the design. A lot of advisor-student conflict on these projects comes from not having that conversation up front.
