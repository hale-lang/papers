---
title: "The Interface Cannot See the Substrate"
subtitle: "Information-theoretic blindness and leakage in capacity-bounded recursive hypergraphs"
author: Riley Rook
date: "Draft v0.2.1 — November 2026, revised December 2026"
---

**Abstract.** A capacity-bounded recursive hypergraph is a tower of loci,
each holding internal content under a finite capacity and exposing to its
parent only an interface carried by the depth edge. Under a stated mapping
to rate–distortion theory, this note establishes four readings of the
program that studies these objects. (1) Its span bound,
k_max = B / [(1−φ)c + φσ], is a time-sharing achievability theorem: c and σ
are two points on one source's rate–distortion curve, φ is a position on
the chord between them, and the bound is the span reached by separate
per-child coding over that two-point menu, a lower bound on the
rate–distortion-optimal span at interior φ. (2) Its universality theorem
T3, that cross-depth couplings factor through the exposed interface, is a
Markov statement: by the data-processing inequality, the parent's
information about the joint content of the children it reads is at most
the entropy of their exposed interfaces. (3) A readout computed through the
form depends on the substrate only through its parameter values and through
whether the substrate meets the hypotheses, which is the program's
invariants I1 (the form is portable across substrates) and I2 (parameters
are substrate-local) read literally. (4) A chain of depth edges describing
one source is a cascade of descriptions, and by Equitz and Cover's theorem
two stages can both be rate–distortion optimal if and only if their optimal
test channels are Markov-compatible. Reading the program's per-depth
stability condition as rate–distortion optimality therefore fails at
operating points from which refinement is not achievable; the condition's
existence form is unaffected. Every finite-alphabet source under 0–1
distortion is successively refinable, so under that distortion the
condition cannot bind in the program's typed-alphabet model; under other
distortions it can, and where it binds is a property of the substrate. A
fixed-cost horizon count and a ledger of where the interface does see the
substrate complete the note, and §8 declares a test of a within-layer
analogue of the refinability condition. The results hold for memoryless
sources in the asymptotic regime and depend on the mapping; the cascade
result is the two-stage case. They are readings of the program's
statements, not refutations of them, they make no claim about any
particular substrate, and every theorem of information theory used is
classical and cited.

## 0. What is ours, and what is not claimed

Draft v0.2.1, not submitted; the review and revision record is Appendix A.
Sibling in register to *The Tangent Space Cannot See the Discriminant* and
*The Prime Torus Cannot See the Critical Line* in this repository: blindness
statements, a leakage ledger, an explicit "no claim" clause.

Ours: the mapping of §1 (from the originating program), the reading of T3 as
a Markov statement, the form/parameter restatement of Theorem 3, the cascade
transfer of Theorem 4 and its substrate-indexing by distortion type, the
ledger. Not ours: every theorem of information theory used.

Not claimed: any result about a particular substrate; any new theorem of
information theory; that the recursive hypergraph *is* rate–distortion
theory. The claim is that two of its statements, the span bound and T3, admit exact information-theoretic readings under a stated mapping,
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
designer's tolerance; n and D₀ are the analyst's symbolization and resolution, i.e. instrumentation, and the ledger (§7) marks them so; the distortion measure d itself is set by whoever states the task, and the program's generator fixes none (see §5).

## 2. Theorem 1 — the span bound is time-sharing achievability

**Hypotheses** (the derivation's list, restricted here to memoryless
sources): memoryless sources, as in §1; per-letter additive distortion with
an average criterion; bounded distortion or the Gaussian case; asymptotic
blocklength, so every rate is R + ε and the budget scales as B = nb;
exchangeable children (same R(·), D₀, D_f, n); separate coding per child
with no cross-child correlation exploited and no decoder side information; a
tolerance D_i ≥ d(φ) so that the achieved span counts as stable. The
originating derivation also admits stationary ergodic sources. Those need
the block rate–distortion function in place of the single-letter R(D) of §1
and are not treated in this draft.

**Theorem 1.** Under these hypotheses the span

$$ k(\varphi) \;=\; \frac{B}{(1-\varphi)\,n R(D_0) + \varphi\, n R(D_f)} $$

is achievable for every φ ∈ [0,1] in the asymptotic sense: every integer
k < k(φ) is sustained for all sufficiently large n, at distortion
approaching d(φ) = (1−φ)D₀ + φD_f. Equation (1) is therefore an
achievability theorem of rate–distortion theory, with limits
k(0) = B/nR(D₀) and k(1) = B/nR(D_f).

*Proof.* Time-sharing: rate and distortion are both linear in the fraction φ
of the block coded at the second operating point; rational φ, then closure
[@coverthomas2006]. An integer k < k(φ) leaves slack in the budget for the
code's excess rate at large n. ∎

**Asymptotic span and integer span.** k(φ) is a continuous quantity, a ratio
of rates, and is reached only in the limit. Under a hard budget at a fixed
finite blocklength the attainable span is the integer
⌊B / (n(r(φ) + ε_n))⌋, which is at most ⌊k(φ)⌋, where
r(φ) = (1−φ)R(D₀) + φR(D_f) and ε_n > 0 is the excess rate of the code at
that blocklength.

**Not tight.** By convexity R(d(φ)) ≤ (1−φ)R(D₀) + φR(D_f), strictly where R
is not affine on [D₀, D_f]; a locus using the curve point at d(φ) achieves
k_curve = B/nR(d(φ)) ≥ k(φ). Equation (1) is a lower bound on the
rate–distortion-optimal span at interior φ, with equality at the endpoints.
Both spans are asymptotic in the sense above. Gaussian illustration at
B/n = 100 bits per symbol, D₀ = 0.01, D_f = 0.25, unit variance:
k(½) = 46.3 against k_curve = 68.0, that is, integer spans of 46 and 67.

**What φ is not.** It is not the weight β of a β-weighted rate–distortion
objective of the kind the variational-autoencoder literature uses
[@alemi2018; β-VAE: @higgins2017, not retrieved]: β is a slope on the curve,
φ a position on a chord; under a hard tolerance φ is a bijection with the
tolerated distortion, a tolerance coordinate rather than a price. The
resemblance noted in the originating program on reading an exposition of the
evidence lower bound [@chen2026, §3.2] is real at the level of "rate paid per
child" and no deeper: the ELBO is the k = 1 soft-budget case, (1) the
sum-rate allocation case.

**Residuals.** The derivation leaves a residual list in each direction;
they are ledger rows 4 and 5. Its pre-registration and classification record
is in Appendix A.

## 3. Theorem 2 — T3 is a Markov statement

Let X be the **joint** internal content of all the children a parent reads,
and E(X) the tuple of their exposed interfaces, deterministic and finite-valued. (The joint
variable is needed: with correlated siblings and a per-child E, a parent
statistic built from two interfaces can carry more than one child's
interface entropy about that child; taking X joint, or assuming the exogenous streams independent across loci as the program's §2.2 theorem model does [@rook2026ahgr] (that draft's own §6 computational model correlates siblings), removes this.)

**Theorem 2.** T3(a) (g factors through E) and T3(b) (g is invariant under every per-child internal automorphism) are equivalent with no further assumption: the orbits of the per-child automorphisms on ∏ P(Σ_i) are exactly the fibers of the tuple E, so both imply H(g(X) | E(X)) = 0. The exposed-interface assumption and E-closure are what make (a) hold for *every* coupling the parent can form.
Hence X → E(X) → g(X) is a Markov chain, and by the data-processing
inequality

$$ I(X; g(X)) \;\le\; I(X; E(X)) \;=\; H(E(X)). $$

More generally, for any Y jointly distributed with X (a task target, say; for a statistic computed at the parent the equality is automatic), I(E(X); Y) ≤ I(X; Y) with equality if and only if X → E(X) → Y, i.e. iff E(X) is sufficient for Y. T3(c), that a coupling depending on
unexposed content is a modeling error, is the program's typing rule I4 and
has no information-theoretic content beyond "not a function of E(X)".

*Proof.* Data-processing inequality [@coverthomas2006]; the orbit claim: for x, x′ in one fiber of the tuple E, the product of the per-child transpositions x_i ↔ x′_i is a per-child internal automorphism taking x to x′. ∎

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

**Theorem 3.** Let ι(s) be the argument values at substrate s. A readout r can be written r = ĝ ∘ ι for some substrate-independent ĝ if and only if ι(s) = ι(s′) implies r(s) = r(s′). (ĝ need not be one of the named maps of the form; the form supplies the particular ĝ's the program uses.)

*Proof.* (⇒) r = ĝ ∘ ι takes the same value on any two substrates with the same argument values. (⇐) For v in the image of ι set ĝ(v) := r(s) for any s with ι(s) = v, well defined by hypothesis; extend arbitrarily off the image. ∎

**Consequences, stated carefully.** Form invariance (I1) is a property of
the form: the same function is evaluated at every substrate where Theorem 1's
hypotheses hold. The substrate information in a readout computed through the
form is therefore located entirely in its argument values (I2), and in the
fact that the hypotheses hold there (ledger row 1). Equation (1) is *achievable* wherever its hypotheses hold; whether a substrate's observed span sits on it, below it, or above it on the rate–distortion curve is substrate information in its own right (ledger row 1), not a parameter value and not on the hypothesis list. A cross-substrate recovery of (1) is therefore evidence through its parameter values, through the hypotheses holding, and through the substrate attaining the time-sharing span rather than another; what Theorem 3 removes from the evidential account is the *derivation* of (1), which is the same at every substrate, not the observation that a substrate attains it. The program's discipline note that same-author fit "carries ZERO evidential weight" rests on author correlation [@rook2026triangulation] and is a separate matter.

## 5. Theorem 4 — cascades of descriptions and successive refinability

A chain of depth edges that all describe one source X under one distortion
d is a cascade: the parent holds a fine description of X at distortion D₂,
the grandparent a coarser one at D₁ ≥ D₂ computed from the index the parent received (cascade source coding, named in Equitz–Cover as their reference to
Yamamoto [@yamamoto1981, not retrieved]). By T3 the block chain Xⁿ → M₂ → M₁ is Markov by construction; that is not the condition. The question is whether the single-letter *optimal* test channels for D₂ and D₁ can be arranged in a Markov chain X → X̂₂ → X̂₁, so that both edges run at R(D₂) and R(D₁).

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

**Theorem 4 (two stages).** Under the common-source hypothesis, that both edges describe the same X under the same d with the coarser index computed from the finer, both edges of the cascade can be rate–distortion optimal if and only if the optimal test channels for D₁ and D₂ can be chosen Markov-compatible as in Equitz–Cover's Theorem 2. Define the **refinement loss** at the operating point (D₁, D₂) as L := min{ R : (R(D₁), R) in the closure of the successive-refinement region, which equals the cascade region } − R(D₂) ≥ 0, so L ≤ R(D₁). L = 0 iff refinement from D₁ to D₂ is achievable; where it is not, L > 0.

*Proof sketch.* The cascade and embedded-prefix formulations coincide at the no-excess-rate corner. Sufficiency: forward the coarse index. Necessity (cascade converse): nR₂ ≥ H(M₂) ≥ I(Xⁿ; X̂₁ⁿ, X̂₂ⁿ) and nR₁ ≥ I(Xⁿ; X̂₁ⁿ) single-letterize by convexity to some p(x̂₁, x̂₂ | x) with I(X; X̂₁, X̂₂) ≤ R(D₂) and I(X; X̂₁) ≤ R(D₁), and Equitz–Cover's eqs. (23)–(26) then force I(X; X̂₁ | X̂₂) = 0; this is stated, not re-proved, and cascade coding is Yamamoto's [@yamamoto1981, not retrieved]. The multi-stage extension requires one joint chain X → X̂_L → … → X̂₁ with every marginal optimal; pairwise compatibility at each edge is necessary and is sufficient when each intermediate optimal test channel is unique or adjacent certificates share it; the general characterization is Rimoldi's [@rimoldi1994], not retrieved in full here. ∎

**The counterexample, correctly indexed.** Three symbols with probabilities
((1−p)/2, p, (1−p)/2), absolute-error distortion, and in the sketched
instance p < 3 − 2√2. For D₂ in the region where the optimal reproduction
uses only the two outer symbols and D₁ in the high-distortion three-symbol
region, the *fine* description X̂₂ "has only two states", so the coarse
conditional p(x | x̂₁) cannot be written through it and the two optima are
not Markov-compatible [@equitzcover1991, §IV]. Their Theorem 3 characterizes the regime where both reproductions use all three symbols exactly, for every 0 < p < 1: refinable iff (1 + e^{R′(D₁)})(1 + e^{R′(D₂)}) ≤ 2, so failure also occurs there, but only for p < √2 − 1; for larger p the source is refinable at every operating point.

**Where the condition binds, and where it cannot.** Refinability is a property of the source, the distortion measure and the operating point; the generator fixes no distortion, so d must be stated by whoever types a substrate into the form. By Equitz–Cover every i.i.d. finite-alphabet source under 0–1 distortion is successively refinable at every operating point. The program's formal model has a finite type alphabet with children recorded by type [@rook2026ahgr]; under 0–1 distortion on the described type variable, one natural choice, Theorem 4's condition cannot bind there. Configuration-level or count-level distortions (a symmetric-difference or a traversal-count error) are not covered by that result, and the model's locus contents evolve as Markov chains rather than i.i.d., so the safe reading is conditional on the choice of d. Non-0–1 distortions such as |x − x̂| on an ordered alphabet are where the condition is known to bind, which is the class the program's continuous and physical operationalizations fall in.

**What this does and does not say about the program's invariants.** I3
asserts existence of a per-depth stable set, and its unconditional form is
already shown not derivable [@rook2026ahgr, Cor. 3.4]. Read I3's stability
tuple as rate–distortion optimality of that depth's interface, an *added
assumption*. Then I1 together with that reading fails at operating points
from which refinement is not achievable, because both edges are optimal
exactly when the refinement loss is zero. With nonzero refinement loss
permitted, the cascade remains feasible at the cost of relaxing per-depth
rate–distortion optimality. The original existence reading of I3 remains
compatible with this outcome. As a proposed interpretation, a loss of n·L
per edge, summed over the Δd edges, would then sit in the residual term of
the program's cross-depth cost,
"log₂(\@spanMax(d)) + h_task(d−1) + residual_structural(Δd)"
[@rook2026acframework]. Additivity across more than two stages is not
established here and needs a joint multistage argument [@rimoldi1994]. The
originating derivation record typed that residual as "not RD content", and
this interpretation extends, not replaces, that typing. Nothing here retracts a
statement of the formal working draft [@rook2026ahgr] or the framework paper.

## 6. Proposition 5 — the horizon count

A locus with budget B views its neighbourhood by hops, w^k nodes at hop k
including itself at hop 0, each costing at least c_min to represent.

**Proposition 5.** Let w be a whole number ≥ 2. The deepest hop fully representable is at most

$$ r \;=\; \big\lfloor \log_w\!\big(1 + (w-1)\,B/c_{\min}\big) \big\rfloor - 1
\, $$

with equality when every node costs exactly c_min, and log_w(B/c_min) − 2 < r ≤ log_w(B/c_min); the additive gap does not shrink with B (for w = 10 and B/c_min = 100, r = 1 against 2.0).

*Proof.* Σ_{k=0}^{r} w^k = (w^{r+1} − 1)/(w − 1) ≤ B/c_min. ∎

**Water-filling, in its standard form, and the hop mapping that is ours.**
For independent Gaussian components of variances σ_k² under squared error,
the optimal allocation is R_k = ½ [log₂(σ_k²/λ)]⁺ with per-component distortion D_k = min(λ, σ_k²) and λ the common level fixed by Σ_k nR_k = B; components with σ_k² ≤ λ receive no rate [@coverthomas2006]. Reading hops as components and relevance as variance is
this note's mapping; under it, for a relevance profile that does not increase with hop, the horizon is the first hop whose relevance falls below λ, and λ depends on B as well as on the profile. The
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
| whether the hypotheses hold at all, and whether the observed span sits on (1), below it, or above it on the curve | Theorem 1's list; the exposed-interface assumption and E-closure; the program's substrate-facing falsifier for T3 [@rook2026ahgr, §5.4]; the time-sharing-versus-curve question of §2 | the largest leak; what makes a cross-substrate recovery informative |
| the parameter values B, c, σ, φ, D₀, D_f, n | arguments of the form (I2) | measured per substrate, except n and D₀, which are analyst-set instrumentation; B/nR(D₀) is invariant under re-blocking only if B scales with n |
| the open-interface band k ≈ 4–10 (earlier reported as a ceiling k̄ ≈ 7 ± 2) | reported empirically [@rook2026convergence]; = B/nR(D₀) under Theorem 1's mapping | a ratio of substrate-local quantities whose cross-substrate clustering is an empirical report, since withdrawn as a universal ceiling by the convergence paper; the framework paper calls it "a calibration, not a derivation" [@rook2026framework]; the originating derivation placed it outside the mapping; no theorem here implies or denies it |
| the formalization implementation cost | the program's bimodality argument | no rate–distortion counterpart (Theorem 1's residual) |
| the distortion axis D, λ, d(·,·) | absent from the program's tuple | rate–distortion content the program is silent about (Theorem 1's residual, other direction) |
| the refinement loss L_d | one contribution to the residual term, as a proposed interpretation (§5) | zero iff the pair at that depth is successively refinable |
| refinability | a property of source, distortion measure and operating point; d is set by whoever types the substrate | 0–1 distortion on a finite alphabet: refinable at every operating point (one natural choice for the program's typed model); configuration- or count-level distortions: not covered; non-0–1 distortions on ordered alphabets: can fail; the declared test (§8) measures a within-layer analogue, the stack measurement deferred |
| the horizon count r | Proposition 5 | a readout of budget and branching |

The program's own rung-ladder evaluation reached a compatible reading from
the other side, same-author and at N = 1 [@rook2026rungladder]: "'Structure +
anchors' is fruitful exactly where (iii) becomes measurable — which is a
measurement programme on B, c, σ, φ at some locus, not a derivation."

## 8. The declared test (to be pre-registered)

Theorem 4's substrate fact is measurable where the program has instruments.
The convergence paper in this repository probes four open-weight
transformers layer by layer [@rook2026convergence]. The full sequence of layer states is Markov by construction, but the saved last-token states are not a cascade, since attention mixes positions, so the stack question needs new all-position forward passes and is deferred. What the saved states support is a within-layer analogue: whether the best rank-k linear description of the target extends to the best rank-k′ one without loss, an analogue of the Markov condition under a stated description class, not a consequence of Equitz–Cover's theorem. Ranks must satisfy k < k′ < C−1, since a softmax head has effective rank at most C−1 and larger ranks are the full class, which forces the answer. Held-out cross-entropy under the rank-constrained class (the V-information form of Xu et al. [-@xu2020], which can violate data processing and so must carry its class in its name) is the primary readout, with minimum-description-length probing [@voitatitov2020] secondary since it adds learnability to distortion. Before any run the following are to be locked: the target family with a per-target report; a decodability gate from label permutation and a floor from planted nested and non-nested controls with stated power; paired resolvability for every difference; two-sided classes including an instrument-failure class; and the typing of layer index as tower depth, which is itself a claim. The design draft lives in the originating program. Nothing in this note depends on the outcome, and the refinable verdict is the uninformative one.

## 9. What this does not claim

No new theorem of information theory. No statement about any substrate's
physics, cognition or software beyond the typing. No claim that the
recursive hypergraph reduces to rate–distortion theory: the ledger lists what
does not. No evaluation of the program's substrate-specific papers, which
this note neither supports nor undermines; it relocates where their
evidence lives, in their parameter values and in their hypotheses holding.
No bearing on any dimensionful anchor elsewhere in the program; under ledger
row 2 a parameter-value readout is exactly where evidence sits.

## References

::: {#refs}
:::

## Appendix A. Methodological record

**Review and revision history.** v0.1 (November 2026) was reviewed by two
agents the same day, a mathematics review returning 7 BLOCKER / 8 DENT /
11 NOTE and a methodology review returning 4 / 13 / 9; every item is folded
in v0.2. A math re-check of v0.2 (1 / 9 / 13) is folded as v0.2.1. After
that fold §8 was rewritten (the layer-stack test deferred, a within-layer
analogue declared). In December 2026 a consistency pass was applied and a
pre-publication read was folded: Theorem 1 was restricted to memoryless
sources and its asymptotic span distinguished from the integer span; the
loss branch of §5 was corrected; the per-edge loss accounting was marked as
a proposed interpretation; and the abstract was rewritten, with this record
moved out of the front matter.

**Status of each result.**

| result | status |
|---|---|
| Theorem 1 | mapping and derivation same-author; classified blind twice in the originating program (second read a confirmation after a math-review fold); math-reviewed there; N+1 on the *form* of the bound only |
| Theorem 2 | N=1; unwinding of T3's definitions against the data-processing inequality; corrected after review (joint-content hypothesis) |
| Theorem 3 | N=1; definitional, both directions proved |
| Theorem 4 | N=1; transfer of Equitz–Cover's two-stage theorem to a two-edge cascade (reduction sketched and cited, not re-proved); multi-stage case stated, not proved |
| Proposition 5 | N=1; a counting bound; the water-filling statement is standard, the hop-to-component mapping is ours |

**Theorem 1's record.** The question, classes and protocol were
pre-registered in the originating program; the derivation was written after
the lock and math-reviewed; two fresh readers classified it blind as
"SHAPE / core-exact" (the bound and its limits are theorems under the
mapping; the program's bimodality result is not; the residual lists are
non-empty both ways).

**Withdrawn after review.**

- "Universality is blindness" as the claim that any interface-computable
  readout is substrate-free: false for B/nR(D₀); replaced by the
  form/parameter split of Theorem 3.
- Theorem 2 with a per-child Markov chain: fails for correlated siblings; replaced by the joint-content statement.
- (v0.2 → v0.2.1) "fit of the form is guaranteed wherever its hypotheses hold": false, (1) is achievable, not forced; replaced in §4. "Hamming is the natural distortion of the program's model, so the condition cannot bind there": overclaim, the generator fixes no distortion; made conditional on 0–1 distortion in §5.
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
- (December 2026) "With nonzero loss permitted, I1 and the reading are
  compatible": contradictory, since positive refinement loss means a stage
  is not rate–distortion optimal; it is the existence form of I3 that
  remains compatible. Replaced in §5.
- (December 2026) Theorem 1 for stationary ergodic sources: the
  single-letter R(D) of §1 does not cover them; restricted to memoryless
  sources in §2.
