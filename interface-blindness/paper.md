---
title: "The Interface Cannot See the Substrate"
subtitle: "Information-theoretic blindness and leakage in capacity-bounded recursive hypergraphs"
author: Riley Rook
date: "Draft v0.1 — November 2026"
---

**Abstract.** A capacity-bounded recursive hypergraph is a tower of loci,
each holding internal content under a finite capacity and exposing to its
parent only an interface carried by the depth edge. The program that studies
these objects has treated the invariance of their *form* across substrates
as a claim about the substrates. This note proves that it is a claim about
the interface, and that the interface is information-theoretically blind.
Four statements, one of them a no-go. (1) The program's span bound,
k_max = B / [(1−φ)c + φσ], is a time-sharing achievability theorem of
rate–distortion theory: c and σ are two points on one source's
rate–distortion curve, φ is a position on the chord between them, and the
bound is the span reachable by separate per-child coding over that two-point
menu. (2) The program's universality theorem for cross-depth couplings
(couplings factor through the exposed interface) is the data-processing
inequality: the parent's information about a child's internal content is
bounded by the information carried across the depth edge, and invariance
under internal automorphisms is the Markov statement. (3) Hence every readout
computable from the interface alone is substrate-independent *because* it is
substrate-free: form invariance holds for exactly the part of the structure
that carries no information about what it is invariant over. (4) A tower of
nested interfaces is a successive-refinement code, and Equitz and Cover
proved that successive refinement is optimal if and only if the individual
rate–distortion solutions form a Markov chain, with an explicit
counterexample; so the program's two invariants, form-invariance and a
per-depth stability optimum, cannot both hold unconditionally, and the
residual term in its cross-depth cost is the refinement loss. A fifth
statement locates the depth horizon of a bounded node at the water level of
reverse water-filling and reads the node's optimal frame as a measurement of
its environment. A leakage ledger lists where the interface *does* see the
substrate: in parameter values, in the ceiling, in the per-depth refinement
loss, and in refinability itself, which is the one pre-registrable test.
**This note makes no claim that the recursive hypergraph is or is not
information theory; it claims only that its invariant part is.** Everything
classical is cited as such.

## 0. Status, scope, and what is not claimed

Draft v0.1, not submitted. Sibling in register to *The Tangent Space Cannot
See the Discriminant* and *The Prime Torus Cannot See the Critical Line* in
this repository: blindness statements, a leakage ledger, no claim of progress
on the substrate questions the hypergraph was built to address. Statement (1)
was verified in the originating program by two independent blind
classifications of a pre-registered derivation; statements (2), (3) and (5)
are unwindings of standard theorems against the program's definitions;
statement (4) is a transfer of Equitz–Cover to the tower, and its
per-substrate instance is the pre-registered test of §8. Everything here is
same-author and, except (1), same-session; see `RETRIEVAL.md` for what was
read.

Not claimed: any result about a particular substrate (physics, cognition,
software, language); any new theorem in information theory; that the
recursive hypergraph *is* rate–distortion theory. The claim is narrower and
sharper: its invariant layer is, and that layer is empty of substrate
content by the same theorems that make it invariant.

## 1. The object

We use the minimum of the program's vocabulary needed to state the results;
the full generator is in the framework paper in this repository
[@rook2026framework] and the formal draft [@rook2026ahgr].

A **tower** is a rooted tree of **loci**. A locus Σ has **internal content**
P(Σ), a **capacity** K(Σ), and a set of **children**. The edge from a child
to its parent is a **depth edge** and carries an **exposed interface**
E(child): the only data the parent can read. The **exposed-interface
assumption** is that the depth edge carries E and nothing else. A
**cross-depth coupling** is any function g the parent evaluates on a child.
An **internal automorphism** of a child is a bijection ρ of P(child) with
E ∘ ρ = E. The **span** of a locus is the number of children it sustains
under its capacity.

The program's two invariants relevant here are **I1**, the form is invariant
across substrates while parameters are substrate-local, and **I3**, each
depth has a stability optimum (a "pyramid"). Its universality theorem **T3**
states that every cross-depth coupling factors through E and is invariant
under internal automorphisms [@rook2026ahgr]. Its span bound, from the
framework paper, is

$$ k_{\max} \;=\; \frac{B}{(1-\varphi)\,c + \varphi\,\sigma}, \tag{1} $$

with B the locus capacity, c the full per-child cost, σ the summary cost
under a formal interface, and φ ∈ [0,1] the interface formality
[@rook2026framework].

Information-theoretic reading. Let each child i carry a state X_i, a block
of n symbols from a memoryless source, and let the parent hold a
representation Z_i from which it reconstructs X̂_i. The parent's capacity is
a hard sum-rate budget Σ_i R_i ≤ B. Coordination with child i is stable if
E d(X_i, X̂_i) ≤ D_i for a per-letter additive distortion d. The
rate–distortion function R(D) = min I(X; X̂) over test channels meeting the
distortion is non-increasing and convex [@shannon1959; @coverthomas2006].

## 2. Theorem 1 — the span bound is time-sharing achievability

**Mapping.** B is the sum-rate budget. c = n·R(D₀), the rate at the open
interface's native resolution (R(0) = H(X) for a discrete child state;
D₀ > 0 for a continuous one). σ = n·R(D_f), the rate at the tolerated
distortion of a summary, D₀ < D_f < D_max. φ is a time-sharing fraction: the
fraction of the child's block coded at the (R(D_f), D_f) operating point, the
rest at (R(D₀), D₀).

**Theorem 1.** Under memoryless sources, per-letter additive distortion with
an average criterion, asymptotic blocklength, exchangeable children (same
R(·), D₀, D_f, n), and separate coding per child, the span

$$ k(\varphi) \;=\; \frac{B}{(1-\varphi)\,n R(D_0) + \varphi\, n R(D_f)} $$

is achievable for every φ ∈ [0,1], with achieved distortion
d(φ) = (1−φ)D₀ + φD_f. Equation (1) is therefore an achievability theorem of
rate–distortion theory, and its two limits are the endpoints k(0) = B/nR(D₀)
and k(1) = B/nR(D_f).

*Proof.* Time-sharing: both rate and distortion are linear in the fraction φ
of the block coded at the second operating point; rational φ, then closure
[@coverthomas2006]. ∎

**Not tight.** By convexity, R(d(φ)) ≤ (1−φ)R(D₀) + φR(D_f), strictly where
R is not affine on [D₀, D_f]. A locus using the curve point at distortion
d(φ) achieves k_curve = B / nR(d(φ)) ≥ k(φ). Equation (1) is a *lower* bound
on the rate–distortion-optimal span at interior φ, with equality at the
endpoints. (Gaussian illustration: D₀ = 0.01, D_f = 0.25, unit variance,
B = 100 bits: k(½) = 46.3 against k_curve = 68.0.)

**What φ is not.** It is not the Lagrange multiplier β of the β-VAE
objective D + βR [@alemi2018]; β is a slope on the curve, φ a position on a
chord, and under a hard tolerance φ is a bijection with the tolerated
distortion, a tolerance coordinate rather than a price. The resemblance
between (1) and the evidence lower bound noted in the originating program
[@chen2026] is real at the level of "rate paid per child" and no deeper: the
ELBO is the k = 1 soft-budget case; (1) is the sum-rate allocation case.

**Record.** This theorem was pre-registered and its classification assigned
blind, twice, in the originating program (class "SHAPE / core-exact": the
bound and its limits are theorems under the mapping, the program's
bimodality result is not, and the residual lists are non-empty both ways).
The residual is the first entry of the leakage ledger (§7).

## 3. Theorem 2 — T3 is data processing

Read the exposure map as a channel: the parent observes E(X) where X is the
child's internal content, and any coupling the parent evaluates is a function
of its observation, g = ĝ(E(X)). Let Y be any random variable the parent
forms from children. Then X → E(X) → Y is a Markov chain.

**Theorem 2.** For every cross-depth coupling and every parent statistic Y,

$$ I(X; Y) \;\le\; I(X; E(X)) \;\le\; H(E(X)), $$

and I(X; Y) = I(E(X); Y) whenever Y is a function of E(X) alone. T3(a) (the
coupling factors through E) is the Markov statement; T3(b) (invariance under
internal automorphisms) is the statement that the first inequality is an
equality for the automorphism-orbit variable; T3(c) (a coupling depending on
unexposed content is a modeling error) is the statement that such a coupling
is not a function of E(X) and so is not computable at the parent.

*Proof.* The data-processing inequality [@coverthomas2006]. ∎

**What this adds.** The program states T3 as an unwinding of its definitions
and says the content lies in *what the interface exposes* [@rook2026ahgr].
Theorem 2 makes that content quantitative. The depth edge has a rate, the
parent's knowledge of the child is bounded by it, and universality of a
coupling is exactly the statement that the coupling depends on no more than
the exposed rate.

## 4. Theorem 3 — universality is blindness

Fix the interface layer: the collection of exposed interfaces E(Σ) over the
tower, the capacities K(Σ), and the rate–distortion data (R(·), D₀, D_f, n)
of each child as seen from its parent. Call a **readout** any quantity
computed at a locus. Say a readout **factors through the interface layer**
if it is a function of that data alone, and say a readout has **substrate
content** if there exist two substrates with identical interface-layer data
on which the readout differs.

**Theorem 3.** A readout that factors through the interface layer has no
substrate content. Conversely, a readout with substrate content does not
factor through the interface layer. In particular, every statement of the
form "the same equation appears at every substrate" that is proved for a
readout factoring through the interface layer is a theorem about the
interface layer and carries no evidence about any substrate.

*Proof.* Immediate from the definitions: a function of the interface-layer
data takes the same value on any two substrates with the same data. ∎

**Why it is not empty.** The theorem names what I1 is a theorem *about*.
Rate–distortion theory holds for every source; so every readout built from
R(·), B and tolerances, including (1), its limits, Theorem 2's bounds, and
the horizon of §6, holds at every substrate. That is I1. And by Theorem 3 it
is also the proof that those readouts carry no information about which
substrate they hold at. The program's own slogan, "fit is no evidence"
[@rook2026ahgr], is this theorem. The corollary for the program is
operational: the cross-substrate tables that recover (1) at five substrates
would have recovered it at any five, and their evidential content is in the
*parameter values* they report, not in the recovery. Those values are the
leakage (§7).

## 5. Theorem 4 — nested interfaces are successive refinement, and refinability is not universal

A tower exposes interfaces at every depth: the child's content X is summarized
as E₁ = E(X) for the parent, the parent's content is summarized as E₂ for the
grandparent, and so on. Read as codes, this is a **successive-refinement**
description of X: a coarse description at rate R(D₁), refined to a finer one
at total rate R(D₂), D₁ ≥ D₂, where "refined" means the finer description is
an addendum to the coarse one rather than a replacement.

Equitz and Cover characterized exactly when this is free:

> "It is shown that a rate distortion problem is successively refinable if
> and only if the individual solutions of the rate distortion problems can
> be written as a Markov chain. This implies in particular that tree
> structured descriptions are optimal if and only if the rate distortion
> problem is successively refinable. Successive refinement is shown to be
> possible for all finite alphabet signals with Hamming distortion, for
> Gaussian signals with squared-error distortion, and for Laplacian signals
> with absolute-error distortion. However, a simple counterexample with
> absolute error distortion and a symmetric source distribution shows that
> successive refinement is not always achievable." [@equitzcover1991]

Their Theorem 2: successive refinement with distortions D₁ ≥ D₂ is achievable
if and only if there is a conditional distribution p(x̂₁, x̂₂ | x) meeting both
distortions with I(X; X̂₁) = R(D₁), I(X; X̂₂) = R(D₂), and
p(x̂₁, x̂₂ | x) = p(x̂₂ | x) p(x̂₁ | x̂₂), i.e. X → X̂₂ → X̂₁ is a Markov chain.
Their counterexample: a three-symbol source with probabilities
((1−p)/2, p, (1−p)/2), absolute-error distortion, p < 3 − 2√2; for D₂ in the
region where the optimal reproduction uses only the two outer symbols and D₁
in the region where it uses all three, the coarse description "has only two
states, thus preventing p(x | x̂₂) from having the degrees of freedom
necessary" to be a refinement [@equitzcover1991]. Rimoldi characterized the
achievable rate pairs when the Markov condition fails [@rimoldi1994].

**Theorem 4.** Let a tower have interface rates chosen to be rate–distortion
optimal at each depth (the per-depth optimum of I3). Then the tower's
cross-depth description is achievable at the sum of those rates if and only
if the Equitz–Cover Markov condition holds at every depth. Where it fails,
the tower pays a strictly positive **refinement loss** at that depth, and
the program's cross-depth cost decomposition
c(d, observer) = log₂ k_max + h_task + residual(Δd) [@rook2026framework]
carries that loss in its residual term.

*Proof.* Transfer of Equitz–Cover Theorem 2 to a chain of depth edges, each a
successive-refinement stage; the counterexample shows the failure set is
non-empty. ∎

**The no-go.** I1 says the form holds at every substrate. I3 says every
depth has a stability optimum. If the per-depth optimum is read as
rate–distortion optimality of the interface at that depth, then by Theorem 4
the two can hold together only on substrates whose source-and-distortion
pairs are successively refinable, and Equitz–Cover exhibit pairs that are
not. So at least one of the following holds at any given substrate: the
per-depth optima are not rate–distortion optima; or the tower pays
refinement loss; or the form is not invariant there. Which one is a
substrate fact, and it is measurable (§8).

## 6. Proposition 5 — the horizon is the water level

A locus with capacity B that views its neighbourhood by hops has w^k nodes
at hop k. The allocation of bits across hops that minimizes total distortion
under Σ bits ≤ B is reverse water-filling: each hop receives bits in
proportion to its relevance above a common level, and hops whose relevance
falls below the level receive none [@coverthomas2006].

**Proposition 5.** The depth horizon of a bounded locus is the first hop
whose relevance falls below the water level, and under uniform per-node cost
c_min it is

$$ r_{\text{horizon}} \;\approx\; \log_w \frac{B}{c_{\min}} . $$

Width beyond the number of distinct directions at a hop is redundant, and
that number is the doubling constant of the local geometry; depth beyond the
correlation length of the task's relevance receives no bits. A frame tuned
to its budget therefore measures its environment: its width is the doubling
constant, its depth the correlation length.

*Proof.* Reverse water-filling; the horizon is where the level cuts off. ∎

**Cognates.** Hierarchical routing with full detail nearby and aggregated
clusters far away [@kleinrockkamoun1977]; compact routing's stretch–space
tradeoff [@thorupzwick2001]; the over-squashing of exponentially growing
receptive fields into fixed-width vectors in graph neural networks
[@alonyahav2021], located at negatively curved edges by [@topping2022]. In
each the horizon is a budget statement, not a structural one.

## 7. The leakage ledger — where the interface does see the substrate

Blindness theorems are useful only with the complementary ledger of what
leaks. Each entry is a quantity that does *not* factor through the
interface layer and so, by Theorem 3, carries substrate content.

| leak | where it appears | status |
|---|---|---|
| the parameter values B, c, σ, D₀, D_f, n at a locus | every row of the program's cross-substrate tables | measured per substrate; the only evidence those tables contain |
| the open-interface ceiling k̄ at φ = 0 | B / nR(D₀) ≈ 7 ± 2 in coordination substrates [@rook2026framework] | a ratio of two substrate quantities; dimensionless, hence a candidate invariant under re-dimensionalization, not under change of substrate |
| the formalization implementation cost | the program's bimodality argument | has no rate–distortion counterpart (Theorem 1's residual) |
| the distortion axis D, λ, d(·,·) | absent from the program's tuple | rate–distortion content the program is silent about (Theorem 1's residual, other direction) |
| the refinement loss per depth | the residual term of the cross-depth cost | zero iff the Equitz–Cover Markov condition holds at that depth |
| refinability itself | per substrate | the one pre-registrable test (§8) |
| the horizon depth | r_horizon of Proposition 5 | a measurement of the environment's branching and correlation length |

The ledger's reading of the program is the one its own rung-ladder
evaluation reached independently: "structure plus anchors" is a measurement
programme on the parameters, and the structure contributes the instrument,
not the reading.

## 8. The pre-registered test (declared; not yet locked)

Theorem 4's substrate fact is measurable where the program already has
instruments. The convergence paper in this repository probes four open-weight
transformers layer by layer [@rook2026convergence]. Replacing accuracy probes
with minimum-description-length probes turns each layer's representation into
a code length in bits for a fixed target, i.e. a point (R_d, D_d) per depth
for a fixed distortion. The question is whether the layer stack is
successively refinable for that target: whether the per-layer optimal codes
form a Markov chain, or whether later layers pay refinement loss relative to
the coarse ones. Bands, instruments and the shuffle-null for every norm are
to be written before any run, per the program's pre-registration discipline;
this section records only that the test exists and what it would decide.
Outcome "refinable" is consistent with I1 ∧ I3 at that substrate. Outcome
"not refinable" is the first measured instance of the no-go.

## 9. What this does not claim

No new theorem of information theory: Theorems 1, 2 and 5 are standard
results read against the program's definitions, and Theorem 4 transfers a
published theorem to a chain. No statement about any substrate's physics,
cognition or software beyond the typing. No claim that the recursive
hypergraph reduces to rate–distortion theory; the leakage ledger lists what
does not. No evaluation of the program's substrate-specific papers, which
this note neither supports nor undermines; it relocates where their
evidence lives.

## References
