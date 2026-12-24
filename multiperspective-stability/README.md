# multiperspective-stability

*Compilers as Multiperspective Stability: A unified application model for
systems programming, automatic verification, and knowledge-guided optimization*
— draft v0.9, December 23, 2026. **Not yet submitted anywhere; treat as a
working draft.**

Applies the capacity-allocation and interface-blindness framework in this
repository (`convergence/`, `framework/`, `interface-blindness/`) to a systems
compiler (**Hale**, pinned at tag `v0.56.0` `e1a9392a40` and verification
mainline `cfa17bcf7b`) and **Lean 4** (`leanprover/lean4:v4.36.0`).

Headline structure and boundaries:

- **§1–§2 (Analytical model).** Three linked questions—when interface
  formalization pays back setup cost, whether one compiler can hold systems
  execution and machine-code proofs in checked agreement, and whether verified
  mathematical knowledge can be retained offline—under one representation-economics
  constraint. Separates simultaneous capacity span
  $m_{\max}(\varphi) = \lfloor B / ((1-\varphi)c + \varphi\sigma) \rfloor$ from
  cumulative lifetime amortization $N^* = \iota / (c - \sigma)$ ($c > \sigma$,
  $\iota = \lambda \iota_{\text{raw}}$) and distinguishes interface entropy
  $H(E(X))$ from computational search cost.
- **§3 (Single-owner state).** *Every state has one owner* (`%DESIGN v1`
  vertical loci) removes author-facing heap-aliasing obligations while leaving
  physical byte-disjointness and frame-preservation obligations to the compiler
  and artifact verifier, and fixes the exact input tuple required for
  deterministic replay of stateful loci.
- **§4 (Unbroken running example).** Follows `tests/lean/regressions/wasm-runtime-keys.hl`
  (`06d5d066c1a6…`, ordinal `2`) verbatim through its model theorem
  (`records_2` / `c_2 := records_2.keys`) and instruction-semantics Wasm32
  linked binary proofs (`c_2_submit`, `c_2_runs`, `c_2_paired`, `c_2_bytes`),
  leaves unvalidated native targets explicitly open for runtime-keyed sets,
  contrasts the narrower single-key fixture `session.hl` (`c51600a4ed2d…`, key
  `7`, ordinal `0`) across x86-64 ELF, ARM64 Mach-O, and Wasm32, shows
  `counterexample_2` when `session` is removed, and separates the three
  `hale ingest-lean` / 5-policy / `leanchecker` + `lean4lean` term-replay steps
  alongside the explicit TCB.
- **§5 (Dated measurements).**
  - *§5.1 (`depot` `af524fa`, 35 sessions):* `75 of 100` pooled edit cycles
    passed their first qualifying Hale check (with the `c1`–`c17` vs. `c18`–`c35`
    phase breakdown reported purely descriptively; two-sided Fisher's exact
    $p = 0.80$, confounded by task/workflow evolution); standalone medians
    `211 ms` `hale check` (`n = 37`) and `419 ms` internal `hale verify`
    (`n = 40`); `2.56%` wall time across all Hale tools, separated explicitly
    from multi-second offline Lean package builds and dual-kernel replays.
  - *§5.2 (Historical verification runs):* **Run A** (`e0e8ad87ba`, 14 model
    packages, `14/14` policy audits, `71/71` roots replayed in `leanchecker` and
    `lean4lean`), **Run B** (`c882cf4bb1`, 19 fixtures / 36 packages, `59/68`
    native and `60/66` Wasm32 linked ordinals reconciled with zero remainder
    against `57` and `55` evidence records, `36/36` policy audits), and the
    `112`-file discovery census on `cfa17bcf7b`.
- **§6 (Proposal: a small math model in the optimizer).** Separates ex-ante
  discovery funding (6a) from ex-post sunk-discovery retention (6b) over horizon
  $H$, specifies slot-preserving three-view (`(V, C, D)`) joins with explicit
  zero-check `undefined` boundaries, contrasts wrapping `u64` reduction with
  non-associative `binary64` rounding, and reports four preliminary micro-trials
  plus five ordered falsification gates.

Files: `paper.md`, `references.bib`, `build.sh` (Pandoc + XeLaTeX, matching
sibling directories in `hale-lang/papers`).
