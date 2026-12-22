# Convergence Paper

*Capacity Allocation Predicts Coordination Regimes Across Substrates*

**Status:** v0 draft, 2026-05-16; revised 2026-12-21 and retitled 2026-12-22 (see the revision notes below)
**Length:** ~8 pp excluding references
**Target:** NeurIPS / ICLR / ICML workshop venues

## Contents

- `paper.md` — the paper
- `experiment/` — the pre-registered cross-architecture probing
  experiment artifact (pre-registration commit, ADDENDA, source,
  results, evaluation report; generated plots are in
  `experiment/results/plots/`)
- `references.bib` — BibTeX references

## Single claim

Sustainable coordination span is bounded by the capacity of the
coordinating locus and the cost of maintaining its task-relevant
interfaces, as in the capacity-allocation bound
`k_max = B / [(1−φ)c + φσ]`. Numerical saturation bands depend on
the substrate, task and representation; the proposed
cross-substrate invariant is the structure of the constraint and
its response to changes in interface formality. An observed cluster
of spans near k ∈ [4, 10] among open-interface coordinators with
rich-state coordinatees (human working memory, multi-agent LLM
orchestration, cortical microcircuits, span-of-control management,
decision-making groups, surgical OR teams, Dunbar's intimate ring)
is reported as an empirical finding, with the kind of evidence
behind each row identified. An own-collected pre-registered cross-architecture probing
experiment returns a mixed verdict: the concept-probe middle peak
prediction is confirmed in 4/4 open-weight LLMs; a
literature-anchored magnitude band for encoder/decoder width
asymmetry is scope-bounded falsified (the framework's actual
claim admits the observed symmetric configuration as a special
case); and a substantive structural finding about hidden-state
language preservation surfaces alongside.

## Falsifiable handles

- Pre-registered cross-architecture probing (commit `708f13f` in
  the experiment's source repository):
  4/4 confirmation on concept-probe middle peak; scope-bounded
  falsification of a literature-anchored magnitude band that
  sharpens what the framework actually commits to.
- Role-based LLM orchestration should stay in a band comparable
  to today's 4–8 at frontier context windows (10M+ tokens) if the
  interface regime is unchanged, and move to a higher band where
  sub-agent communication is formalized.
- Contexts with comparable capacity, coordination requirements and
  projection regime should saturate in comparable bands, with all
  three measured independently of the saturation.
- Varying one of capacity, per-coordinatee state and interface
  formality with the others fixed should move sustainable span in
  the direction the constraint gives.

## Revision note, 2026-12-21

A consistency pass against the committed experiment record changed
the following in `paper.md`. The aggregate verdict now states both
counts: 5/13 by the evaluation script, and 8/16 under the
registration text's 16-evaluation count. The effective-rank contrast
is described as a middle layer against the final layer, with the
third-mean figures alongside. Participation-ratio middle/late is
2.7–4×. The near-term orchestration test band is [4, 10]. K_max for
B ≈ 15–25 bits is 5–8. Table 1's OR-team row no longer cites an
air-traffic-control review and still needs a source. The experiment
record itself (registration, addenda, reports, configs) is unchanged.

## Revision note, 2026-12-22

The paper is retitled (formerly *Capacity-Allocation Predicts a
Coordination Ceiling at k ≈ 7 ± 2*) and its central conjecture is
replaced. The universal numerical ceiling is withdrawn: the claim is
now the structure of the capacity constraint and its response to
interface formality, with saturation bands that depend on
substrate, task and representation. The cluster near 4–10 stays as
an empirical finding, and Table 1 records the kind of evidence
behind each row (the mixture-of-experts row is a design choice, not
an observed saturation). Section 2.4's K log₂(K) argument is stated
as conditional on an addressed representation; a positional one
removes the identity term. A general form k_max(s, t, π) is added,
with equation (1) as its linear-cost case, and a controlled-variation
experiment is added to future work.
