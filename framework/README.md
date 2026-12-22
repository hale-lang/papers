# Framework Paper

*A Capacity-Allocation Framework for Coordinated Systems*

**Status:** v0 draft, 2026-05-16; revised 2026-12-21 (see the revision note below)
**Length:** long-form; unconstrained
**Target:** arXiv preprint, or journal (*Behavioral and Brain
Sciences* / *Cognitive Systems Research* / *Journal of Artificial
Intelligence Research* / similar)

## Contents

- `paper.md` — the paper
- `references.bib` — BibTeX references

## Single claim

The capacity-allocation bound `k_max = B / [(1−φ)c + φσ]`
generalizes to a structured framework: a three-mechanism taxonomy
distinguishing scaling regimes, a projection-class taxonomy
sub-dividing mechanism-3 by per-coordinatee state dimensionality,
a per-direction multi-channel generalization with a
φ-bimodality theorem, a cross-depth propagation form coupling
neighboring tower depths, an architectural lever raising φ to
replace c with σ, and a 20-row cross-mechanism table across
chemistry, biology, neural systems, software, distributed
systems, multi-agent AI, organizational management, macro policy,
and modern ML architectures.

## Relationship to the convergence paper

The convergence paper makes a narrow claim (span is bounded by
capacity and interface cost, with saturation bands that depend on
substrate, task and representation) and reports an observed
cluster near k ∈ [4, 10] for open-interface coordinators with
rich-state coordinatees across eight substrates, with an
own-collected probing experiment. This paper
develops the structural framework that organizes the convergence:
the three-mechanism taxonomy, the projection-class extensions
(P_3-chunked at 10–30, P_3-recognition at 100–500), the
per-direction generalization, and the cross-depth propagation
form. The two papers are decoupled: the convergence paper stands
alone with the empirical core; the framework paper stands alone
with the structural extensions.

## Revision note, 2026-12-21

A consistency pass changed the following in `paper.md`: §6.3's B/h
ratio for the P_3-rich band (4–10) and the budget the recognition
band requires (roughly 660–4,500 bits); Dunbar's 150 and 500 rings
are recognition-class throughout; band edges unified at 4–10 and
10–30; the bimodality theorem's tie case; the table counted as 20
rows; §8.2 reconciled with L4; gossip removed from the linear-scaling
consensus lists; the cross-reference to the convergence paper's §2.4.
The reference list now prints `references.bib` in full.

## Revision note, 2026-12-22

Follows the convergence paper's revision: "substrate-invariant
ceilings" are now class-typical saturation bands, the K log₂(K)
argument of §5.4 is stated with its representation assumption, and
references to the companion paper's claim use its current form.
