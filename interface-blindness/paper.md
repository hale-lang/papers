---
title: "The Interface Cannot See the Substrate"
subtitle: "Information-theoretic blindness and leakage in capacity-bounded recursive hypergraphs"
author: Riley Rook
date: "Draft v0.2 — November 2026"
---

**Abstract.** A capacity-bounded recursive hypergraph is a tower of loci,
each holding internal content under a finite capacity and exposing to its
parent only an interface carried by the depth edge. The program that studies
these objects states two invariants, I1 (the form is portable across
substrates) and I2 (parameters are substrate-local), and a universality
theorem T3 (cross-depth couplings factor through the exposed interface). This
note reads three of its statements, and one of its structures, through
information theory, under a stated mapping. (1) The program's span bound,
k_max = B / [(1−φ)c + φσ], is a time-sharing achievability theorem of
rate–distortion theory: c and σ are two points on one source's
rate–distortion curve, φ a position on the chord between them, and the bound
the span reachable by separate per-child coding over that two-point menu; it
is a lower bound on the rate–distortion-optimal span at interior φ. (2) T3 is
a Markov statement: the parent's information about the joint content of the
children it reads is bounded by the entropy of their exposed interfaces, by
the data-processing inequality. (3) Hence a readout computed through the form
depends on the substrate only through the values of its parameters: form
invariance is a property of the form, and every bit of substrate information
in such a readout is in its arguments, which is I1 and I2 read literally.
(4) A chain of depth edges describing one source is a cascade of
descriptions, and Equitz and Cover proved that two stages can both be
rate–distortion optimal if and only if their optimal test channels are
Markov-compatible, with an explicit counterexample; so *if* the program's
per-depth stability tuple is read as rate–distortion optimality (an added
assumption; the program's own Corollary 3.4 already shows the unconditional
form is not derivable) *and* zero refinement loss is demanded, the
combination fails at non-refinable source–distortion pairs. Equitz and Cover
also proved every finite-alphabet source with Hamming distortion successively
refinable, which is the program's own typed-alphabet model, so the condition
cannot bind there; where it binds is a property of the substrate's
distortion, and it is the one measurable leak. A fixed-cost horizon count
closes the list, and a leakage ledger records where the interface does see
the substrate. **This is a reading of the program's invariants, not a
refutation; it retracts nothing. No claim about any substrate is made.**
Everything classical is cited as such.

## 0. Status, what is ours, and what is not claimed

Draft v0.2, not submitted. v0.1 (same day) was reviewed by two agents, a
mathematics review returning 7 BLOCKER / 8 DENT / 11 NOTE and a methodology
review returning 4 / 13 / 9; every item is folded here, and the withdrawn
claims are listed in §10. Sibling in register to *The Tangent Space Cannot
See the Discriminant* and *The Prime Torus Cannot See the Critical Line* in
this repository: blindness statements, a leakage ledger, an explicit "no
claim" clause.

| result | status |
|---|---|
| Theorem 1 | mapping and derivation same-author; classified blind twice in the originating program (second read a confirmation after a math-review fold); math-reviewed there; N+1 on the *form* of the bound only |
| Theorem 2 | N=1; unwinding of T3's definitions against the data-processing inequality; corrected after review (joint-content hypothesis) |
| Theorem 3 | N=1; definitional, both directions proved |
| Theorem 4 | N=1; transfer of Equitz–Cover's two-stage theorem to a two-edge cascade; multi-stage case stated, not proved |
| Proposition 5 | N=1; a counting bound; the water-filling statement is standard, the hop-to-component mapping is ours |

Ours: the mapping of §1 (from the originating program), the reading of T3 as
a Markov statement, the form/parameter restatement of Theorem 3, the cascade
transfer of Theorem 4 and its substrate-indexing by distortion type, the
ledger. Not ours: every theorem of information theory used.

Not claimed: any result about a particular substrate; any new theorem of
information theory; that the recursive hypergraph *is* rate–distortion
theory. The claim is that two of its invariant statements, the span bound
and T3, admit exact information-theoretic readings under a stated mapping,
and that under those readings the form is blind to the substrates it is
portable across, with the leaks listed.

## 1. The object and the mapping

The minimum of the program's vocabulary needed here; the full generator is in
the framework paper in this repository [@rook2026framework] and the formal
working draft [@rook2026ahgr].

A **tower** is a rooted tree of **loci**. A locus Σ has **internal content**
P(Σ), a **capacity** K(Σ), and **children**. The edge from a child to its
parent is a **depth edge** carrying an **exposed interface** E(child), the
only data the parent reads (the *exposed-interface assumption*); lateral
composition at the parent operates only on exposed data (*E-closure*)
[@rook2026ahgr]. A **cross-depth coupling** is a function g the parent
evaluates on children. An **internal automorphism** of a child is a bijection
ρ of P(child) with E ∘ ρ = E. The **span** of a locus is the number of
children it sustains under its capacity.

The program's invariants, verbatim [@rook2026ahgr]: "I1 form: portable across
deployment substrates"; "I2 params: substrate-local"; "I3 pyramid: ∀ d ∈
depths(Σ-tree), ∃ stability-tuple_d". I3 asserts the *existence* of a stable
set at each depth, not an optimum; its Corollary 3.4 shows that "I3 as stated
in the generator (unconditional ∀d ∃ tuple) is not derivable; what is
derivable is I3 restricted to the named class" of displacement metrics and
arrival laws. T3 states that every cross-depth coupling factors through E and
is invariant under internal automorphisms.

The span bound, from the framework paper [@rook2026framework]:

$$ k_{\max} \;=\; \frac{B}{(1-\varphi)\,c + \varphi\,\sigma}, \tag{1} $$

B the locus capacity, c the full per-child cost, σ the summary cost under a
formal interface, φ ∈ [0,1] the interface formality.

**The mapping.** Each child i carries a state X_i, a block of n symbols from
a memoryless source; the parent holds a representation Z_i and reconstructs
X̂_i; the parent's capacity is a hard sum-rate budget Σ_i R_i ≤ B;
coordination with child i is stable if E d(X_i, X̂_i) ≤ D_i for a per-letter
additive distortion d. R(D) = min I(X; X̂) over test channels meeting the
distortion [@shannon1959] is non-increasing and convex, and R(0) = H(X) for a
discrete source when d(x, x̂) = 0 iff x̂ = x [@coverthomas2006]. Then B is the
sum-rate budget; c = n·R(D₀), the rate at the open interface's native
resolution (D₀ = 0 for a discrete child state, D₀ > 0 for a continuous one);
σ = n·R(D_f), the rate at the tolerated distortion of a summary, D₀ < D_f <
D_max; φ is a time-sharing fraction, the share of the block coded at the
(R(D_f), D_f) point. Who sets what: B and the source are substrate; D_f is the
designer's tolerance; n and D₀ are the analyst's symbolization and
resolution, i.e. instrumentation, and the ledger (§7) marks them so.

## 2. Theorem 1 — the span bound is time-sharing achievability

**Hypotheses** (the derivation's list, verbatim in substance): memoryless or
stationary ergodic sources; per-letter additive distortion with an average
criterion; bounded distortion or the Gaussian case; asymptotic blocklength,
so every rate is R + ε and B scales with n; exchangeable children (same R(·),
D₀, D_f, n); separate coding per child with no cross-child correlation
exploited and no decoder side information; integer span k = ⌊B/r⌋; a
tolerance D_i ≥ d(φ) so that the achieved span counts as stable.

**Theorem 1.** Under these hypotheses the span

$$ k(\varphi) \;=\; \frac{B}{(1-\varphi)\,n R(D_0) + \varphi\, n R(D_f)} $$

is achievable for every φ ∈ [0,1], with achieved distortion
d(φ) = (1−φ)D₀ + φD_f. Equation (1) is therefore an achievability theorem of
rate–distortion theory, with limits k(0) = B/nR(D₀) and k(1) = B/nR(D_f).

*Proof.* Time-sharing: rate and distortion are both linear in the fraction φ
of the block coded at the second operating point; rational φ, then closure
[@coverthomas2006]. ∎

**Not tight.** By convexity R(d(φ)) ≤ (1−φ)R(D₀) + φR(D_f), strictly where R
is not affine on [D₀, D_f]; a locus using the curve point at d(φ) achieves
k_curve = B/nR(d(φ)) ≥ k(φ). Equation (1) is a lower bound on the
rate–distortion-optimal span at interior φ, with equality at the endpoints.
Gaussian illustration with n = 1 and B = 100 bits per symbol, D₀ = 0.01,
D_f = 0.25, unit variance: k(½) = 46.3 against k_curve = 68.0.

**What φ is not.** It is not the weight β of a β-weighted rate–distortion
objective of the kind the variational-autoencoder literature uses
[@alemi2018; β-VAE: @higgins2017, not retrieved]: β is a slope on the curve,
φ a position on a chord; under a hard tolerance φ is a bijection with the
tolerated distortion, a tolerance coordinate rather than a price. The
resemblance noted in the originating program on reading an exposition of the
evidence lower bound [@chen2026, §3.2] is real at the level of "rate paid per
child" and no deeper: the ELBO is the k = 1 soft-budget case, (1) the
sum-rate allocation case.

**Record.** The question, classes and protocol were pre-registered in the
originating program; the derivation was written after the lock and
math-reviewed; two fresh readers classified it blind as "SHAPE / core-exact"
(the bound and its limits are theorems under the mapping; the program's
bimodality result is not; the residual lists are non-empty both ways). The
residuals are ledger rows 4 and 5.

## 3. Theorem 2 — T3 is a Markov statement

Let X be the **joint** internal content of all the children a parent reads,
and E(X) the tuple of their exposed interfaces, finite-valued. (The joint
variable is needed: with correlated siblings and a per-child E, a parent
statistic built from two interfaces can carry more than one child's
interface entropy about that child; taking X joint, or assuming the exogenous
streams independent across loci as the program's model does
[@rook2026ahgr], removes this.)

**Theorem 2.** Under the exposed-interface assumption and E-closure, T3(a)
(every coupling g factors through E) and T3(b) (g is invariant under every
internal automorphism) are equivalent: the orbits of the internal
automorphisms are exactly the fibers of E, so both say H(g(X) | E(X)) = 0.
Hence X → E(X) → g(X) is a Markov chain, and by the data-processing
inequality

$$ I(X; g(X)) \;\le\; I(X; E(X)) \;=\; H(E(X)). $$

More generally, for any parent statistic Y, I(E(X); Y) ≤ I(X; Y) with
equality if and only if X → E(X) → Y. T3(c), that a coupling depending on
unexposed content is a modeling error, is the program's typing rule I4 and
has no information-theoretic content beyond "not a function of E(X)".

*Proof.* Data-processing inequality [@coverthomas2006]; the orbit claim is
immediate from the definition of internal automorphism (any transposition
within a fiber of E is one). ∎

**What this adds.** The program states T3 as "an unwinding of definitions"
whose content lies in what the interface exposes [@rook2026ahgr]. Theorem 2
makes the content quantitative: the depth edge has a rate, the parent's
knowledge of the children is bounded by it, and a universal coupling is one
that depends on no more than the exposed rate.

## 4. Theorem 3 — form, parameter values, and what carries substrate information

Split the interface layer into **form** and **parameter values**. The form is
the tower shape together with the maps: the type of each exposure map E, the
functional that sends rate–distortion data to a span (Theorem 1), the bound
of Theorem 2, the count of Proposition 5. The parameter values are the
arguments those maps take at a substrate: B, c, σ, φ, D₀, D_f, n and the
source law behind R(·). This is I1 (form) and I2 (parameter values) read
literally. Call a **readout** any quantity computed at a locus.

**Theorem 3.** A readout is a uniform function of the form with parameter
values as arguments if and only if its dependence on the substrate enters
only through the values of those arguments.

*Proof.* (⇒) A function of the form and the arguments takes the same value on
any two substrates presenting the same argument values. (⇐) If a readout r
depends on the substrate only through the argument values ι(s), define
ĝ(ι) := r(s) for any s with ι(s) = ι; ĝ is well defined and r = ĝ ∘ ι. ∎

**Consequences, stated carefully.** Form invariance (I1) is a property of
the form: the same function is evaluated at every substrate where Theorem 1's
hypotheses hold. The substrate information in a readout computed through the
form is therefore located entirely in its argument values (I2), and in the
fact that the hypotheses hold there (ledger row 1). A cross-substrate
recovery of (1) is evidence through its parameter values and through the
substrate meeting the hypotheses; Theorem 3 removes only the form-level
part, the recovery of the equation as such, from the evidential account.
The program's discipline note that same-author fit "carries ZERO evidential
weight" rests on author correlation [@rook2026triangulation]; Theorem 3
supplies a second and different reason for a related statement: fit of the
form is guaranteed wherever its hypotheses hold.

## 5. Theorem 4 — cascades of descriptions and successive refinability

A chain of depth edges that all describe one source X under one distortion
d is a cascade: the parent holds a fine description of X at distortion D₂,
the grandparent a coarser one at D₁ ≥ D₂ computed from the parent's
(cascade source coding, named in Equitz–Cover as their reference to
Yamamoto [@yamamoto1981, not retrieved]). By T3 the chain X → X̂₂ → X̂₁ is
Markov by construction. The question is whether both edges can run at their
rate–distortion optima, R(D₂) and R(D₁).

Equitz and Cover [@equitzcover1991], abstract, verbatim: "It is shown that a
rate distortion problem is successively refinable if and only if the
individual solutions of the rate distortion problems can be written as a
Markov chain. This implies in particular that tree structured descriptions
are optimal if and only if the rate distortion problem is successively
refinable. Successive refinement is shown to be possible for all finite
alphabet signals with Hamming distortion, for Gaussian signals with
squared-error distortion, and for Laplacian signals with absolute-error
distortion. However, a simple counterexample with absolute error distortion
and a symmetric source distribution shows that successive refinement is not
always achievable." Their Theorem 2: successive refinement with D₁ ≥ D₂ is
achievable if and only if there is a conditional distribution p(x̂₁, x̂₂ | x)
meeting both distortions with I(X; X̂₁) = R(D₁), I(X; X̂₂) = R(D₂), and
p(x̂₁, x̂₂ | x) = p(x̂₂ | x) p(x̂₁ | x̂₂), i.e. X → X̂₂ → X̂₁.

**Theorem 4 (two stages).** Under hypothesis (iii), that both edges describe
the same X under the same d with the coarser description computed from the
finer, both edges of the cascade can be rate–distortion optimal if and only
if the optimal test channels for D₁ and D₂ can be chosen Markov-compatible as
in Equitz–Cover's Theorem 2. Define the **refinement loss**
L := min{ R : (R(D₁), R) achievable } − R(D₂) ≥ 0. L = 0 iff the pair is
successively refinable; for finite alphabets the achievable region is closed,
so L > 0 where it is not.

*Proof sketch.* The cascade and embedded-prefix formulations coincide at the
no-excess-rate corner: forwarding the coarse index gives sufficiency, and
Equitz–Cover's chain-rule argument (their eqs. (23)–(29)) gives necessity;
this reduction is standard and is stated here, not re-proved. The
multi-stage extension requires one joint chain X → X̂_L → … → X̂₁ with every
marginal optimal; pairwise compatibility at each edge is necessary and is
sufficient when the intermediate test channels are unique; the general
characterization is Rimoldi's [@rimoldi1994], not retrieved in full here. ∎

**The counterexample, correctly indexed.** Three symbols with probabilities
((1−p)/2, p, (1−p)/2), absolute-error distortion, and in the sketched
instance p < 3 − 2√2. For D₂ in the region where the optimal reproduction
uses only the two outer symbols and D₁ in the high-distortion three-symbol
region, the *fine* description X̂₂ "has only two states", so the coarse
conditional p(x | x̂₁) cannot be written through it and the two optima are
not Markov-compatible [@equitzcover1991, §IV]; their Theorem 3 states the
failure for this source class more generally.

**Where the condition binds, and where it cannot.** Refinability is a
property of the pair (source, distortion), i.e. of the substrate. By
Equitz–Cover every finite-alphabet source under Hamming distortion is
successively refinable. The program's own formal model has a finite type
alphabet with children recorded by type [@rook2026ahgr], for which Hamming is
the natural distortion, so Theorem 4's condition cannot bind inside that
model; it is a result *for* the typed-edge substrates the program builds on.
It can bind at substrates whose child states carry an ordered or metric
distortion, which is where the program's physical and continuous
operationalizations live.

**What this does and does not say about the program's invariants.** I3
asserts existence of a per-depth stable set, and its unconditional form is
already shown not derivable [@rook2026ahgr, Cor. 3.4]. Read I3's stability
tuple as rate–distortion optimality of that depth's interface, an *added
assumption*. Then: I1 together with that reading and with a demand for zero
refinement loss fails at non-refinable pairs. With nonzero loss permitted,
I1 and the reading are compatible, and on this reading the loss is one
contribution to the residual term of the program's cross-depth cost,
c(d, observer) = log₂ k_max + h_task + residual(Δd) [@rook2026acframework];
the originating derivation record typed that residual as "not RD content" and
this reading extends, not replaces, that typing. Nothing here retracts a
statement of paper 6 or the framework paper.

## 6. Proposition 5 — the horizon count

A locus with budget B views its neighbourhood by hops, w^k nodes at hop k
including itself at hop 0, each costing at least c_min to represent.

**Proposition 5.** The deepest hop fully representable is

$$ r \;=\; \big\lfloor \log_w\!\big(1 + (w-1)\,B/c_{\min}\big) \big\rfloor - 1
\;\approx\; \log_w (B/c_{\min}) \quad (B/c_{\min} \gg 1). $$

*Proof.* Σ_{k=0}^{r} w^k = (w^{r+1} − 1)/(w − 1) ≤ B/c_min. ∎

**Water-filling, in its standard form, and the hop mapping that is ours.**
For independent Gaussian components of variances σ_k² under squared error,
the optimal allocation is R_k = ½ log₂(σ_k²/λ)⁺ with λ the common distortion
level fixed by Σ_k R_k = B; components with σ_k² ≤ λ receive no rate
[@coverthomas2006]. Reading hops as components and relevance as variance is
this note's mapping; under it, the horizon is the first hop whose relevance
falls below λ, and λ depends on B as well as on the relevance profile. The
v0.1 claims that the optimal width equals the doubling constant of the
environment and the optimal depth its correlation length were withdrawn after
review: a w^k neighbourhood has no finite doubling constant, and for an
exponential relevance profile ρ₀e^{−k/ξ} the cutoff is ξ·ln(ρ₀/λ), which
grows with the budget at fixed ξ.

**Cognates.** Hierarchical routing with full detail nearby and aggregated
clusters far away [@kleinrockkamoun1977]; compact routing's stretch–space
tradeoff [@thorupzwick2001]; the over-squashing of exponentially growing
receptive fields into fixed-width vectors in graph neural networks
[@alonyahav2021], located at negatively curved edges by [@topping2022].

## 7. The leakage ledger — where the interface does see the substrate

Each row is a quantity whose substrate dependence does not sit in the form.

| leak | where | status |
|---|---|---|
| whether the hypotheses hold at all | Theorem 1's list; the exposed-interface assumption and E-closure; the program's substrate-facing falsifier for T3 [@rook2026ahgr, §5.4] | the largest leak; what makes a cross-substrate recovery informative |
| the parameter values B, c, σ, φ, D₀, D_f, n | arguments of the form (I2) | measured per substrate, except n and D₀, which are analyst-set instrumentation; B/nR(D₀) is invariant under re-blocking only if B scales with n |
| the open-interface ceiling k̄ ≈ 7 ± 2 | reported empirically [@rook2026convergence]; = B/nR(D₀) under Theorem 1's mapping | a ratio of substrate-local quantities whose cross-substrate constancy is an empirical report; the framework paper calls it "a calibration, not a derivation" [@rook2026framework]; the originating derivation placed it outside the mapping; no theorem here implies or denies it |
| the formalization implementation cost | the program's bimodality argument | no rate–distortion counterpart (Theorem 1's residual) |
| the distortion axis D, λ, d(·,·) | absent from the program's tuple | rate–distortion content the program is silent about (Theorem 1's residual, other direction) |
| the refinement loss L_d | one contribution to the residual term, on this reading | zero iff the pair at that depth is successively refinable |
| refinability | a property of (source, distortion) | Hamming on a finite alphabet: refinable (the program's typed model); ordered or metric distortions: substrate-dependent; the declared test (§8) |
| the horizon count r | Proposition 5 | a readout of budget and branching |

The program's own rung-ladder evaluation reached a compatible reading from
the other side, same-author and at N = 1 [@rook2026rungladder]: "'Structure +
anchors' is fruitful exactly where (iii) becomes measurable — which is a
measurement programme on B, c, σ, φ at some locus, not a derivation."

## 8. The declared test (to be pre-registered)

Theorem 4's substrate fact is measurable where the program has instruments.
The convergence paper in this repository probes four open-weight
transformers layer by layer [@rook2026convergence]. A layer stack is Markov
by construction, so the question is not Markovity but whether each layer's
representation is rate–distortion optimal for a fixed target, and whether the
stack is successively refinable for it. Minimum-description-length probing
gives a code length per layer for a fixed target, which is a proxy for, not
equal to, the representation's R(D). Before any run the following are to be
locked: the target family and a demonstration that the verdict is invariant
over it or a per-target report; a shuffle-null for every code-length norm;
component-level resolvability for any difference of estimators; and the
typing of layer index as tower depth, which is itself a claim. Nothing in
this note depends on the outcome.

## 9. What this does not claim

No new theorem of information theory. No statement about any substrate's
physics, cognition or software beyond the typing. No claim that the
recursive hypergraph reduces to rate–distortion theory: the ledger lists what
does not. No evaluation of the program's substrate-specific papers, which
this note neither supports nor undermines; it relocates where their
evidence lives, in their parameter values and in their hypotheses holding.
No bearing on any dimensionful anchor elsewhere in the program; under ledger
row 2 a parameter-value readout is exactly where evidence sits.

## 10. Withdrawn from v0.1 after review

- "Universality is blindness" as the claim that any interface-computable
  readout is substrate-free: false for B/nR(D₀); replaced by the
  form/parameter split of Theorem 3.
- Theorem 2 with a per-child Markov chain: fails for correlated siblings;
  replaced by the joint-content statement.
- T3(b) as the equality case of data processing: under the stated
  definition (a) and (b) are equivalent.
- The no-go "I1 and I3 cannot both hold unconditionally": I3 misquoted as an
  optimum; the loss branch is compatible with both; replaced by the
  conditional statement of §5.
- The counterexample's bottleneck attributed to the coarse description: it is
  the fine one.
- The residual term "is" the refinement loss: "contains, on this reading".
- Optimal width = doubling constant, optimal depth = correlation length:
  unsupported; withdrawn.
- "Would have recovered it at any five substrates" and "their evidential
  content is in the parameter values, not in the recovery": overclaims about
  substrates; replaced by §4's statement.

## References
