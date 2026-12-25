# hale/multiperspective-stability

*Compilers as Multiperspective Stability: Automatic formal verification,
single-source systems derivation, and knowledge-guided optimization from a
unified application model* — draft v0.95, December 25, 2026 (v0.9 December 23,
2026). **Not yet submitted anywhere; treat as a working draft.**

Connects the **Hale** systems language and compiler (pinned at release tag
`v0.56.0` `e1a9392a40` and `hale 0.57.0` verification mainline `e6fb7c945`) and
**Lean 4** (`leanprover/lean4:v4.36.0`) to the capacity-allocation and
interface-blindness framework in this repository (`convergence/`, `framework/`,
`interface-blindness/`), alongside its empirical companion in `hale/semantic-compression/`.

Headline structure and boundaries:

- **§1–§2 (Single-source systems derivation & single-owner state).** Frames
  *perspective drift* as a consequence of repeating overlapping facts across
  code, wire schemas, lifecycle glue, formal spec models, and handwritten proof
  scripts (studied empirically as *semantic compression* in
  `hale/semantic-compression/`). Shows how `ApplicationModel` and *every state
  has one owner* (`%DESIGN v1` vertical loci) eliminate separate
  wire/lifecycle/spec files and author-facing heap-aliasing setup while leaving
  physical byte-disjointness and frame checks to the compiler and artifact
  verifier.
- **§3 (Compiler-driven formal verification & optional bidirectional Lean 4).**
  Follows the verifier rule *"a predicate specifies a property, never a proof
  strategy"* across all 14 verification domains in the two-lane `#2555` program
  (architecture/effects, resource & step budgets, word/bit algebra, numerical
  quantization/clamp & sampling bounds, recursive algorithms & ADTs with `#2666`
  backward continuation-lemma synthesis, byte-level memory safety &
  `MappedWeights`, `old(...)` state invariants, concurrent/mutex execution,
  keyed delivery/retries/recovery, implementation & `zlib` codec refinement,
  fact & `@ffi` accelerator pipeline composition, compiler transformations,
  runtime/ISA semantics, and linked binaries). Presents four verbatim
  **0-proof-LOC** micro-examples (`expression.hl` with synthesized `induction_0`,
  `rotation.hl`, `zlib.hl`/`rays.hl`, `finite_positions.hl`), demonstrates
  symbolic Lean preservation (`HaleFunctions`, `HaleTopics`, `HaleSessionRules`,
  `HaleClaims`, `HaleLinked`, `HaleCounterexamples` in `Main.lean` checked by
  two-way definitional equality against `Proofs.lean`, `#2691`/`#2699`), states
  `#2555`'s out-of-sample generalization rule, and distinguishes the five
  bidirectional Lean operations (`mathematics.lean`).
- **§4 (End-to-end vertical trace).** Follows `wasm-runtime-keys.hl`
  (`06d5d066c1a6…`, ordinal `2`) verbatim from source through `Proofs.lean`
  (`records_2.keys`) and symbolic `Main.lean` (`HaleClaims.Demo.once`), linked
  Wasm32 `HaleLinked.Demo.once.c_2_bytes` and open native `@form(set)` rows,
  narrower three-target `session.hl` (`c51600a4ed2d…`, key `7`) and
  `routines.lean` ARM64/x86-64/AVX semantics, `HaleCounterexamples.Demo.once`
  (`counterexample_2`) refutation, three-step `ingest-lean` / `leanchecker` /
  `lean4lean` audit, and the four-item TCB.
- **§5 (Empirical evaluation) & Appendix B.** Separates handwritten code,
  declarative claims (`0` handwritten proof-script LOC), derived integration
  contracts, and shared compiler/runtime crates on `depot` (`af524fa` /
  `f0b7d46`); reports `211 ms` `check`, `419 ms` `verify`, `2.56%` tool share,
  and `75 / 100` pooled first-gate convergence (Fisher's exact $p = 0.80$); and
  pins Run A (`e0e8ad87ba`), Run B (`c882cf4bb1`, reconciled in Appendix B), and
  the `169`-`.hl` / `41`-`.lean` `#2555` mainline census (`e6fb7c945`, archival
  sweep queued on `#2555` close).
- **§6 (Analytical model).** Separates simultaneous attachment span
  $m_{\max}(\varphi) = \lfloor B / ((1-\varphi)c + \varphi\sigma) \rfloor$ from
  cumulative lifetime amortization $N^* = \iota / (c - \sigma)$ ($c > \sigma$,
  $\iota = \lambda \iota_{\text{raw}}$), showing why collapsing author setup
  cost $\iota$ crosses the formalization threshold for ordinary systems code.
- **§7–§8 (Move proposal & contemporary positioning).** Formulates `(6a)`/`(6b)`
  discovery vs. sunk-discovery retention, three-view `(V, C, D)` slot-preserving
  joins, `u64` vs. `binary64` obligations, four preliminary trials, five
  falsification gates, and a comparison against `Rattle`, `Verus`/`Dafny`, and
  `CompCert`/`CakeML`.

**Revision record.** `v0.9` (2026-12-23): initial draft pinned to `v0.56.0` /
`cfa17bcf7b`. `v0.95` (2026-12-25): moved under `hale/multiperspective-stability/`;
reordered so single-source derivation and compiler-driven proof discovery
precede the §6 capacity-allocation model;
expanded §3 across the 14-domain `#2555` surface (`e6fb7c945`, `169` `.hl` +
`41` `.lean` fixtures); regenerated Lean examples with `hale 0.57.0` symbolic
preservation (`#2691`, `#2699`); moved Run B ordinal-to-record reconciliation to
Appendix B; added §8.1 positioning table.

Files: `paper.md`, `references.bib`, `build.sh` (Pandoc + XeLaTeX, matching
sibling directories in `hale-lang/papers`).
