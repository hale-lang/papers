# interface-blindness

*The Interface Cannot See the Substrate: information-theoretic blindness and
leakage in capacity-bounded recursive hypergraphs* — draft v0.2.1, November
2026 (v0.1 same day; three review passes and a pre-publication read folded; the record and the withdrawn claims are in the paper's Appendix A; §8 rewritten after the v0.2.1 fold; revised December 2026). **Not yet submitted anywhere; treat as a working draft. This note makes
no claim that the recursive hypergraph is or is not information theory; it
claims only that two of its statements, the span bound and T3, admit
exact information-theoretic readings under a stated mapping, and that under those
readings a readout computed through the form carries substrate information
only through its parameter values and through the hypotheses holding there.
This is a reading of the program's invariants, not a refutation; it
retracts nothing. No claim about any substrate is made. Everything classical is
cited as such.**

Sibling in register to `residue-ledger/` and `prime-torus/`: blindness
statements plus a leakage ledger.

Headline results:

- **Theorem 1 (achievability).** For memoryless sources, the span bound
  k_max = B/[(1−φ)c + φσ] is a
  time-sharing achievability theorem of rate–distortion theory: c and σ are
  two points on one source's R(D) curve, φ a chord position, and the bound a
  *lower* bound on the rate–distortion-optimal span at interior φ. Classified
  blind twice in the originating program; N+1 on the form only.
- **Theorem 2 (T3 is a Markov statement).** With X the joint content the
  parent reads, T3(a) and T3(b) are equivalent and give X → E(X) → g(X); the
  parent's information about the children is bounded by the entropy of their
  interfaces.
- **Theorem 3 (form vs parameter values).** A readout is a uniform function
  of the form with parameters as arguments iff its substrate dependence
  enters only through those argument values: I1 and I2 read literally.
- **Theorem 4 (cascades and refinability).** Two depth edges describing one
  source can both be rate–distortion optimal iff Equitz–Cover's Markov
  compatibility holds; a counterexample exists; every i.i.d.
  finite-alphabet 0–1-distortion problem is refinable, so under that choice of
  distortion the condition cannot bind in the program's typed model; under
  other distortions it is a substrate-indexed leak. Conditional
  statement about I1 ∧ (I3 read as per-depth RD optimality), which forces
  zero refinement loss; positive loss relaxes that optimality and leaves
  I3's existence form intact. Retracts nothing.
- **Proposition 5 (horizon count).** r ≤ ⌊log_w(1 + (w−1)B/c_min)⌋ − 1, with log_w(B/c_min) − 2 < r ≤ log_w(B/c_min);
  water-filling stated in standard form with the hop mapping marked as ours.
- **Leakage ledger.** Hypotheses holding; parameter values; the open-interface band (an
  empirical ratio, outside the theorems); formalization cost; distortion axis;
  refinement loss; refinability; horizon count.
- **Declared test (to be pre-registered).** A within-layer refinability
  analogue on the convergence paper's four models: whether the best rank-k
  linear description of a target extends to the best rank-k′ one without
  loss (k < k′ < C−1), read out by held-out cross-entropy under the
  rank-constrained class, with MDL probing secondary and the caveats listed.
  The layer-stack question is deferred: the saved last-token states are not
  a cascade. Design draft (not locked) in the originating program at
  `papers/capacity_allocation/experiments/layer_refinability/PRE_REGISTRATION_DRAFT.md`.

Files: `paper.md` (source; Appendix A holds the review record and the withdrawn claims), `references.bib`,
`RETRIEVAL.md` (what was read; FLAG rows are cited by name only), `build.sh` (pandoc + xelatex; untested on
the authoring machine, which lacks both).
