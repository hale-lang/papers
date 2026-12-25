# hale/

Working papers directly studying the **Hale** systems programming language,
unified `ApplicationModel`, compiler-driven **Lean 4** formal verification,
cross-stack semantic compression, and knowledge-guided optimization.

**Author.** Riley Rook <rileyrook@gmail.com>

## Papers in this directory

- **`hale/multiperspective-stability/`** — *Compilers as Multiperspective
  Stability: Automatic formal verification, single-source systems derivation,
  and knowledge-guided optimization from a unified application model* (draft
  v0.95, December 2026). Language, compiler, automatic proof-discovery, linked
  binary translation-validation, capacity-allocation, and Move-retention paper.
- **`hale/semantic-compression/`** — *Semantic Compression in Software
  Construction: Measuring maintained description, edit fan-out, and verification
  burden under a unified application model* (draft v0.1, December 2026).
  Empirical software-construction and bounded-compute engineering paper auditing
  maintained artifacts, edit fan-out, zero-script proof compression, within-Hale
  representation ablations, and a pre-registered matched-control cross-language
  protocol (`hale-eval`).

## Relationship to root papers

Both papers apply the general coordination and information-theoretic bounds in
`../convergence/`, `../framework/`, and `../interface-blindness/` to concrete
compiler and software-engineering systems while standing independently as
computer science drafts.
