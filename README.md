# Papers

Two papers on capacity-allocation bounds in coordinated systems, two
standalone mathematics papers, one information-theoretic note on the
hypergraph form the first two rest on, and one compiler and
verification paper applying that model to Hale and Lean 4.

**Author.** Riley Rook <rileyrook@gmail.com>

## residue-ledger/

*The Tangent Space Cannot See the Discriminant* (the Residue Ledger
project). Standalone mathematics paper (draft v0.16, not yet submitted),
independent of the capacity-allocation pair. A local rigidity theorem
for rational Weil classes on polarized abelian 2n-folds of Weil type
(kernel of the infinitesimal Hodge obstruction = the n²-dimensional
Weil period domain; rank n(n+1); local Hodge locus smooth, reduced,
and equal to the Weil locus), certified by sparse exact SymPy
computations in dimensions four and six. In dimension six the
certificates run on both a split (solved) and a nonsplit (open)
discriminant class and return identical infinitesimal data, and an
explicit real conjugacy theorem upgrades this to every order, while
the arithmetic quotients ARE separated — by their rational boundary
(Witt indices 3 vs 2; totally degenerate cusps exist only on the
split side; local difference exactly at the primes 2 and 3; both
genera of class number one, with a dyadic type invariant separating
the boundary data, and the full cusp spectra (2,2,1) vs (1,1)
proved exactly and unconditionally at every corank): the tangent
cannot see the discriminant, the marked real-analytic germ cannot
see it, the rational boundary can. Includes a K3 period-loop
instrument and an interpretive companion essay. See
`residue-ledger/README.md`.

## prime-torus/

*The Prime Torus Cannot See the Critical Line* (draft v0.3, not yet
submitted). Standalone mathematics paper, sibling to residue-ledger:
the same blindness-and-coupling architecture at the number-theoretic
substrate. The Möbius lift of the integers' free multiplicative
structure to the infinite prime torus is critical at exponent 1/2
unconditionally (energy ζ(2σ)/ζ(4σ)); unimodular twists are unitary
rotations, so all unmarked torus statistics are twist-blind while
Helson zeta functions realize essentially arbitrary zero sets — and
symmetrically, the functional-equation channel (the uncompleted
Riemann FE multiplier, the trivial-zero divisor, order and type, and
the two-term Riemann–von Mangoldt asymptotic with its O(log T)
remainder class) provably contains both RH-true and RH-false spectra,
as a class-relative statement (witnesses: Nakamura's
exact-gamma-factor functions times an explicit FE-symmetric quartic;
distributional realization in Burnol's property-S class; the
witnesses share this data with each other, not with ζ). A third
channel has a located boundary: the Matomäki–Radziwiłł short-interval
channel sees the edge σ = 1 and cannot see the line. The Riemann
Hypothesis is repositioned as a marked restriction statement
(Littlewood's criterion, decomposed as free field → Archimedean
height cutoff → aligned phase), and the finite Möbius inverse defect
gets an exact leakage ledger: polynomial windows redistribute the
boundary defect into the generalized von Mangoldt tower, with
Selberg's Λ₂ appearing at degree two — a contact point with sieve
parity phenomena, not a barrier statement. All finite identities
machine-certified in exact arithmetic. Makes NO claim of progress on
RH: the results are no-go statements, a ledger, and an assembled
architecture, with everything classical cited as such. See
`prime-torus/README.md`.

## convergence/

*Capacity Allocation Predicts Coordination Regimes Across
Substrates.* Workshop-shaped (~8 pp excluding references).
Concentrated empirical core: a single equation
k_max = B / [(1−φ)c + φσ], read as a constraint on sustainable span
whose saturation bands depend on substrate, task and
representation; an observed cluster of eight substrates near
k ∈ [4, 10] with a conditional K log₂(K) argument for it (the
universal 7 ± 2 ceiling of earlier versions is withdrawn); and an
own-collected pre-registered cross-architecture probing experiment
across four open-weight LLMs. The experiment
returns a mixed verdict (one cross-architecture confirmation of
the concept-probe middle peak in 4/4 models; a scope-bounded
falsification of a literature-anchored magnitude band that
sharpens what the framework actually commits to; one substantive
structural finding about hidden-state language preservation), and
is reported honestly rather than tidied into a clean confirmation.

The experiment artifact (pre-registration commit `708f13f` in the
experiment's source repository,
ADDENDA 001/002/003, source, configs, processed data, results,
plots) lives at `convergence/experiment/`. The heavy caches
(downloaded raw data, intermediate activations, virtualenv) are
not included; the README and `requirements*.txt` are sufficient
to reproduce.

## framework/

*A Capacity-Allocation Framework for Coordinated Systems.*
Long-form companion (arXiv preprint or journal venue). Develops
four extensions of the bound: three-mechanism taxonomy
(mechanism-1 / mechanism-2 / mechanism-3, with mechanism-1 as the
terminal-depth special case of mechanism-3); projection-class
taxonomy (P_3-rich / P_3-chunked / P_3-recognition); per-direction
multi-channel generalization with the φ-bimodality theorem; and a
cross-depth propagation form with three continuity constraints.
Adds the architectural lever and a 20-row cross-mechanism table.

## interface-blindness/

*The Interface Cannot See the Substrate* (draft v0.2.1, November 2026,
not submitted). Third sibling in the blindness-and-ledger register: the
capacity-allocation span bound is a time-sharing achievability theorem
of rate–distortion theory; the universality of cross-depth couplings is
the data-processing inequality; a readout computed through the form
carries substrate information only through its parameter values and
through the hypotheses holding there (I1 and I2 read literally); and, by
Equitz–Cover, a cascade of depth edges can be rate–distortion optimal at
both stages only under Markov compatibility, a property of the source,
the distortion in force and the operating point that holds for every
finite-alphabet 0–1-distortion problem (one natural choice for the
program's typed model) and can fail for non-0–1 distortions. A leakage
ledger lists where the interface does see the substrate; a within-layer
refinability test is declared for pre-registration, the layer-stack
version deferred. See `interface-blindness/README.md`.

## multiperspective-stability/

*Compilers as Multiperspective Stability: Automatic formal verification,
semantic compression, and knowledge-guided optimization from a unified
application model* (draft v0.95, December 2026, not submitted). Connects
the Hale systems language and compiler (pinned at tag `v0.56.0`
`e1a9392a40` and `hale 0.57.0` verification mainline `e6fb7c945`) and
Lean 4 (`v4.36.0`) to the capacity-allocation and interface-blindness
model. Defines *semantic compression*—eliminating duplicate wire
schemas, lifecycle glue, shadow spec models, handwritten proof scripts,
and multi-file edit fan-out by expressing shared facts once in
`ApplicationModel` under *every state has one owner* while leaving
physical byte-disjointness and frame checks to the compiler and artifact
verifier; details deterministic zero-script proof discovery (*"a
predicate specifies a property, never a proof strategy"*) across 14
domains in the `#2555` two-lane program (`expression.hl` synthesized
continuation-stack induction, `rotation.hl` parent/child `old(...)`
frames, `zlib.hl` DEFLATE refinement, `rays.hl`/M4b numerical
quantization & `@ffi` accelerator bounds, `finite_positions.hl`
unbounded `Nat`/`Fin<n>`, and symbolic `Main.lean` preservation via
`HaleFunctions`, `HaleClaims`, `HaleLinked`, and `HaleCounterexamples`
checked by two-way definitional equality in Lean 4); follows
`wasm-runtime-keys.hl` end-to-end through model, linked Wasm32
(`HaleLinked.Demo.once.c_2_bytes`), open native targets, narrower
three-target `session.hl`, `HaleCounterexamples.Demo.once` refutation,
and three-step `hale ingest-lean` / `leanchecker` / `lean4lean` replay;
reports dated interactive Depot telemetry alongside pinned Run A
(`e0e8ad87ba`), Run B (`c882cf4bb1`), and the `169`-fixture `e6fb7c945`
census; explains why collapsing author setup cost crosses the
formalization threshold; and formulates a three-view Move proposal and
ex-ante/ex-post retention law under five ordered falsification gates.
See `multiperspective-stability/README.md`.

## Reading order

For the capacity-allocation pair: the convergence paper stands
alone and is the recommended entry point. The framework paper
assumes the empirical convergence is real and develops the
structural framework that organizes it. For the systems and
verification application, `multiperspective-stability/` draws on the
capacity-allocation pair and `interface-blindness/` while standing
alone. Each paper cross-references the others where appropriate without
requiring them.

## Building PDFs

All papers are authored in Markdown. To build PDFs:

```
./build.sh                       # builds all six papers
./convergence/build.sh           # builds one paper; likewise for
./framework/build.sh             # each of the others
./residue-ledger/build.sh
./prime-torus/build.sh
./interface-blindness/build.sh
./multiperspective-stability/build.sh
```

Requires `pandoc` and a LaTeX engine that handles Unicode well
(`xelatex` or `lualatex`). On macOS:

```
brew install pandoc
brew install --cask mactex          # or basictex + missing-package install
```

On Debian/Ubuntu:

```
sudo apt-get install pandoc texlive-xetex texlive-fonts-recommended \
                     texlive-latex-recommended texlive-latex-extra
```

PDF outputs land at `<paper>/paper.pdf` (gitignored; rebuild on
demand).

## License

These papers are released under the Apache License 2.0; see
`LICENSE`.

## Status

- `convergence/`, `framework/`: v0 drafts, 2026-05-16.
- `residue-ledger/`: draft v0.16, August 2026.
- `prime-torus/`: draft v0.3, August 2026.
- `interface-blindness/`: draft v0.2.1, November 2026.
- `multiperspective-stability/`: draft v0.95, December 2026.

All five were revised in a consistency pass on 2026-12-21 without a
version change; each paper's README records what changed.
