# semantic-compression

*Semantic Compression in Software Construction: Measuring maintained
description, edit fan-out, and verification burden under a unified application
model* — draft v0.1, December 25, 2026. **Not yet submitted anywhere; treat as
a working draft.**

Software-measurement and experimental-protocol companion to
`hale/multiperspective-stability/` (`v0.95`, pinned at `hale` tag `v0.56.0`
`e1a9392a40` and `hale 0.57.0` verification mainline `e6fb7c945`), connecting
empirical full-stack and formal-verification footprints on `depot` (`af524fa` /
`f0b7d46`) and `#2555` (`e6fb7c945`) to the capacity-allocation and
interface-blindness series (`convergence/`, `framework/`,
`interface-blindness/`).

Headline structure and boundaries:

- **§0–§1 (Epistemic boundaries & semantic compression vs. syntactic brevity).**
  Separates analytical bounds (§§1–2), measured single-stack Hale baselines and
  within-Hale controlled ablations (§§3–5), and the declared cross-language
  matched-control protocol (§6, stating explicitly that quantitative
  cross-language ratios $\rho_{\text{desc}}, \rho_{\text{change}}$ are not
  claimed prior to executing §6). Contrasts token-level syntactic brevity (which
  increases per-line decoding charge $c$ without removing duplicate files)
  against **semantic compression** across four axes: implementation/lifecycle
  plumbing, interface/wire contracts, edit fan-out, and verification burden.
- **§2 (Analytical model & four falsifiable observables).** Derives how
  fragmenting one semantic feature across $k$ unlinked artifacts ($\varphi = 0$)
  collapses working-capacity feature span to $m_{\max}^{\text{frag}}(k) = \lfloor B / (k\bar{c}) \rfloor$,
  whereas single-source `ApplicationModel` authoring ($k = 1$) with E-closed
  $\varphi = 1$ sibling summaries (`hale doc --sigs`, `@effects`, `claims`)
  restores span and pulls formalization setup $\iota$ across the lifetime
  break-even threshold $N^* = \iota / (c - \sigma)$. Operationalizes semantic
  compression via four observables—maintained description $S_{\text{authored}}$
  (reported alongside shared toolchain machinery $S_{\text{toolchain}}$), change
  fan-out $A(e)$, author verification burden $L_{\text{proof}}$, and oracle
  turnaround $\tau_{\text{oracle}}$—while distinguishing LOC/edit-site proxies
  explicitly from Shannon entropy and Kolmogorov complexity.
- **§3 (Full-stack representation & brownfield fan-out audit on `depot`).**
  Audits `depot` at `af524fa` (`10,087` `.hl` LOC: `5,170` src + `4,917` tests
  across `12` seeds, `49` loci / `24` `@sealed`, `2` native LLVM binaries, `11`
  architectural claims in `policy/law.hl`, `262/262` 2-node Docker+NATS E2E
  assertions) and `f0b7d46` (`16,658` `.hl` LOC + `2,470` LOC UI + `2,655` LOC
  `smoke_e2e.sh` + drift-checked `spec/` bundle), with `0` hand-maintained
  `OpenAPI`/`MCP`/`JSON Schema`/`.proto` copies, `0` manual `free` or lifetime
  annotations, and `0` shadow spec or proof-script files. Traces four preserved
  brownfield sessions (`c18` `Duration` strong-unit migration in `23.8 min`;
  `c16` declarative RBAC `requires: [admin]` in `27.1 min`; `c19` two-phase
  winner ack `placement-2pc-v1` in `25.6 min`; `c17` cross-cutting `routing-v1`
  in `141.6 min`).
- **§4 (Proof compression on `hale 0.57.0`, `e6fb7c945`).** Audits author
  verification burden ($L_{\text{proof}} = L_{\text{claim}} + 0$) across `169`
  `.hl` verification fixtures (`0` lines of handwritten Lean tactic scripts),
  detailing `recurrence.hl` (`11` LOC, `2` claims), `contracts.hl` (`34` LOC,
  `7` claims $\to$ `57`-line symbolic `Main.lean` checked by two-way
  definitional equality), `expression.hl` (`63` LOC, `1` claim $\to$
  `1,362`-line `Proofs.lean` with synthesized continuation-stack lemma
  `induction_0`), `wasm-runtime-keys.hl` (`73` LOC, `3` claims $\to$
  `1,072`-line `Proofs.lean` + `31`-line `Main.lean` + linked Wasm32
  `c_2_bytes` + `763`-line refutation package), and `zlib.hl` + `deflate/` (`13`
  codec refinement claims), explaining why $L_{\text{proof}}$ is methodologically
  sounder than certificate-expansion ratios.
- **§5 (Bounded-compute agent telemetry & within-Hale representation ablation).**
  Reports `35`-session interactive telemetry (`18.17 h`, `75 / 100` first-gate
  convergence, Fisher's exact $p = 0.80$ descriptive phase split, `211 ms`
  `check`, `419 ms` `verify`, `2.56%` tool share, `94.2%` semantic vs. `5.8%`
  syntax catches) alongside the controlled 4-way clean-room `depot-bench-v1`
  matrix (`T1`–`T3`, `79/79` E2E): Handbook `v3.0` cut `T2` `p90` round tokens by
  **`-82%`** (`11,234` $\to$ `2,016`) and total `T2` output tokens by
  **`-43.4%`** holding `deepseek-v4.1-flash-1214-p1 (2.9bpw)` fixed, while
  `qwen4-35b-a3b (gguf-q8_0)` on **1 local unified-memory desktop node** passed
  `3/3` on the first try in **`42m 41s`** (`107,431` tokens, `2,159` LOC)—`19.8%`
  faster on half the hardware.
- **§6–§7 (Declared pre-registered `hale-eval` protocol, related work & threats).**
  Locks the 4-cell (`Local 35B + Hale`, `Local DeepSeek + Hale`, `Frontier +
  Rust/Go + Lean 4`, `Frontier + Hale`), 3-gate (`Gate 1` E2E parity, `Gate 2`
  runtime/unit/taint/schema/law parity, `Gate 3a/3b` dual-kernel Lean 4 proof
  parity & model-linkage audit), 2-experiment (`Depot-Core` greenfield +
  `c17`/`c19` brownfield replay) design with explicit two-sided falsification
  criteria, related-work positioning, and threats to validity.

Files: `paper.md`, `references.bib`, `build.sh` (Pandoc + XeLaTeX, matching
sibling directories in `hale-lang/papers`).
