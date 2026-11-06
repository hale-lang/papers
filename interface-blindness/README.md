# interface-blindness

*The Interface Cannot See the Substrate: information-theoretic blindness and
leakage in capacity-bounded recursive hypergraphs* — draft v0.1, November
2026. **Not yet submitted anywhere; treat as a working draft. This note makes
no claim that the recursive hypergraph is or is not information theory; it
claims only that its invariant part is, and that this part is blind to the
substrates it is invariant over. Everything classical is cited as such.**

Sibling in register to `residue-ledger/` and `prime-torus/`: blindness
statements plus a leakage ledger.

Headline results:

- **Theorem 1 (achievability).** The span bound k_max = B/[(1−φ)c + φσ] is a
  time-sharing achievability theorem of rate–distortion theory: c and σ are
  two points on one source's R(D) curve, φ a chord position, and the bound a
  *lower* bound on the rate–distortion-optimal span at interior φ. Verified
  in the originating program by two blind classifications of a
  pre-registered derivation.
- **Theorem 2 (T3 is data processing).** Cross-depth couplings factoring
  through the exposed interface is the data-processing inequality; invariance
  under internal automorphisms is the Markov statement; the depth edge has a
  rate and the parent's knowledge of the child is bounded by it.
- **Theorem 3 (universality is blindness).** Any readout that factors through
  the interface layer has no substrate content; "the same equation at every
  substrate" is a theorem about the interface layer.
- **Theorem 4 (nested interfaces are successive refinement; no-go).** By
  Equitz–Cover, per-depth rate–distortion optimality and free refinement
  coexist iff the Markov condition holds; a counterexample exists; so form
  invariance and per-depth optimality cannot both hold unconditionally, and
  the program's residual cross-depth cost is the refinement loss.
- **Proposition 5 (horizon = water level).** A bounded node's depth horizon
  is where reverse water-filling cuts off; its optimal frame measures the
  environment's doubling constant and correlation length.
- **Leakage ledger.** Parameter values, the ceiling, the formalization cost,
  the distortion axis, the refinement loss, refinability, the horizon depth.
- **Pre-registered test (declared, not locked).** Layer-stack refinability on
  the convergence paper's four models via MDL probing.

Files: `paper.md` (source), `references.bib`, `RETRIEVAL.md` (what was read;
FLAG rows are cited by name only), `build.sh` (pandoc + xelatex; untested on
the authoring machine, which lacks both).
