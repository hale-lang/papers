---
title: "Compilers as Multiperspective Stability"
subtitle: "Automatic formal verification, semantic compression, and knowledge-guided optimization from a unified application model"
author: Riley Rook
date: "Draft v0.95 — December 25, 2026"
---

**Abstract.** Software systems are conventionally built from overlapping,
independently maintained descriptions of the same facts: executable code, wire
schemas, routing and lifecycle glue, deployment policies, formal specification
models, and handwritten proof scripts. That duplication multiplies what must be
authored and creates *perspective drift* whenever one representation changes
without the others. We present **Hale**, a systems language and compiler that
elaborates ordinary application code, structural declarations, and declarative
`claims` into one typed recursive hypergraph (`ApplicationModel`) driving native
(ELF, Mach-O) and freestanding WebAssembly code generation, wire contracts,
deterministic replay, and compiler-driven formal verification. By stating shared
facts once and deriving their executable, wire, operational, and proof
consequences—a property we call *semantic compression*—Hale eliminates duplicate
schemas, lifecycle plumbing, shadow specification models, and manual proof
scripts alongside the drift between them. Hale's declarative claims span architectural constraints, effect isolation, resource
budgets, functional correctness, algebraic identities, numerical error bounds,
recursive algorithms, memory safety properties, state invariants, concurrent
execution, message delivery, retries, recovery, and refinement between
implementations and specifications. Under *every state has one owner* and *a
predicate specifies a property, never a proof strategy*, the compiler discovers
proofs automatically—with **zero author-written proof scripts**—using symbolic
reasoning, invariant inference, structural induction, backward lemma synthesis,
and composition of previously established facts, emitting constructive
counterexamples or explicit diagnostics when obligations remain unresolved.
Verification extends through selected compiler transformations, runtime
machinery, and linked native and WebAssembly artifacts, with optional
bidirectional **Lean 4** integration for ingesting and independently reproving
supported mathematical statements as well as exporting source-named Lean
theorems (`HaleFunctions`, `HaleClaims`, `HaleLinked`, `HaleCounterexamples`) for
dependency auditing and dual-kernel (`leanchecker`, `lean4lean`) replay. Evidence is
compositional per claim, separating proven guarantees, external assumptions, and
open obligations. We evaluate Hale on a `10,087`–`16,658` LOC service (`depot`)
and dated verification sweeps, connect zero-script verification to a
capacity-allocation formalization threshold, and specify a three-view Move
library for reusing verified transformations under five falsification gates. The
central premise is that developers should be able to write ordinary application
code, describe what must be true, and leave both cross-stack derivation and
proof engineering to the compiler.

---

## 0. What is ours, and what is not claimed

Draft `v0.95`, not yet submitted; prepared against pinned repository revisions
while the `#2555` verification stream finishes landing ahead of tagging
`v0.57.0`.

- **§§2–5 (implemented toolchain, `#2555` two-lane milestones, and dated
  measurements):** report compiler and language behavior pinned to release tag
  `v0.56.0` (`e1a9392a4099d6652fb88e9c95b64979f9850f81`, 2026-12-22) and `hale
  0.57.0` mainline `e6fb7c945f188c9c3d2627d5c4d2bf6a01e1954f` (2026-12-25,
  merging `#2682`–`#2710` including M3 compression, M4b quantized inference, and
  `#2691`/`#2699` symbolic Lean claim projection), completed historical
  verification sweeps **Run A** (`e0e8ad87ba`, 2026-12-21) and **Run B**
  (`c882cf4bb1`, 2026-12-21) in §5.2 and Appendix B, and `depot` telemetry
  commit `af524fa` (2026-12-18; grown to `16,658` LOC at `f0b7d46`) in §5.1.
- **§6 (analytical model):** states a capacity-allocation cost model of
  interface formalization; rows 1–4 of Table 2.1 correspond to implemented
  compiler structures, and rows 5–6 belong to the §7 proposal.
- **§7 (proposal and micro-trials):** specifies a proposed Move engine,
  retention criterion, and budgeted micro-trials not deployed in the compiler.

**Ours:** the `%DESIGN v1` `ApplicationModel` and Hale compiler; semantic
compression of systems and verification machinery alongside zero-script Lean 4
proof discovery, compositional per-claim evidence, bidirectional Lean statement
ingestion and reproving, and per-entry native/Wasm32 translation validation
(§§2–5); the compiler-level reading of the formalization threshold and
per-channel asymmetry (§6); and the proposed verified Move engine, three-view
`(V, C, D)` retrieval model, and congestion-priced retention law (§7).

**Not ours:** classical theorems of rate–distortion theory, data processing, and
successive refinement (§6); region memory, actor supervision, deterministic
replay, deductive program verification, translation validation, equality
saturation, superoptimization, library learning, and sparse matrix rule joins
(§8).

**Provenance (2026-12-23):** the multiperspective stability framing, the
three-view Move engine, the move-retention equations charging unrelated-lookup
tax, the `256`- versus `2,048`-unit budget trials, and the donor-removal
ablation gates in §7 were developed from internal Hale compiler experiments
before the December 23, 2026 literature audit in §8. Publication priority
belongs unconditionally to earlier authors where mechanisms overlap.

**Not claimed:** that Hale is feature-stable (it is pre-`1.0`); that general
program equivalence or unrestricted optimization is decidable; that `hale`
itself is a verified compiler (Lean trusts Hale's front-end projection, and
linked binary proofs cover selected entries rather than whole programs; §4.4);
that Lean compilation and kernel replay run in sub-second interactive time
(§5.1); that the expanded `e6fb7c945` `#2555` corpus (`169` `.hl` fixtures) has
completed its full archival `--linked --replay-terms` sweep yet (§5.2); that
single-application semantic-compression counts establish quantitative ratios over
conventional stacks prior to matched-control benchmarks (§8.2); or that §7.4
justifies GPU-resident retrieval before sparse CPU baselines and donor-removal
ablations pass.

---

## 1. Semantic compression, perspective drift, and three linked questions

A compiler turns human intent and compute into an executable machine. Mainstream
toolchains organize that job around a linear lowering pipeline from one source
file to machine instructions, leaving every surrounding system concern—wire
schemas, service routing, memory lifecycle plumbing, deployment access rules,
formal specification models, and proof scripts—to separate tools and separate
files. Historically, human programmers acted as the working-memory buffer across
those disconnected descriptions. As code generation accelerates and systems
grow, that human buffer saturates, shifting the engineering bottleneck from
producing code to establishing that a modified system still holds together.

Signing off on an engineering design means certifying that the assembled machine
is sound. No structural engineer would stamp a bridge if handed ten million
unlabeled rivets instead of load calculations and certified tolerances. Signoff
requires representations that keep what a bounded reviewer must inspect small
while guaranteeing that the blueprint and the built structure cannot silently
disagree.

Conventional software stacks fail because they require authors to restate
overlapping semantic facts across unlinked artifacts. A locally valid edit—adding
a retry loop, changing an integer width, logging on a deterministic path—silently
invalidates invariants assumed elsewhere, a failure mode we call **perspective
drift**. Perspective drift can occur only where overlapping facts live in
independently mutable artifacts. Its structural remedy is **semantic
compression**: reducing the independently authored representations—and the
number of independent manual edit sites per semantic change—by expressing shared
facts once and deriving their executable, architectural, operational, and
verification consequences mechanically:

```text
           CONVENTIONAL STACK (INDEPENDENTLY MAINTAINED ARTIFACTS)

   Application code      Wire schemas (.proto/JSON)      Lifecycle & RPC glue
          |                         |                             |
          +-------------------------+-----------------------------+
          |                         |                             |
   Deployment policies      Formal spec models            Handwritten proofs
          |                         |                             |
          +-------------------------+-----------------------------+
                                    |
                      Manual human reconciliation
                                    |
                                    v
                   Running binaries (drift unchecked)


              HALE (ONE AUTHORED SOURCE -> DERIVED STACK & PROOFS)

     Ordinary systems code  +  Structural declarations  +  Declarative claims
                                    |
                                    v
                            ApplicationModel
                                    |
            +-----------------------+-----------------------+
            |                       |                       |
            v                       v                       v
   Systems derivation      Automatic proof search    Operational contracts
   (arenas, seams, wire    (algebra, induction,      (deterministic replay,
    schemas, ELF/Wasm)      invariants, refinement)   budgets, fleet policy)
            |                       |                       |
            +-----------------------+-----------------------+
                                    |
                                    v
          Linked binaries  +  Compositional Lean 4 evidence packages
                                    |
                                    v
               Independent kernel signoff (leanchecker, lean4lean)
```

Attacking redundant description and perspective drift together raises three
linked questions:

| Contribution | Research question | Section |
|---|---|---|
| **Semantic compression** | Can one typed application model eliminate duplicate schemas, lifecycle glue, shadow spec models, and multi-file edit fan-out without runtime garbage collection? | §2, §5.1 |
| **Automatic verification** | How much formal verification—from functional and inductive proofs to linked machine-code checks—can a compiler discover automatically from ordinary code and declarative claims? | §3, §4, §5.2 |
| **Theory & reuse** | When does formalizing an interface or retaining a verified mathematical move repay its setup and lookup costs under bounded capacity? | §6, §7 |

One constraint governs all three:

> **Central thesis.** *The same constraint governs the design of a software
> interface, the organization of a mathematical proof, and the construction of
> an optimizing compiler. Each must determine which internal complexity can be
> hidden behind a reusable, independently checkable representation, and whether
> the cost of constructing that representation is justified by its future use.*

Hale's central premise is that **developers should be able to write ordinary
application code, describe what must be true, and leave both semantic
compression across the stack and proof engineering to the compiler**. At the
language layer (§2), one rule—*every state has one owner*—lets the compiler
derive arena lifetimes, effect frontiers, and message topology without
author-written lifetime annotations or runtime garbage collection. At the
verification layer (§§3–5), the compiler extracts obligations directly from
`ApplicationModel`, discovers proofs across application logic, selected compiler
transformations, runtime machinery, and linked native/WebAssembly entries
without author-written proof scripts, and optionally pairs bidirectionally with
Lean 4 [@demoura2021] for mathematical ingestion, independent reproving, and
offline dual-kernel replay. Section 6 formalizes why semantic compression shifts
interface formalization across its lifetime break-even threshold, and §7 extends
the same typed boundary to an offline Move library for verified optimization.

---

## 2. Unified application model, single-owner state, and semantic compression

### 2.1 One application model, six representations

Every Hale build elaborates source into one relational `ApplicationModel`
(`%DESIGN v1`, invariant `I7`). Four projections are implemented on
`v0.56.0` / `e6fb7c945`; two belong to the §7 proposal:

| Representation | Preserved structure | Status & role |
|---|---|---|
| **1. Source & origin map** | Declaration IDs, spans, seed boundaries, input digests | Counterexample reporting and reproducible extraction (*Implemented*) |
| **2. Typed program graph** | Binders, word width/signedness/overflow, units, vertical ownership, effect frontiers, message histories, ingested Lean DAGs | Boundary where Hale code and Lean 4 statements meet (*Implemented*) |
| **3. Checked evidence** | Fixed-point invariants, countdown rankings, scoped substitutions, premise witnesses, audit and replay records | Certifies or refutes architectural, state, functional, and refinement claims (*Implemented*) |
| **4. Target correspondence** | Lowering choices, allocator contracts, linked ELF / Mach-O / Wasm32 bytes, ABI, API contracts | Connects model theorems to supported compiled entries (*Implemented; §4, §5.2*) |
| **5. Move interface** | Exposed inputs, ordered premise slots, E-closed side conditions, yielded relation, derivation DAG, cost records | Reusable unit of verified proof or program rewrite (*Proposed; §7.1*) |
| **6. Multi-view projections** | *Structure* (heads, variable repetition), *Semantics* (symbols, widths, units), *Applicability* (premise & producer slots) | Candidate retrieval and discrepancy readout (*Proposed; §7.2*) |

### 2.2 Single-owner state and semantic compression across the stack

Hale does not pursue compression through terse or cryptic surface syntax—Hale
functions and types read like ordinary systems code. **Semantic compression** in
Hale operates at the representation and maintenance level, eliminating duplicate
descriptions along three axes: (i) *lifecycle and ownership plumbing*,
(ii) *interface schemas and multi-file edit fan-out*, and (iii) *shadow
specification models and handwritten proof scripts*.

Hale's core language rule—*every state has one owner*—governs memory lifetimes,
concurrency, and proof obligations together. Every stateful component is a
`locus` subject to four `%DESIGN v1` invariants:

1. **Vertical-only ownership:** parents construct and own children exclusively
   in `params { ... }`; source code cannot form sideways pointers, shared
   mutable references, or ownership cycles.
2. **Bounded attachment:** collections declare explicit `@form` (`set`,
   `hashmap`, `ring`, `vec`) and `capacity` bounds (`@unbounded` must be written
   explicitly).
3. **Upward failure:** unhandled faults propagate to the owning parent's
   `closure` / `on_failure` policy.
4. **Explicit horizon closure:** foreign calls (`@ffi`) and external inputs
   enter `ApplicationModel` as `Hole` rows, partitioning claim verdicts into
   `holds`, `violated`, `uncertified`, or `invalid`.

Because these facts are stated once on the owning `locus`, entire categories of
independently maintained boilerplate disappear from application repositories:
wire contracts (`OpenAPI`, `MCP`, `JSON Schema`, `.proto`) project directly via
`hale api export --check`; `seam` and `intra_process::Rpc` pools generate
deadlock-checked typed routing (`9.95 µs` inline RPC on M1; `#2587`); post-quantum
release signing (`pond`) and cross-seed `constitution` checks read the same
graph; and formal verification reads the live `ApplicationModel` rather than a
hand-transcribed shadow specification model (Appendix A). When a contract or
identifier changes, one declaration is edited rather than five or six separate
files—either downstream projections update automatically or `hale check` /
`hale verify` rejects the mismatch immediately.

In shared-memory languages (C, C++, Go, `unsafe` Rust), proving invariant
preservation forces the author to rule out aliasing across pointers and threads
by hand. Vertical ownership removes those author-facing aliasing obligations
while leaving concrete physical layout and disjointness checks to the compiler
and artifact verifier:

| Shared-state obstacle | Removed for the application author | Remaining compiler & artifact obligation |
|---|---|---|
| **Pointer aliasing & heap frame rules** | No sideways references exist in source; mutable fields and `@form` pools belong to one `locus` | Lowering and `--lean-artifact` (`handler.rs`, `record.rs`) still must prove byte-offset disjointness, non-overlapping caller/receiver words, and frame preservation (§4.3) |
| **Manual lifetimes & GC pauses** | Memory lifetime equals owner lifetime, plus $O(1)$ per-call scratch reset; zero lifetime annotations or manual `free` calls | Allocator wrappers, subregion balance (`scope_<f>`), and `@hot @budget(alloc_per_call = 0)` bounds (`4.5 GB -> 4.0 MB` RSS in GH `#1947`) rest on runtime contracts or machine proofs (§4.4) |
| **Data races & hidden side effects** | Loci share no mutable state and interact via typed bus topics or exhaustive `seam` hops | Concurrency reduces to per-owner transitions under serialized receiver execution; closed `@effects` (`syscall`, `block`, `time`, `entropy`, `env`, `ffi`, `publish`, `spawn`, `recursion`, `alloc`) fail closed |

**Replay inputs for stateful deterministic loci.** Marking a handler
`@deterministic` (`@effects(none: {time, entropy, env})`) excludes ambient host
reads; it does not make a stateful locus a function of one message alone. Next
state and emitted publications depend on **(1) initial locus parameters and
constructor overrides**, **(2) the serialized delivery order of incoming
messages and seam outcomes across subscriptions**, and **(3) each message's
payload and routing key**. Flight logs (`LOTUS_OBS_RECORD`) and
`hale replay --diff` record initial configuration, ordered ingress deliveries,
and external hole/seam outcomes together.

---

## 3. Compiler-driven formal verification and bidirectional Lean 4 interoperability

### 3.1 Verification surface, partial-system composition, and division of labor

Hale's proof engine (`crates/hale-model/src/proof.rs`) follows one rule:

> **Declarative claim rule.** *Proof requirements share selection, provenance,
> and admission with all other claims. A predicate specifies a property, never a
> proof strategy.*

**Compositional per-claim evidence across partially verified systems.** Real
systems call into foreign libraries, external stores, and hardware accelerators.
Rather than demanding all-or-nothing whole-program formalization or collapsing
assurance into a single pass bit, Hale tracks evidence compositionally per claim
ordinal:

- **Unsupported operations fail locally, not globally:** an unmodeled construct
  or `@ffi` call enters `ApplicationModel` as an explicit `Hole` row and leaves
  *only* claims whose cone of influence reaches that hole `uncertified`;
  independent guarantees in the same binary survive intact.
- **Explicit assumption accounting:** every claim record distinguishes
  *unconditional* model theorems, *conditional* guarantees carrying named
  external/frame premises (`"requires"`, `ExternalFrame`, store contracts),
  *violated* claims with constructive counterexamples, and *open* obligations.

Across `v0.56.0` and `e6fb7c945` (`#2555`), Hale's declarative claims cover 14
verification domains:

| Verification domain | Representative claim / target | Compiler discovery & preservation mechanism | Representative fixture (`e6fb7c945`) |
|---|---|---|---|
| **1. Architecture & effect isolation** | `forbid reaches`, `only edges`, `forbid flows`, `@effects(none: ...)`, `@phase_effects` | Graph reachability closure, lifecycle phase-effect checking, secret-flow taint | `contracts.hl`, `report_policy.hl` |
| **2. Resource & step budgets** | `@budget(alloc_per_call = 0)`, `bound alloc <= N`, `step_bound`, `deadline` | Allocation path bounds and worst-case countdown step bounding | `block_budget.hl`, `trace_budget.hl` |
| **3. Functional correctness & algebraic identities** | `require ensures(all G, ...)` over signed $\bmod 2^{64}$ `Int`, bit masks, records | Dual `Affine` + exact `Term` normalization (`proof/algebra.rs`), guarded branch splits (`#2675`), `BitVec 64` ring cancellation | `ordinary.hl`, `positional_bits.hl`, `word_names.hl` |
| **4. Numerical error & sampling bounds** | Bounded fixed-point quantization error, clamp/ReLU saturation, subpixel radiance ranges | Signed interval propagation, bilinear/right-shift rounding diffs, clamp error trees (`HaleIR.Range`, `#2682`), sampling expectation sweeps (`replay/sampling/`) | `quantized.hl`, `rounded_layer.hl`, `rays.hl`, `clipping.hl` |
| **5. Recursive algorithms & ADTs** | `require ensures(...)`, `require terminates(...)`, recursive `enum` evaluators | Countdown `Ranking` extraction (`countdown.rs`), structural induction, backward continuation-lemma synthesis (`#2666`, `#2710`) | `recurrence.hl`, `expression.hl`, `folds.hl` |
| **6. Memory safety & external buffers** | Bounded slices, overlapping copies, receiver/record disjointness, `mmap` weights | `Layout`/`Sep`/`Frame` byte-disjointness & wraparound refusal (`ownership.lean`), slice bounds (`#2671`), disjoint `MappedWeights` (`#2682`) | `ownership.lean`, `packed_weights.hl`, `stored_ranges.hl` |
| **7. State invariants & `old(...)` frames** | `require invariant(...)`, `preserves`, `old(child.field)`, `@idempotent` writes | Fail-closed fixed-point candidate saturation (`inferred.rs` -> `inferred_state_<id>`) across parent/child locus seams | `rotation.hl`, `ledger.hl`, `escrow_settlement.hl` |
| **8. Concurrent & mutex execution** | Serialized locus transitions, deadlock-free `seam`/`Address` graphs, runtime locks | Per-owner transition serialization, static `Address` cycle refusal, x86-64/ARM64 mutex & callee-frame verification (`lock.lean`, `allocator_lock.rs`) | `lock.lean`, `channel_pairs.hl`, `reservations.hl` |
| **9. Message delivery, retries & recovery** | `require no_silent_loss(...)`, `exactly_once(..., session)` vs. crash recovery | Route coverage, keyed history projection (`replay/records.rs`), volatile-restart refutation (`Keyed.recovery_iff`) | `wasm-runtime-keys.hl`, `session.hl`, `retry.hl` |
| **10. Implementation & codec refinement** | `require refines(all impls, spec)`, `equivalent` | Symbolic loop/branch alignment and wire-by-wire bit/buffer refinement across scalar and optimized bodies (`#2683`, `#2692`) | `refinement.hl`, `zlib.hl`, `overlap_codec.hl`, `expression.hl` |
| **11. Fact & pipeline composition** | Multi-callee routines, two-stage buffer pipelines, `@ffi` accelerator fallbacks | Compositional callee postcondition substitution (`proof/closure.rs`), `BufferPipeline` & `AcceleratedPipeline` (`#2682`) | `accelerated_classifier.hl`, `spectral_filter_bank.hl` |
| **12. Compiler transformations** | Method dispatch, inlining, expression-to-stack-bytecode lowering | Transformation-preserving proof replay across inlined bodies (`expanded.rs`) and inductive lowering (`expression.hl`, `#2673`, `#2690`) | `methods.hl`, `expression.hl`, `product_command.hl` |
| **13. Runtime & ISA building blocks** | Arena fast path, mutexes, ARM64/x86-64/AVX `YMM0`/Wasm instruction semantics | Kernel-checked operational Lean proofs (`decide +kernel` over decoded instruction and heap states) | `arena.lean`, `routines.lean`, `vector_entries.lean` |
| **14. Linked binary artifacts** | `hale verify --lean-artifact <elf\|macho\|wasm>` | Instruction-semantics decoding of compiled ELF, Mach-O, and `.wasm` bytes bound to model claim ordinals (`#2706`–`#2710`) | `ordinary.hl`, `wasm-runtime-keys.hl`, `session.hl` |

This changes the division of labor across the application author, the compiler,
and the independent proof kernel:

| Activity | Application author | Hale compiler | Optional Lean 4 kernels (`leanchecker`, `lean4lean`) |
|---|---|---|---|
| **Implementation & structure** | Writes ordinary functions, recursive `enum`s, `locus` state, topics, and seams | Elaborates `ApplicationModel`, lowers to native/Wasm, derives wire/replay glue | — |
| **Specification** | Declares properties (`ensures`, `refines`, `terminates`, `invariant`, `theorem`, `forbid reaches`) | Lowers predicates into canonical `ClaimRow` and `Goal` obligations | Typechecks exported theorem statements |
| **Proof discovery & fact composition** | Writes **0 lines** of tactics, decreasing measures, loop invariants, or auxiliary lemmas | Runs symbolic/interval algebra, `Ranking` & backward structural induction (`#2666`), `inferred_state` saturation, and callee/pipeline composition | Validates complete exported kernel proof terms |
| **Transformations, runtime & binaries** | Selects target (`x86-64`, `ARM64`, `wasm32`) and `--lean-artifact` | Preserves proofs across inlining/dispatch (`expanded.rs`), runtime allocators/locks, and supported compiled entries | Replays exported transformation, runtime, and binary theorems |
| **Assumptions & refutations** | Reviews explicit `"requires"` / `@ffi` boundaries or counterexample traces | Isolates `Hole` rows locally, emits `counterexample_<n>` on false claims, tracks conditional premises per claim | Verifies exported refutations and audits axiom reachability |

### 3.2 Proof-discovery architecture

Hale's internal verifier discharges fast architectural, effect, and model checks
directly during editing (`419 ms` median on `depot`; §5.1), and deterministically
synthesizes standalone Lean 4 derivations for offline kernel signoff—with **no
LLM calls inside compilation or verification**:

```text
   Ordinary Hale source  +  Declarative claims  +  Optional ingested Lean headers
                                       |
                                       v
                               ApplicationModel
                 (Routine, Term, locus transitions, Hole frontier)
                                       |
    +----------------+-----------------+-----------------+-----------------+
    |                |                 |                 |                 |
    v                v                 v                 v                 v
 Symbolic &      Countdown &       Fixed-point       Fact & pipeline    Transform,
 numerical       backward ADT      state & frame     composition +      runtime & ISA
 intervals       induction         inference         refinement         correspondence
 (algebra.rs,    (countdown.rs,    (inferred.rs,     (closure.rs,       (expanded.rs,
  guarded.rs,     backward #2666)   old() frames)     refinement.rs)     artifact/*.rs)
  HaleIR.Range)      |                 |                 |                 |
    +----------------+-----------------+-----------------+-----------------+
                                       |
                                       v
                     Compositional per-claim evidence DAG
          +-------------------+-------------------+-------------------+
          |                   |                   |                   |
          v                   v                   v                   v
    holds (uncond.)     holds (cond. on      violated           uncertified
    Proofs.lean +       named "requires"    (counterexample_<n>  (local Hole /
    Artifact.lean       or ExternalFrame)    in Proofs.lean)     open fragment)
          |                   |                   |
          +-------------------+-------------------+
                              v
       Optional Lean 4 export -> ingest-lean audit -> leanchecker / lean4lean
```

Five mechanisms drive automatic discovery and preservation:

1. **Symbolic word/bit algebra and numerical error bounds (`proof/algebra.rs`,
   `guarded.rs`, `HaleIR.Range`).** Function bodies elaborate into `Routine`
   steps carrying both a $\bmod 2^{64}$ `Affine` form and the exact expression
   tree (`Term = Word<usize>`), supporting guarded branch refinement (`#2675`),
   wire-by-wire bit operations (`#2674`, `#2680`), and `BitVec 64` ring
   normalization. For quantized and scientific workloads (`#2555` M4a/M4b),
   signed interval and error-difference propagators bound bilinear quantized
   products, logical right-shift fixed-point rounding (`shrDiff`), and
   compositional saturation/ReLU clipping (`clampBounds`, `clampBothDiff`)
   against full-precision references, while `replay/sampling/` bounds subpixel
   expectation and variance.
2. **Countdown ranking, structural induction, and backward lemma synthesis
   (`countdown.rs`, `proof/backward-structural` `#2666`).** For counted loops
   and numerical recursion, Hale extracts `Ranking` thresholds and positive
   decrements automatically. Over recursive algebraic data types (such as ASTs
   and bytecode lists), naive induction on the top-level claim often stalls when
   recursive calls accumulate continuations or stacks; Hale synthesizes the
   missing generalized structural induction hypothesis backward from the mismatch
   (`#2666`) without user-supplied lemmas.
3. **Fail-closed invariant inference and parent/child frame projection
   (`inferred.rs`).** Across stateful loci and nested parent/child compositions,
   Hale projects pre/post snapshots (`old(child.field)`) and saturates candidate
   state invariants across `initial` vectors, `writes`, and `commits`. Only when
   `removed_per_round` reaches `0` (`fixed_point = true`) does Hale emit
   `inferred_state_<id>` and discharge `@idempotent` receiver proofs; unconverged
   passes receive zero proof credit.
4. **Fact composition and partial-system isolation across foreign/accelerator
   boundaries (`proof/closure.rs`, `#2682`).** Previously established callee
   summaries, ingested mathematical facts, and stage transfer theorems compose
   across call chains and multi-stage buffer pipelines (`BufferPipeline.lean`).
   When a pipeline crosses read-only memory-mapped external weights
   (`MappedWeights.lean`) or an untrusted `@ffi("c")` Stage-1 hardware
   accelerator (`AcceleratedPipeline.lean`), Hale enforces byte-disjoint
   `ExternalFrame` contracts: downstream Stage-2 saturation bounds (`[0, 255]`)
   and weight preservation hold unconditionally from the write-frame contract
   alone without trusting device arithmetic, while nonzero-status fallback
   recovers exact two-stage full-precision error bounds.
5. **Preservation across compiler transformations, runtime machinery, and linked
   binaries (`expanded.rs`, `ownership.lean`, `lock.lean`, `artifact/`).**
   Verification follows code through method-dispatch lowering and inlining
   (`expanded.rs`), checks byte-level pointer separation and modular-wraparound
   impossibility (`0xffffffffffffffff` $\to$ `0` in `ownership.lean`), verifies
   arena fast paths (`arena.lean`, `wasm-allocator.lean`) and x86-64/ARM64 mutex
   wrappers (`lock.lean` refusing post-call stale flags or unsaved ARM64 `X29`/`X30`
   link registers), and binds compiled ELF, Mach-O, and Wasm32 entry bytes to
   model ordinals (§4.3).

### 3.3 Zero-script micro-examples and the `#2555` two-lane benchmark (`e6fb7c945`)

Four compact fixtures from `tests/lean/verification/` (`e6fb7c945`) show how
different domains use the same declarative `claims` surface with **`0` lines of
author-written proof scripts**:

**1. Recursive AST-to-stack-machine compiler correctness (`expression.hl`, M2, `0` proof LOC).**
In McCarthy and Painter's classic expression-compiler problem
[@mccarthypainter1967], `lower(e, k)` compiles an arithmetic AST `Expr` into a
continuation-passing stack bytecode list `Code` executed by `execute(code, s)`:

```hale
fn interpret(e: Expr) -> Int {
    return match e.node {
        ExprNode::Num(n) -> n,
        ExprNode::Plus(l, r) -> interpret(l) + interpret(r),
        ExprNode::Times(l, r) -> interpret(l) * interpret(r),
        ExprNode::Minus(l, r) -> interpret(l) - interpret(r),
    };
}
fn lower(e: Expr, k: Code) -> Code {
    return match e.node {
        ExprNode::Num(n) -> Code { node: CodeNode::Push(n, k) },
        ExprNode::Plus(l, r) -> lower(l, lower(r, Code { node: CodeNode::Add(k) })),
        ExprNode::Times(l, r) -> lower(l, lower(r, Code { node: CodeNode::Mul(k) })),
        ExprNode::Minus(l, r) -> lower(l, lower(r, Code { node: CodeNode::Sub(k) })),
    };
}
fn compiled(e: Expr) -> Int {
    return execute(lower(e, Code { node: CodeNode::Stop }), Stack { node: StackNode::Empty });
}
group machines = { compiled };
claims { translation: require refines(all machines, interpret); }
```

Direct induction on `e` at `k = Stop, s = Empty` fails because `lower(l, lower(r, Add(k)))`
recurses under a non-empty continuation and stack. Interactive provers and
deductive verifiers normally require the author to invent and prove the
generalized continuation-stack lemma
$\forall e, k, s, \quad \text{execute}(\text{lower}(e, k), s) = \text{execute}(k, \text{Item}(\text{interpret}(e), s))$.
From the single line `require refines(all machines, interpret)`, `hale 0.57.0`
synthesizes that generalized lemma automatically (`Proofs.lean`, `#2666`, where
`f1 = execute`, `f3 = lower`, `f2 = interpret`, and `D2.c1 = StackNode::Item`):

```lean
theorem induction_0 (x0 : D1) (x1 : D0) (x2 : D2) :
    (f1 (f3 x0 x1) x2) = (f1 x1 (D2.c1 (f2 x0) x2)) := by
  induction x0 generalizing x1 x2 <;> ...
```

and instantiates `induction_0 x0 (D0.c0) (D2.c0)` to discharge `HaleClaims.translation`
(in `recurrence.hl`, countdown `Ranking` similarly discharges tail-recursive
closed-form `ensures` and `terminates` claims).

**2. Parent/child locus mutation and `old(...)` frame preservation (`rotation.hl`, M1, `0` proof LOC).**
An outer `Display` locus owns a child `Buffer` locus between scalar fields and
mutates it through `self.buffer.rotate(...)`:

```hale
locus Buffer {
    params { live: Int = 0; last: Int = 0; prior: Int = 0; }
    fn rotate(n: Int) -> Int {
        let saved = self.last; self.last = n; self.prior = saved; self.live = 1;
        return saved;
    }
}
locus Display {
    params { base: Int = 5; unit: Int = 7; buffer: Buffer = Buffer { }; slots: Int = 1; }
    fn place(n: Int) -> Int { return self.buffer.rotate(n + self.base) + self.unit; }
}
group updates = { Display::place };
claims {
    saved:    require ensures(all updates, result == old(buffer.last) + unit);
    current:  require ensures(all updates, buffer.last == n + base);
    previous: require ensures(all updates, buffer.prior == old(buffer.last));
}
```

Vertical single-owner nesting guarantees `Display.unit`, `Display.base`, and
`Buffer.{last, prior}` cannot alias, letting Hale inline and project child frame
transitions (`old(buffer.last)`) across the parent/child seam without manual
separation-logic framing.

**3. Codec refinement and numerical radiance/quantization bounds (`zlib.hl` M3, `rays.hl` M4a, `0` proof LOC).**
In `zlib.hl` (importing `./deflate`), 13 `require refines(...)` claims verify
bit-padded octet readers (`unpacked` $\sqsubseteq$ `padded`), token emission,
literal restoration, sliding-window distance limits, overlapping LZ77 copies
(`fullCopy`, `fusedCopy` $\sqsubseteq$ `copyOutcome`), and `zlib` frame exchange
including malformed-input status codes (`1` truncated end, `2` non-final block,
`4` missing history, `5` output-space bound). In `rays.hl`, an orthographic
two-sphere subpixel tracer proves both functional refinement
(`require refines(all rays, reference)`) and bounded sensor exposure
(`require ensures(all sensors, result >= 16 && result <= 224)`), while M4b
(`#2682`) extends `HaleIR.Range` to quantized bilinear/clamp error bounds across
memory-mapped weights and `@ffi("c")` accelerators.

**4. Unbounded `Nat` and dependent `Fin<n>` mathematics alongside 64-bit `Int` (`finite_positions.hl`, `0` proof LOC).**
`proof/index.rs` proves unbounded size and finite-index theorems (`Fin<s>.rev()`,
`.val`) in the same file as wrapping $\bmod 2^{64}$ `Int` routines:

```hale
claims {
    mirror: require theorem(
        forall(s: Nat, b: Fin<s>, implies(b == b.rev(), exists(k: Nat, s == 2 * k + 1)))
    );
    reversed_position: require theorem(
        forall(count: Nat, j: Fin<count>, j.rev().val + j.val + 1 == count)
    );
    exact: require theorem(18446744073709551615 + 1 > 18446744073709551615);
}
```

**Two-lane milestone architecture and anti-overfitting rule (`#2555`).** Across
the `#2555` verification program, every milestone pairs **Lane A** (application
proofs over `ApplicationModel`) with **Lane B** (backend preservation across
native x86-64/ARM64 and freestanding Wasm32) under an explicit generalization
constraint: *application-specific proof generators, hardcoded recognition of
reference implementations, and handwritten application proofs are forbidden, and
each milestone's solver capabilities must discharge unseen out-of-milestone
programs* (e.g., `spectral_filter_bank.hl` and `accelerated_classifier.hl` for
M4b `#2682`).

### 3.4 Symbolic preservation in generated Lean 4 and bidirectional interoperability

A recurring hazard in automated verification compilers is *specification
opacity*: even when an emitted theorem `c_2` typechecks, mangled internal
indices make it difficult for a human reviewer to verify that `c_2` states what
the source program claimed. In `hale 0.57.0` (`#2691`, `#2699`), `Main.lean`
projects source functions, parameter names, bus topics, and session rules as
**transparent `abbrev` definitions** and exposes every certified claim, linked
binary proof, and counterexample under its qualified Hale name (`HaleClaims`,
`HaleLinked`, `HaleCounterexamples`)—with the verbatim `.hl` claim embedded in a
doc-comment and proved directly by `:= @_root_.c_<n>`. For example, on
`tests/lean/verification/contracts.hl` (`fn cancel(x: Int, y: Int)` and
`fn larger(x: Int, y: Int)`), `hale verify contracts.hl --lean pkg --lean-derive`
writes verbatim in `pkg/Main.lean`:

````lean
abbrev HaleFunctions.cancel (x y : BitVec 64) : BitVec 64 := ((x + y) - x)

abbrev HaleFunctions.larger (x y : BitVec 64) : BitVec 64 :=
  (if ((x).toInt >= (y).toInt) then x else y)

/-- Hale model claim (`c_0`).
```hale
cancel_law: require ensures(all reversible, result == old(y));
```
-/
theorem HaleClaims.Demo.cancel_law :
  (∀ x y : BitVec 64, ((_root_.HaleFunctions.cancel x y) = y)) := @_root_.c_0

/-- Hale model claim (`c_2`).
```hale
bounds: require ensures(all maximum, result >= x && result >= y);
```
-/
theorem HaleClaims.Demo.bounds :
  (∀ x y : BitVec 64,
    ((((_root_.HaleFunctions.larger x y)).toInt >= (x).toInt) ∧
     (((_root_.HaleFunctions.larger x y)).toInt >= (y).toInt))) := @_root_.c_2
````

Because `:= @_root_.c_2` uses zero tactics or adapter axioms, the Lean 4 kernel
itself checks **two-way definitional type equality** (`(@HaleClaims.Demo.bounds :
type_of% @c_2)` and `(@c_2 : type_of% @HaleClaims.Demo.bounds)`) between the
human-readable Hale statement and the internal certificate (falling back to
`type_of% @_root_.c_<n>` whenever a parameter name such as `BitVec` in
`word_names.hl` would shadow a Lean global).

Lean 4 integration is optional during fast local editing (`hale check` and
internal `hale verify` require no Lean toolchain) and runs in **both directions**
when invoked, spanning five distinct operations:

| Operation | Direction | What Hale actually does (`v0.56.0` / `e6fb7c945`) |
|---|---|---|
| **1. Statement ingestion** | Lean $\to$ Hale | Parses supported Lean propositions (`Nat`, `Fin n`, linear/parity equalities, `Exists`) into typed `Predicate::Index(index::Statement)` obligations |
| **2. Dependency-graph ingestion** | Lean $\to$ Hale | `hale ingest-lean --fold-imports` extracts full declaration reachability edges and environment axioms into a Hale audit `ApplicationModel` |
| **3. Independent reproving** | Inside Hale | Discharges supported ingested statements through Hale's own solver (`derivation_checked` in `coverage.json`) **without copying or trusting the original Lean proof body** |
| **4. Symbolic & certificate export** | Hale $\to$ Lean | Deterministically emits `Main.lean` (source-named `HaleFunctions`/`HaleClaims`/`HaleLinked`/`HaleCounterexamples`), `Proofs.lean`, and `Artifact.lean` |
| **5. Anti-cheat audit & dual-kernel replay** | Lean $\to$ Audit + Kernels | Checks five `forbid reaches` laws (`no_sorry`, `no_custom_axiom`, `no_native_decide`, `no_unsafe`, `no_hole`) and replays exported kernel terms in `leanchecker` and `lean4lean` [@carneiro2024] |

`tests/lean/verification/mathematics.lean` tests the boundary between legitimate
derivations and unsound shortcuts directly: it includes ordinary theorems
alongside a deceptive `proofReduceBool` helper name (which must *not* be
misclassified as native reduction), a planted `axiom onlyInProof : False`
(`unsound : True`), and a `by native_decide` theorem—verifying that
`hale ingest-lean` catches custom axioms and `native_decide` trust extensions on
the dependency graph while passing clean proofs.

---

## 4. End-to-end vertical trace: from ordinary source to linked binary proof and refutation

Sections 4.1–4.4 follow **one exact file** at commit `e6fb7c945` (`hale
0.57.0`)—the arbitrary-key retry worker
`tests/lean/regressions/wasm-runtime-keys.hl` (SHA-256
`06d5d066c1a6866a4e66c54031c8fb8680f8264bf91c2cd4c2b92ed1408a2e63`)—through
source, symbolic and certificate model proofs, linked Wasm32 instruction
verification and open native targets, premise refutation, and three-step audit.
Section 4.3 contrasts it separately with the narrower single-key fixture
`tests/lean/verification/session.hl` (SHA-256
`c51600a4ed2d300324c801da67da85a1fb43d96e5ecd1d87f06b861122222599`) and
summarizes ISA semantics harnesses.

### 4.1 Source program (`tests/lean/regressions/wasm-runtime-keys.hl`)

Subscribers accept arbitrary signed 64-bit `Int` keys (`where key == _`),
`Worker` records seen IDs in a private `@form(set)` pool `Sent`, and `Demo`
states three claims (`c_0`, `c_1`, `c_2`; the sibling CLI driver
`tests/lean/verification/session_keys.hl`, SHA-256 `fa93d4a7e294…`, differs only
by reading `a` and `b` from `std::env::arg(1..2)`):

```hale
type Message { id: Int = 0; }

topic Requests { payload: Message; keyed_by id; on_unmatched: fallback; }
topic Replies  { payload: Message; keyed_by id; on_unmatched: fallback; }

locus Gateway {
    bus { publish Requests; }
    fn send(id: Int) { Requests <- Message { id: id }; }
}

@form(set)
locus Sent {
    capacity { pool items of Message indexed_by id; }
}

locus Worker {
    params { sent: Sent = Sent { }; }
    bus {
        subscribe Requests as handle where key == _;
        publish Replies;
    }
    fn handle(msg: Message) {
        if self.sent.contains(msg.id) { return; }
        Replies <- Message { id: msg.id };
        self.sent.insert(msg);
    }
}

locus Receiver {
    bus { subscribe Replies as complete where key == _; }
    fn complete(msg: Message) { println(msg.id); }
}

main locus Demo {
    params {
        receiver: Receiver = Receiver { };
        worker: Worker = Worker { };
        gateway: Gateway = Gateway { };
    }
    run() {
        let a = 83;
        let b = -7;
        self.gateway.send(a); self.gateway.send(b);
        self.gateway.send(a); self.gateway.send(b);
    }
    claims {
        routed:  require no_silent_loss(topic Requests);
        replies: require no_silent_loss(topic Replies);
        once:    require exactly_once(topic Requests, topic Replies, id, session);
    }
}
fn main() { Demo { }; }
```

### 4.2 Model projection and verbatim symbolic & certificate proofs (`HaleClaims.Demo.once` / `c_2`)

Running `hale verify wasm-runtime-keys.hl --lean pkg --lean-derive --check-lean pkg`
checks `routed` (`c_0`) and `replies` (`c_1`) on the route graph and projects
`once` (ordinal `2`) via `crates/hale-cli/src/verbs/check/lean/replay/records.rs`.
Because `Sent` sits in `Worker.params`, any external mutation path or added RPC
exposure onto `Worker::handle` drops `Demo.once` (`c_2`) to `uncertified`
(tested across seven mutations in `tests/lean_verify/verification/session.rs`).
In `pkg/Proofs.lean`, `hale 0.57.0` writes the underlying certificate verbatim:

```lean
def record_handler_2 : HaleHistory.Keyed.Records.Body :=
  ⟨"id", (.field "id"), (.field "id"), [], (.field "id")⟩

theorem records_2 : HaleHistory.Keyed.Records.Projects record_handler_2 :=
  HaleHistory.Keyed.Records.projects _ ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl, by decide +kernel⟩
theorem c_0 : claim_0.holds model := check_sound claim_0 model cert_0 (by decide +kernel)
theorem c_1 : claim_1.holds model := check_sound claim_1 model cert_1 (by decide +kernel)
theorem c_2 : HaleHistory.Keyed.Checked HaleHistory.Keyed.direct := records_2.keys
```

And in `pkg/Main.lean`, it exposes the source-named public theorems verbatim:

````lean
import Proofs
import Derivation

abbrev HaleSessionRules.Requests.Replies.id.session : HaleHistory.Keyed.Rule := HaleHistory.Keyed.direct

abbrev HaleTopics.Replies : HaleCore.Topic := 0

abbrev HaleTopics.Requests : HaleCore.Topic := 1

/-- Hale model claim (`c_0`).
```hale
routed: require no_silent_loss(topic Requests);
```
-/
theorem HaleClaims.Demo.routed : HaleCore.Claim.holds _root_.model (.noSilentLoss _root_.HaleTopics.Requests) := @_root_.c_0

/-- Hale model claim (`c_1`).
```hale
replies: require no_silent_loss(topic Replies);
```
-/
theorem HaleClaims.Demo.replies : HaleCore.Claim.holds _root_.model (.noSilentLoss _root_.HaleTopics.Replies) := @_root_.c_1

/-- Hale model claim (`c_2`).
```hale
once: require exactly_once(topic Requests, topic Replies, id, session);
```
-/
theorem HaleClaims.Demo.once : HaleHistory.Keyed.Checked _root_.HaleSessionRules.Requests.Replies.id.session := @_root_.c_2
````

For each request ID, the model counts reply publications. Before a completed
delivery the count is zero. After one or more completed deliveries the count is
one. This assumes a single live worker, serialized handling, sufficient ledger
space, and no interruption between publication and recording the ID. Subscriber
receipt and recovery after restart are separate obligations.

### 4.3 Target matrix for `wasm-runtime-keys.hl` versus fixed-key `session.hl`

Table 4.1 records every target strictly for source digest `06d5d066c1a6…`
(`wasm-runtime-keys.hl`) and claim ordinal `2` (`once`). On freestanding Wasm32
(`#2665`, `wasm_keyed.rs`), `--lean-artifact` decodes both `Gateway::send`
(`keyed-sender`) and `Worker::handle` (`keyed-handler`, `ledger.slot = "sent"`,
`storage = "set"`) at instruction level and binds ordinal `2` via `c_2_bytes`
(leaving route claims `[0, 1]` in `model_only_ordinals`); native ELF and Mach-O
targets remain open for runtime-keyed sets:

| Target (`06d5d066c1a6…`, ord. `2`) | Binary digest | Emitted theorem(s) | Explicit assumptions | Status (`e6fb7c945`) |
|---|---|---|---|---|
| **`ApplicationModel`** (`--lean-derive`) | N/A (*model*) | `HaleClaims.Demo.once` (`records_2`, `c_2`; + `routed`/`replies`; `term_proofs: [2]`) | Faithful front-end projection; single live worker; serialized `handle`; sufficient `Sent` capacity; no interruption between send and `insert`; local `session` | **Checked:** `lake build` (`lean4:v4.36.0`) |
| **Freestanding Wasm32** (`--target wasm32 --lean-artifact`) | *Unarchived host `.wasm` embedded in `Artifact.lean`* | Sender: `c_2_submit`, `c_2_arguments`, `c_2_queue`; Worker: `c_2_runs`, `c_2_possible`, `c_2_paired`; Binding: **`HaleLinked.Demo.once.c_2_bytes`** (`c_2_bytes`) | Validated Wasm module, defined accesses, non-aliasing receiver & queue copy, `4096 B` private shadow stack, arena calls preserving observations, intact subject data, local queue delivery without remote fanout, one live serialized receiver without reentry, private empty set, `Int` membership/insertion, no interruption between send and insert, paired queue copy & delivery | **Checked:** `lake build` (`lean4:v4.36.0`) + 4 valid-Wasm byte-tamper refusals in `wasm_session.rs` |
| **Linux x86-64 ELF** (`--lean-artifact`) | — (*open*) | *Open (`artifact` omitted; no `c_2_runs`)* | — | **Open:** native reader does not yet decode `@form(set)` membership/insertion |
| **macOS ARM64 Mach-O** (`--lean-artifact`) | — (*open*) | *Open (`artifact` omitted; no `c_2_runs`)* | — | **Open:** same native `@form(set)` gap as x86-64 |

**Separate, narrower three-target comparison (`session.hl`) and ISA instruction harnesses.**
Cross-ISA native and Wasm32 session proofs cover the narrower fixture
`tests/lean/verification/session.hl` (SHA-256 `c51600a4ed2d…`), where the only
key is `7`, the marker is `sent: Bool = false`, `on_unmatched` is `fail`, and
`once` is the sole claim (ordinal `0`). A Boolean slot cannot distinguish key
`7` from other keys, so `session.hl` cannot establish `wasm-runtime-keys.hl`'s
multi-key guarantee. For its single-key specification (`profile:
"hale-session-v1"`, `"evidence": "instruction-semantics"`), `--lean-artifact`
interprets the compiled wrapper across all three targets:

| Target (`c51600a4ed2d…`, ord. `0`, key `7`) | Binary digest | Artifact theorems | Concrete `"requires"` premises | Status (`cfa17bcf7b` / `091802fdb`) |
|---|---|---|---|---|
| **Linux x86-64 ELF** (portable, LLD & GNU ld) | *Unarchived host build* | `c_0_runs`, `c_0_abort` | Live session, exclusive handler, stable local route, successful arena and `lotus_bus_dispatch_keyed_fallible_flat` calls, ELF symbol map, admitted x86-64 semantics | **Checked:** `lake build` (`lean4:v4.36.0`) + 4 byte-tamper refusals in `session.rs` |
| **macOS ARM64 Mach-O** (Apple clang 21) | *Unarchived host build* | `c_0_runs`, `c_0_abort` | Same live-session, exclusive-handler, stable-route, and dispatch contracts under Mach-O symbol map and admitted ARM64 semantics | **Checked:** `lake build` (`lean4:v4.36.0`) + 4 ARM64 tamper refusals in `session.rs` |
| **Freestanding Wasm32** (`.wasm` in `Artifact.lean`) | *Unarchived host build* | `c_0_runs`, `c_0_serves`, `c_0_abort` | Validated Wasm v1 module, defined accesses, `4096 B` private shadow stack, stable subject/route/queue/serializer, canonical Boolean reads, live serialized receiver, stable marker, arena contracts, preserved shadow SP, private frame | **Checked:** `lake build` + `ingest-lean` root check + Wasm byte-tamper refusals in `wasm_session.rs` |

Underneath per-entry proofs, dedicated Lean operational harnesses on `091802fdb`
(`routines.lean`, `x86.lean`, `arm-command.lean`, `word-bits.lean`, `arena.lean`,
`wasm-allocator.lean`) check decoded machine instruction semantics directly via
`decide +kernel`, including ARM64 `CMP`/`TST`/`B.CC` flag branches, x86-64 32/64-bit
`AND`/`OR`/`JE` zero-flag branches (`#2674`, `#2678`), and 256-bit x86-64 AVX
`YMM0` load/store/clear semantics (`VMOVUPS` upper-lane zeroing vs. legacy
`MOVUPS`, `VZEROUPPER`, and `VZEROALL`).

### 4.4 Premise refutation (`HaleCounterexamples.Demo.once`), three-step audit, and TCB

**Removing `session` from `wasm-runtime-keys.hl`.** Deleting `, session` from
claim `once` (ordinal `2`) asks for
`require exactly_once(topic Requests, topic Replies, id)` across worker
restarts. With `session`, traces run against one live `Sent` set, so `insert`
blocks later duplicates. Without `session`, the transition system includes crash
recovery over volatile memory (`Storage := ⟨false,false⟩`: `retains = false`,
`atomicCommit = false`) under in-flight retries (`retryAfterRestart`). Since
`Keyed.recovery_iff` requires `retains = true ∧ atomicCommit = true`,
`hale verify` exits non-zero (`recovery counterexample for any id: deliver,
lose acknowledgement, restart with the private ledger cleared, retry. Two
replies are published`), marks ordinal `2` `"violated"` under `not_emitted`,
omits `HaleClaims.Demo.once`, and emits `counterexample_2` in `Proofs.lean`
alongside `HaleCounterexamples.Demo.once` in `Main.lean`:

````lean
-- Proofs.lean
open HaleHistory HaleHistory.Keyed in
theorem counterexample_2 :
    (∀ k, (Keyed.recover Keyed.direct ⟨false,false⟩
      (retryAfterRestart.map (Keyed.onlyKey k))).replies = [k,k]) ∧
    ¬ Keyed.recoveryOnce Keyed.direct ⟨false,false⟩ := by
  refine ⟨fun _ => rfl, ?_⟩
  rw [Keyed.recovery_iff]
  decide

-- Main.lean
/-- Counterexample to this Hale claim (`counterexample_2`).
```hale
once: require exactly_once(topic Requests, topic Replies, id);
```
-/
theorem HaleCounterexamples.Demo.once : type_of% @_root_.counterexample_2 := @_root_.counterexample_2
````

(The single-claim fixture `session.hl` emits `counterexample_0` for key `7`.)

**Three post-package audit and replay operations.**
`scripts/verification-coverage.py` (lines 22–116) separates three checks after
package emission:

1. **Generate the audit application:**
   `hale ingest-lean --fold-imports --package pkg --artifact app -o audit`
   checks `MANIFEST.json` file digests and `app`'s size/SHA-256, builds `pkg`,
   inventories selected roots into `audit/roots.txt` and `audit/coverage.json`
   (model `c_<n>`, `derivation_checked`, `c_<n>_runs`, counterexamples,
   `inferred_state`, method idempotency, and linked binding, entry,
   enclosing-caller, `command`, and `allocator` roots), and writes reachable
   declaration edges as `audit/main.hl`.
2. **Check dependency policies:**
   `hale verify audit/main.hl --lean replay --lean-derive --check-lean replay`
   checks five `forbid reaches` laws (`no_sorry`, `no_custom_axiom`,
   `no_native_decide`, `no_unsafe`, `no_hole`) and requires five emitted
   theorems with `not_emitted` empty. This inspects dependency edges only, not
   proof terms.
3. **Replay exported proof terms:**
   `lake env leanexport Main -- <roots> > proofs.jsonl` exports kernel proof
   bodies for every root in `coverage.json["roots"]`; the driver verifies every
   requested root has a non-null `thm.value` body (because `leanexport` can exit
   `0` when a name is missing) and replays `proofs.jsonl` with
   `lake env leanchecker --from-export proofs.jsonl` (`leanprover/lean4:v4.36.0`)
   and `lake env lean4lean --import proofs.jsonl` [@carneiro2024].

**Trusted computing base.** Four items remain trusted: (1) front-end extraction
from `.hl` source to `ApplicationModel`; (2) `whole_program = false` (linked
proofs check selected entries and tracked calls under `"requires"` contracts,
not startup-to-exit composition); (3) ELF/Mach-O symbol mapping, admitted
x86-64/ARM64/Wasm32 semantics, and remaining `"template"` records (§5.2,
Appendix B); and (4) `@ffi` calls and external brokers (`Hole` rows).

---

## 5. Empirical evaluation

### 5.1 Semantic-compression footprint and interactive telemetry (`depot`)

Semantic compression moves shared machinery out of per-application repositories
and into a reusable compiler and runtime; honest accounting must therefore track
both sides rather than pretending the machinery vanished. Table 5.1 separates
four quantities on `depot`—a multi-binary artifact and build-cache service built
in Hale (`10,087` LOC across `12` seeds at telemetry commit `af524fa` on
December 18, 2026; `16,658` LOC at `f0b7d46`):

| Accounting category (`depot` at `af524fa`) | Measured artifact / count | Independently maintained duplicates |
|---|---|---|
| **1. Handwritten application & domain code** | `10,087` `.hl` LOC across `12` seeds, `49` loci (`24` `@sealed`), `2` native binaries (`gateway`, `node`) | Single authored representation |
| **2. Declarative architecture & verification laws** | `11` cross-seed `constitution` laws + `@effects`, `@budget`, `@sealed`, `@form` bounds (`0` `hale verify` findings; `262/262` two-node Docker+NATS assertions) | **`0` lines** of separate TLA+/Lean spec models; **`0` lines** of handwritten proof scripts |
| **3. Compiler-derived integration & contracts** | Native binaries, arena/subregion lifecycles, typed `seam`/bus dispatch, synchronized `OpenAPI` / `MCP` / `JSON Schema` / `.proto` exports, replay hooks | **`0` hand-maintained** `.proto`/OpenAPI files; **`0` manual** `free` or borrow-lifetime annotations |
| **4. Shared compiler & runtime machinery** | `hale` compiler, `Lotus` deterministic runtime, `pond` post-quantum signing, `HaleCore`/`HaleHistory` Lean libraries | Amortized across all Hale applications (`voice`, `wand`, `depot`, verification corpus) |

**Interactive latencies during `c1`–`c35`.** Telemetry across all 35 consecutive
`wand` sessions (`18.17 h` combined LLM and tool wall time, `2,637` rounds) at
`af524fa` parses standalone invocations (excluding `&&`, `;`, `|` chains) and
inner exit codes through pipes. During `c1`–`c35`, `hale verify` runs Hale's
internal Rust `ApplicationModel` verifier (no `--lean` or `lake build` jobs ran
inside the interactive loop):

| Command | Standalone `n` (*all*) | Median | p90 | Standalone pass | Scope checked |
|---|---:|---:|---:|---:|---|
| `Toolchain::doc` (*embed/seed/std*) | `89` / `30` / `293` | `0` / `42` / `158 ms` | `0` / `108` / `221 ms` | `100.0%` | Handbook, local seed types, `std::*` signatures & `@effects` |
| `hale doc --sigs` | `7` (*11*) | `112 ms` | `213 ms` | `100.0%` | Compact package signature headers |
| `hale fmt` | `28` (*48*) | `122 ms` | `129 ms` | `100.0%` | Canonical formatting |
| `hale check` | `37` (*81*) | **`211 ms`** | `414 ms` | `43.2%` | Syntax, types, units, ownership, fallibility |
| `hale verify` (*internal*) | `40` (*191*) | **`419 ms`** | `631 ms` | `60.0%` | Architectural claims, `@sealed`, `@form` bounds, taint |
| `hale fleet check` | `2` (*22*) | `560 ms` | `612 ms` | `100.0%` | Cross-binary topic bindings & fleet topology |
| `hale test` | `74` (*102*) | `1.43 s` | `2.24 s` | `67.6%` | Compiled seed unit tests |
| `hale check --matrix .` | `3` (*75*) | `1.53 s` | `1.63 s` | `90.7%` (*all*) | Repository constitution matrix |
| `hale build` (*LLVM 18*) | `6` (*37*) | `2.44 s` | `3.56 s` | `100.0%` (*89.2% all*) | Native optimized binary |

**Pooled edit-cycle convergence.** Across the full unsplit 35-session corpus,
**`75` of `100` edit cycles** (from file edit to first passing qualifying gate
among `check`, `check --matrix`, `check --units`, `verify`, `test`, or `build`)
passed their first qualifying Hale check (`97 / 100` within three gates; mean
`1.44`):

| Corpus slice | Cycles (`n`) | 1st gate | $\le 2$ | $\le 3$ | Mean | Max | Median cycle | p90 cycle |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| **Pooled total (`c1`–`c35`, primary)** | **`100`** | **`75.0%`** (`75/100`) | `88.0%` | **`97.0%`** | **`1.44`** | `8` | `27.0 s` | `239.0 s` |
| Phase 1 (`c1`–`c17`, *descriptive*) | `72` | `73.6%` (`53/72`) | `86.1%` | `95.8%` | `1.50` | `8` | `28.6 s` | `243.3 s` |
| Phase 2 (`c18`–`c35`, *descriptive*) | `28` | `78.6%` (`22/28`) | `92.9%` | `100.0%` | `1.29` | `3` | `27.0 s` | `120.9 s` |

Only the pooled `75 / 100` rate is used as an empirical claim: the `5.0`-point
difference between `c1`–`c17` (`53/72`) and `c18`–`c35` (`22/28`) is
indistinguishable from binomial sampling variation (two-sided Fisher's exact
$p = 0.80$), and task mix, codebase size, embedded `0 ms` documentation, and
workflow prompts co-varied after `c17` without experimental control. Syntax
errors accounted for `5.8%` of failed tool calls; the rest were type, effect,
claim, boundedness, or unit-test failures across tools spanning `211 ms` to
`2.24 s`. Together, Hale's compiler, verification, test, build, and
documentation tools accounted for `2.56%` (`0.47 h`) of recorded wall time
(`96.2%` / `17.48 h` in LLM inference).

**Offline Lean timings.** Emitting a Lean package (`--lean`) takes under a
second, whereas `lake build`, `--lean-artifact` decoding, and dual-kernel replay
take seconds to tens of seconds: `~3 s` on the 8-claim `pilot.hl` package,
`14.3 s` standalone (`18.5`–`23.3 s` under parallel load) on `wide.hl`'s
4,096-key proof, and `~60 s` for `--lean-derive` over a `DNA` tree (`#2570`–`#2571`).
Separate corpus-wide latency distributions for emission, `lake build`, artifact
checking, and term replay remain to be archived.

### 5.2 Historical verification sweeps and `#2555` corpus expansion

`scripts/verification-coverage.py` globs top-level `tests/lean/verification/*.hl`
files. Across all fixtures, **author-written Lean proof-script LOC for `.hl`
claims is `0`**. Because the directory expanded rapidly from `14` `.hl` files in
Run A (2026-12-21) and `19` in Run B (2026-12-21) to `112` on `cfa17bcf7b` and
**`169` `.hl` fixtures (plus `41` standalone `.lean` ISA/allocator/math
harnesses and the `./deflate` and `./qualified_calls` modules)** on `e6fb7c945`
(2026-12-25, `#2555` mainline), Table 5.2 pins each completed sweep separately
from the active `#2555` census (exact fixture lists, commands, and Run B's
zero-remainder reconciliation between `59`/`60` claim ordinals and `57`/`55`
evidence records appear in Appendix B):

| Run ID & date | `hale` commit | Fixtures (*author proof LOC*) | Model & linked claim ordinals | Policy audits (`5` laws) | Dual-kernel term replay (`leanchecker` + `lean4lean`) |
|---|---|---|---|---|---|
| **Run A** (`2026-12-21`, `#2571`) | `e0e8ad87ba` (*merged `6ce6b24718`*) | `14` `.hl` (`59` claims; **`0` proof LOC**) | `53 / 59` model (`6` intentional open controls; `14` `derivation`, `4` `runs`); +`2` linked `ordinary.hl` (`6/6`) | **`14 / 14`** (+`2 / 2` `ordinary.hl`) | **`14 / 14` pkgs, `71 / 71` roots** (+`2 / 2` linked `ordinary.hl`, `15 / 15` roots each) |
| **Run B-native** (`2026-12-21`, `#2544`) | `c882cf4bb1` (`spike/verification-claims`) | `18 / 19` `.hl` (`68` claims; excl. `quote.hl`; **`0` proof LOC**) | `62 / 68` model (`6` open); **`59 / 68` linked** (`3` `logging` model-only) $\leftrightarrow$ **`57` records** (`47` interp + `10` tmpl; `0` unknown); `28/28` call sites; `16/16` receivers | **`18 / 18`** (`lake build` + 5-policy replay) | *Checked on `ordinary.hl` & `#2568`–`#2577` (full 18-pkg archive pending)* |
| **Run B-wasm32** (`2026-12-21`, `#2544`) | `c882cf4bb1` (`spike/verification-claims`) | `18 / 19` `.hl` (`66` claims; excl. `logging.hl`; **`0` proof LOC**) | `60 / 66` model (`6` open); **`60 / 66` linked** (`0` model-only) $\leftrightarrow$ **`55` records** (`47` interp + `8` tmpl; `0` unknown); `28/28` call sites; `16/16` receivers | **`18 / 18`** (`lake build` + 5-policy replay) | *Checked on Wasm `ordinary.hl` (full 18-pkg archive pending)* |
| **`#2555` two-lane mainline** (`2026-12-25`) | `e6fb7c945` (`hale 0.57.0`) | `169` `.hl` + `41` `.lean` + `deflate/` (**`0` `.hl` proof LOC**) | *Spans all 14 domains in Table 3.1 across M0–M4b (`retry API`, `expression compiler`, `zlib`, `ray tracer`, `quantized inference + @ffi accelerator`, symbolic `Main.lean`); archival `--linked --replay-terms` sweep queued on `#2555` close* | — | — |

---

## 6. Analytical model: multiperspective stability as capacity allocation

Having established what Hale derives and verifies (§§2–5), we connect single-source
derivation and zero-script verification to a capacity-allocation cost model,
separating established information-theoretic theorems, algebraic consequences of
an explicit cost function, and empirical hypotheses
[@rook2026convergence; @rook2026framework; @rook2026blindness].

### 6.1 Simultaneous capacity span versus lifetime formalization amortization

Simultaneous attachment capacity and cumulative lifetime reuse live in different
units and must not be conflated. Let $m \in \mathbb{N}$ count **concurrent child
attachments** under an instantaneous capacity budget, and let $N \in \mathbb{N}$
count **cumulative interactions** across an interface's lifetime.

**Simultaneous attachment span.** Let a coordinating locus $L$ hold
instantaneous budget $B \ge 0$ (bits per coordination cycle). Let $c > 0$ be the
per-child charge (bits/cycle) when $L$ tracks full task-relevant child state,
$\sigma \ge 0$ the charge when $L$ reads only a formal interface summary, and
$\varphi \in [0, 1]$ the summary share, with blended charge
$w(\varphi) = (1-\varphi)c + \varphi\sigma > 0$. Under additive per-child load
(`A1`), linear interpolation (`A2`), and hard budget $B$ (`A3`), the continuous
span bound $k_{\max}(\varphi)$ and greatest whole attachment count
$m_{\max}(\varphi)$ satisfy

$$
k_{\max}(\varphi) = \frac{B}{(1-\varphi)c + \varphi\sigma}, \qquad m_{\max}(\varphi) = \big\lfloor k_{\max}(\varphi) \big\rfloor. \qquad \text{(1)}
$$

`HaleCore.Budget.limit_iff` and `sharp` (`Language/Budget.lean`, `#2568`) prove
in exact rational arithmetic over $B, c, \sigma \ge 0$, $\varphi \in [0, 1]$,
$w(\varphi) > 0$ that $m_{\max}(\varphi)$ fits within $B$ and
$m_{\max}(\varphi) + 1$ exceeds it.

**Time-sharing achievability (established mathematics).** Map each concurrent
child to an $n$-symbol block from a memoryless source under an additive
per-letter distortion $d$ with Shannon rate–distortion curve
$R(D) = \min I(X; \hat{X})$ [@shannon1959; @coverthomas2006]. With $c = nR(D_0)$
at native resolution $D_0$ and $\sigma = nR(D_f)$ at summary tolerance
$D_f > D_0$, $k_{\max}(\varphi)$ in (1) is an exact time-sharing achievability
bound over $\lbrace D_0, D_f \rbrace$ [@rook2026blindness, Theorem 1]. By
convexity of $R(D)$, $k_{\max}(\varphi)$ lower-bounds
$B / nR((1-\varphi)D_0 + \varphi D_f)$ on $\varphi \in (0, 1)$ and equals it at
$\varphi \in \lbrace 0, 1 \rbrace$.

**Lifetime setup amortization ($\varphi$-bimodality) and why collapsing $\iota$ matters.**
Now track one interface across $N \ge 0$ cumulative uses (edits, calls, or proof
applications). Let $c, \sigma \ge 0$ measure per-use coordination work (work
units/use). Let $\iota_{\text{raw}} > 0$ measure one-time setup effort (schema,
glue, specification model, or proof script) required whenever $\varphi > 0$,
converted to per-use work units by an explicit exchange rate $\lambda > 0$ via
$\iota = \lambda \iota_{\text{raw}} > 0$. Under fixed setup cost and linear
per-use accumulation (`A4`), total horizon work is

$$
R(\varphi; N) = N\big[(1-\varphi)c + \varphi\sigma\big] + \iota \mathbf{1}[\varphi > 0] = Nc - N\varphi(c-\sigma) + \iota \mathbf{1}[\varphi > 0]. \qquad \text{(2)}
$$

Minimizing $R(\varphi; N)$ over $\varphi \in [0, 1]$ for $\iota > 0$ splits into
two cases.

**Case 1 — No per-use savings ($c \le \sigma$).** Here $-N\varphi(c-\sigma) \ge 0$
while $\iota > 0$, so $\varphi^* = 0$ is uniquely optimal for all $N \ge 0$; no
finite threshold exists.

**Case 2 — Positive per-use savings ($c > \sigma$).** Every interior
$\varphi \in (0, 1)$ is strictly dominated, paying full setup $\iota$ for
fraction $\varphi$ of the savings [@rook2026framework, §4]. Only
$\varphi \in \lbrace 0, 1 \rbrace$ can be optimal, separated by

$$
N^* = \frac{\iota}{c - \sigma} \qquad (c > \sigma, \quad \iota > 0). \qquad \text{(3)}
$$

Here $\varphi^* = 0$ for $N < N^*$; $\varphi = 0$ and $\varphi = 1$ tie at
$N = N^*$ ($R(0; N^*) = R(1; N^*) = N^* c$); and $\varphi^* = 1$ for $N > N^*$,
i.e., integer uses $N \ge \lfloor N^* \rfloor + 1$.

**Derivation versus empirical hypothesis—semantic compression as the compiler's lever.**
Equation (3) follows algebraically from (2); whether real software workflows
obey step setup cost $\iota \mathbf{1}[\varphi > 0]$ and linear marginal savings
$c - \sigma$ is an empirical hypothesis. In conventional formal verification,
authors must maintain a separate specification model and write manual tactic
scripts, making $\iota$ large enough that $N^*$ exceeds the lifetime edit count
of ordinary application code (leaving verification confined to high-reuse
kernels and cryptographic primitives). Semantic compression (§§2–4) attacks both
the numerator $\iota$ and the unformalized per-edit fan-out cost $c$: deriving
wire contracts, lifecycle safety, and Lean proofs from one declaration drives
author-side $\iota$ down toward the cost of writing a one-line claim, while §7
amortizes offline discovery across future builds whose reuse exceeds the
post-tax threshold.

### 6.2 Per-channel decomposition

Splitting an attachment into directed channels
$d \in \lbrace \text{forward}, \text{reverse} \rbrace$ gives the continuous
bound

$$
k_{\max} = \frac{B}{\sum_d \big[(1-\varphi_d)c_d + \varphi_d\sigma_d\big]}. \qquad \text{(4)}
$$

Under (2) applied per channel, each direction chooses
$\varphi_d \in \lbrace 0, 1 \rbrace$ independently [@rook2026framework, §4.3].
Conventional signatures type forward arguments ($\varphi_f = 1$) while leaving
reverse effects—blocking I/O, arena retention, transport failure—informal
($\varphi_r \approx 0$); Hale's `@effects`, `@budget`, and `seam` rules raise
$\varphi_r \to 1$. Between search and a proof kernel (§7), the same split pairs
an unconstrained proposal channel ($\varphi_{\text{propose}} = 0$) with a formal
acceptance gate ($\varphi_{\text{accept}} = 1$).

### 6.3 Interface blindness, computational cost, and terminal-depth physics

**Markov factorization (established mathematics).** In Hale's locus tree, a
parent reads only the exposed interface $E(\text{child})$ (*E-closure*). For
joint child state $X$ and any parent readout $g$ factoring through $E(X)$,
$X \to E(X) \to g(X)$ is a Markov chain, so by the data-processing inequality
[@coverthomas2006; @rook2026blindness, Theorem 2]

$$
I\big(X; g(X)\big) \le I\big(X; E(X)\big) = H\big(E(X)\big). \qquad \text{(5)}
$$

Equitz and Cover [@equitzcover1991, Theorem 2] showed that a coarse-to-fine
description of a probabilistic source $X \sim P_X$ under distortions $(d_1, d_2)$
achieves $R(D)$ at both stages simultaneously iff its optimal test channels are
Markov-compatible (which holds unconditionally for finite alphabets under 0–1
Hamming distortion; @rook2026blindness, Theorem 4). Treating multi-stage compiler
typing as Equitz–Cover refinement is a **conjectural analogy** unless an
explicit state prior $P_X$, distortion pair $(d_1, d_2)$, and test channel are
specified. Machine floating-point words (`binary64`) also form a finite
$2^{64}$-element alphabet; their rewrite hazards come directly from
non-associative rounding rather than alphabet size (§7.3).

**Information cost versus computational cost.** Bounding interface entropy
$H(E(X))$ in (5) bounds state coupling for callers, *not* the computation
required to evaluate or prove a claim across that interface. A 64-bit signature
or one-line algebraic law carries small entropy yet may require exponential
proof search or billions of operations. Formal interfaces ($\varphi = 1$) keep
caller coordination bounded; §7 addresses the computation inside the boundary.

**Terminal-depth physics.** Decomposition down a locus tower ends at
*Mechanism-1* substrate parameters [@rook2026framework, §3.1]: 64-bit
two's-complement wrapping, byte offsets, ELF/Mach-O/Wasm32 instruction
encodings, and bus latencies. Because a portable model (`I1`) sees target facts
only through explicit target parameters (`I2`) and hypotheses
[@rook2026blindness, Theorem 3], end-to-end assurance requires per-artifact
machine checks (§4.3) and target cost models (§7.3).

---

## 7. Proposal: a small math model in the optimizer

*Status: proposed architecture and preliminary micro-trials; not deployed in the
compiler.*

Having eliminated redundant software descriptions across an application (§§2–5),
the next bottleneck is eliminating redundant mathematical search across builds.
Bounding interface entropy $H(E(X))$ (§6.3) does not bound the search needed to
prove obligations or schedule instructions inside a module. Over
`ApplicationModel`, the per-channel split
($\varphi_{\text{propose}} = 0, \varphi_{\text{accept}} = 1$; §6.2) supports an
internal search engine under one rule:

> **Optimizer design rule.** *Approximate search may decide where to spend
> computation. A checked derivation decides which facts are available and which
> program changes are legal.*

The retained offline artifact acts as **a small symbolic math model inside the
optimizer**: offline discovery builds it, memory-mapping a domain-sharded
snapshot loads it, and sparse three-view joins query it, with inspectable typed
signatures, derivation DAGs, and cost records in place of floating-point
weights.

```text
 DISCOVERY, OFFLINE                        APPLICATION, LIVE

 permitted declarations & derivations      Hale source     Lean statements
                 |                             |                 |
        typed normalization             ApplicationModel  typed projection
                 |                             +--------+--------+
        moves & net-value cuts                          |
                 |                             scoped obligations
        three indexed views                             |
                 |                                      v
       frozen move snapshot --------------> candidate retrieval (joins)
                                                        |
                                             3-view (V, C, D) readout
                                                        |
                                           +------------v-------------+
                                           | exact scoped matching,   |
                                           | proof build & kernel chk |
                                           +-----+--------------+-----+
                                                 |              |
                                       checked facts   validated rewrites
                                       (next round)             |
                                                    target lowering & link
                                                                |
                                                   artifact & evidence log
```

### 7.1 Moves, composition, and ex-ante discovery versus ex-post retention

A **Move** packages scoped `parameters`, ordered `requires` premise slots and
side conditions, a `yields` conclusion or rewrite, `constraints` (repeated
variables, non-aliasing, effects, bounds), checked `derivations`, and cost
`estimates`. Composing a verified multi-step DAG behind one E-closed Move
interface collapses equivalent internal proof orders (the *jumping-jack
problem*) during retrieval while keeping constituent steps for replay.

Fix a workload accounting horizon $H$ containing $\mathbb{E}[N_H]$ anticipated
obligations across future builds, with all costs in common solver/checker work
units. Deciding to *search* for a Move and deciding to *keep* an already-found
Move have different baselines:

**1. Ex-ante discovery (before search runs).** Paying $\iota_{\text{discover}}$
offline work units to find a cut, $\iota_{\text{index}}$ to index it,
$\iota_{\text{storage}}(H)$ to store it, and $\iota_{\text{lookup tax}}(H)$ in
cumulative slowdown added to unrelated lookups over $H$ beats online
reconstruction $c_{\text{reconstruct}}$ (with replay cost
$\sigma_{\text{use}} < c_{\text{reconstruct}}$) only when

$$
\mathbb{E}[N_H]\big(c_{\text{reconstruct}} - \sigma_{\text{use}}\big) > \iota_{\text{discover}} + \iota_{\text{index}} + \iota_{\text{storage}}(H) + \iota_{\text{lookup tax}}(H). \qquad \text{(6a)}
$$

When $\iota_{\text{discover}} \ge c_{\text{reconstruct}}$ (e.g., $10^6$ units of
offline search plus $10^2$ of replay versus $10^6$ of online reconstruction),
**one use ($\mathbb{E}[N_H] = 1$) cannot satisfy (6a)** if discovery is charged
to that use ($10^6 - 10^2 < 10^6$). Ex-ante search needs $\mathbb{E}[N_H] > 1$
or a cheaper offline work rate $\lambda < 1$ (§6.1).

**2. Ex-post retention (after a derivation is found).** Once a proof or rewrite
has already been constructed—during an ordinary build or a completed offline
pass—$\iota_{\text{discover}}$ is sunk. Retaining the cut over horizon $H$
requires positive post-discovery net value:

$$
\text{net retention value}(\text{cut}; H) = \mathbb{E}[N_H]\big(c_{\text{reconstruct}} - \sigma_{\text{use}}\big) - \iota_{\text{index}} - \iota_{\text{storage}}(H) - \iota_{\text{lookup tax}}(H) > 0. \qquad \text{(6b)}
$$

Under (6b), an expensive already-found derivation ($c_{\text{reconstruct}} = 10^6$,
$\sigma_{\text{use}} = 10^2$) with small indexing, storage, and congestion cost
is worth retaining even for one future rebuild ($\mathbb{E}[N_H] = 1$), while
shallow helpers with small $c_{\text{reconstruct}} - \sigma_{\text{use}}$ fail
(6b) once $\iota_{\text{lookup tax}}(H)$ is charged—consistent with the
single-use lemma degradation measured by Berlot-Attwell, Rudzicz & Si
[@berlotattwell2024].

### 7.2 Three-view projections, slot-preserving joins, and zero-check boundaries

Irregular graphs stay addressed by ID while regular features project onto
**Structure** (normalized heads, repeated-variable shapes `Q(x, x)`, arities,
paths), **Semantics** (qualified symbols, word widths/signedness, units,
binders), and **Applicability** (in-scope premises and producer signatures). Let
$O[i, h]$ mark Move $i$ producing signature $h$ and $R[j, s, h]$ mark **premise
slot $s$** of Move $j$ requesting $h$:

$$
\text{possible}[i, j, s] = \bigvee_h \big(O[i, h] \wedge R[j, s, h]\big). \qquad \text{(7)}
$$

Keeping slot $s$ prevents merging distinct premises on multi-premise rules. A
dense four-byte pair table over $10^6$–$10^7$ pattern IDs would require tens to
hundreds of terabytes before slots or views, so storage uses sparse postings,
selective-first intersections, and paged domain shards with project-local
overlays.

For $r \ge 0$ requested checks, $k$ known/evaluated checks ($0 \le k \le r$),
and $m$ mismatches ($0 \le m \le k$), each view reports disagreement $V$,
coverage $C$, and ordered discrepancies $D$:

$$
V = \begin{cases} m / k & \text{if } k > 0, \\ \bot \text{ (undefined)} & \text{if } k = 0, \end{cases} \qquad C = \begin{cases} k / r & \text{if } r > 0, \\ \bot \text{ (undefined)} & \text{if } r = 0. \end{cases} \qquad \text{(8)}
$$

Leaving $V$ undefined at $k = 0$ and $C$ undefined at $r = 0$ prevents empty
views from reading as zero disagreement or full coverage; $D$ names missing
slots and sort mismatches without weakening claims.

### 7.3 Wrapping-`u64` reduction versus IEEE-754 `Float` non-associativity

Optimization uses the same Move engine as proof search but commits a rewrite
only when deployment net benefit
($\text{executions} \times \Delta\text{runtime} - \Delta\text{compile/verify}$)
is positive. Parallelizing or vectorizing a sequential fold over an immutable
slice of wrapping `u64` words requires six linked obligations: (1) $\bmod 2^{64}$
associativity and identity; (2) exact slice partition and tail bounds (**sum
wrapping never licenses index or pointer wrapping**); (3) locus ownership and
buffer survival across workers; (4) target-local (`I2`) transfer and sync cost
gain; (5) linked instruction/ABI correspondence (§4.3); and (6) non-duplicating
fallback.

Replacing wrapping `u64` with IEEE-754 `binary64` (`Float`) blocks obligation
(1) directly because **rounded floating-point addition is not associative**. In
`binary64` round-to-nearest, ties-to-even:

$$
\big(2^{54} + (-2^{54})\big) + 1 = 0 + 1 = 1 \ne 0 = 2^{54} + (-2^{54}) = 2^{54} + \big((-2^{54}) + 1\big),
$$

because at $2^{54}$ one ulp is $2$, so $(-2^{54}) + 1$ rounds to-even back to
$-2^{54}$. Regrouping `Float` terms changes results on valid inputs unless the
claim explicitly relaxes bitwise equality to an error bound. Adding a bus send
inside the loop likewise requires a trace-commutativity proof on the owning
`locus`.

### 7.4 Preliminary micro-trials and five falsification gates

Four small trials (through December 23, 2026) bound search overhead and confirm
that GPU execution is not yet justified:

| Trial | Measurement | Scope & design consequence |
|---|---|---|
| **Historical source index** (`102` queries) | `0.447 s` indexed vs. `46.88 s` scan; `88/102` empty buckets; `2` parser-artifact hits | Measures lookup latency and **empty-bucket sparsity** (not recall, which requires labeled relevant candidates per query); motivates typed ingestion (§2.1, §3.4) |
| **Cap-bounded scoring** (`14` synthetic goals, `256` vs. `2,048` work units) | At `256`: plain `8/14`, rare-premise `9/14`, **eager scoring `0/14`**; at `2,048`: all `10/14` | Isolates **per-query scoring overhead under a work cap**; does *not* test multi-query break-even (6a)/(6b), which requires build cost, reuse counts, and marginal savings |
| **Endpoint direction** (`29` goals at `2,048` units) | Rare-endpoint probing visited `36` candidates vs. `70` fixed forward; both solved `24/29`, no wall-time gain | Candidate-count drops do not guarantee wall-time wins once selection and replay are charged |
| **Producer slots in $D$ vs. entropy gates** (`256` & `2,048` units) | Retaining producer-slot prerequisites in $D$ unstuck a multi-premise route; entropy ($H$) + Jensen–Shannon ($H+J$) tied fixed order at higher cost | Structured discrepancies $D$ preserve prerequisite edges lost by scalar $(V, C)$ dispersion |

Testing multi-query break-even
$T_{\text{indexed}} = T_{\text{build}} + S T_{\text{load}} + N(T_{\text{retrieve}} + T_{\text{score}} + T_{\text{match}} + T_{\text{replay}}) < N(T_{\text{search}} + T_{\text{replay}})$
and (6b) requires measuring $T_{\text{build}}$, $T_{\text{load}}$, reuse counts
$N_H$, and marginal savings on real packages across five ordered gates:
(1) matched `256`/`2,048`-unit controls preserving negative results;
(2) repeatable net wall-time gain (including build, load, reuse counts, and
marginal savings) under **donor-removal and reuse-disabled ablations**;
(3) beating an indexed sparse CPU baseline end-to-end before keeping any GPU
path; (4) an end-to-end verified optimization with a failing mutation control,
second reuse site, and measured workload speedup; and (5) external replay by a
pinned prior compiler before recursive self-optimization.

---

## 8. Positioning, related work, open problems, and conclusion

### 8.1 Contemporary positioning and related work

Recent verified systems languages optimize different points in the trade-off
between author effort, architectural scope, and backend assurance:

| Dimension | CompCert / CakeML [@leroy2009; @kumar2014] | Verus / Dafny [@lattuada2023; @leino2010] | Rattle [@rattle2026] | Hale (`v0.56.0` / `e6fb7c945`) |
|---|---|---|---|---|
| **Primary optimization target** | Once-verified compiler backend | SMT-assisted deductive program proofs | Dependent-type systems code + verified x86-64 backend | Semantic compression (minimize authored stack & proof LOC) under kernel-checked compositional evidence |
| **Author proof-script burden** | Manual Coq / HOL4 proofs for application logic | Ghost code, loop invariants, lemma annotations | AnTT types & multi-round proof obligations | **`0` proof-script lines** in supported domains (predicates state properties, never tactics) |
| **Multi-binary topology & wire derivation** | Outside compiler scope | Outside verifier scope | Single-process focus | First-class (`ApplicationModel` loci, topics, seams, OpenAPI/MCP/`.proto`, replay) |
| **Machine-code assurance** | End-to-end verified compiler passes | Trusts Rust / target backend | End-to-end verified optimizing x86-64 backend | Per-entry ELF/Mach-O/Wasm32 translation validation (`whole_program = false`; front-end trusted) |
| **External proof kernel** | Coq / HOL4 | SMT (Z3) trusted | AnTT checker | Bidirectional Lean 4 (`ingest-lean` + `leanchecker` + `lean4lean`) |

Rattle's verified optimizing backend and CompCert/CakeML's end-to-end pass
proofs provide stronger whole-compilation guarantees than Hale's per-entry
translation validation; Hale explores the complementary question of how much
implementation glue and proof authoring can be eliminated across multi-binary
systems while still exporting kernel-checked model and entry-level binary
evidence.

- **Multi-view consistency.** *ViewPoints* [@finkelstein1992], *Orthographic
  Software Modeling* around a *Single Underlying Model* [@atkinson2010], and
  bidirectional lenses [@foster2005] synchronize architectural and DSL views;
  Hale derives both executable systems artifacts and Lean 4 obligations from one
  typed `ApplicationModel`.
- **Binary translation validation and Lean verification.** Pnueli, Siegel &
  Singerman [@pnueli1998], Necula [@necula2000], Sewell, Myreen & Klein
  [@sewell2013] on seL4, and Alive2 [@lopes2021] validate compiled artifacts. In
  Lean 4, Aeneas [@ho2022] translates safe Rust for interactive proofs,
  `lean4lean` [@carneiro2024] implements the Lean kernel in Lean, `Talos`
  [@talos2025] and `SpecTec` [@spectec2026] formalize WebAssembly verification,
  and `Trivet` [@trivet2026] uses LLMs to fill Lean refinement holes for single
  LLVM IR functions. Hale pairs sub-second internal checks (`211 ms` `check`,
  `419 ms` `verify`) during editing with deterministic, zero-LLM emission of
  Lean 4 model and supported ELF/Mach-O/Wasm32 entry proofs.
- **Regions, actors, topology, and replay.** Lexical regions [@tofte1997], actor
  supervision and deny capabilities [@armstrong2003; @clebsch2015],
  deployment-separated services [@ghemawat2023], and deterministic replay
  [@ocallahan2017] address single axes; Hale unifies them so single-owner arenas
  and effect frontiers structure replay inputs and proof obligations together.
- **Superoptimization, equality saturation, library learning, and sparse rule
  joins.** Massalin [@massalin1987] and `STOKE` [@schkufza2013] established
  propose/verify superoptimization; `Herbie` [@panchekha2015] and `Exo`
  [@ikarashi2022] separate numerical regimes or schedules from equivalence
  checks; `egg` [@willsey2021] and `egglog` [@zhang2023] join equality
  saturation with Datalog; and `Aqueduct` [@ye2026aqueduct] translates
  C/C++/Go/Rust into native Lean 4 for agentic optimization. `DreamCoder`
  [@ellis2021], `Stitch` [@bowers2023], and `Babble` [@cao2023] extract
  equational libraries, while Berlot-Attwell, Rudzicz & Si [@berlotattwell2024]
  exposed single-use bloat under compute-matched budgets, motivating (6a)–(6b);
  `GraphBLAS` [@kepner2016] and `TensorLog` [@cohen2020] formalize sparse matrix
  rule joins, and `Loogle` [@breitner2023], `LeanDojo` [@yang2023], and
  `Sledgehammer` [@blanchette2016] precede §7.2–§7.4's slot-preserving three-view
  retrieval and budgeted premise selection.

### 8.2 Open problems

Five problems remain open: (1) native x86-64/ARM64 `--lean-artifact` proofs for
runtime-keyed `@form(set)`/`@form(hashmap)` handlers (bringing native parity to
`wasm-runtime-keys.hl`; §4.3) and `whole_program` startup-to-exit composition;
(2) archiving the full `--linked --replay-terms` bundle (with pinned
`leanexport` and `lean4lean` revisions and separate emission, `lake build`,
artifact, and replay latency distributions) once `#2555` closes across the
`169`-fixture `e6fb7c945` corpus; (3) matched-control full-application
comparisons quantifying semantic-compression ratios (maintained description size,
independent edit sites per change, and defect escape) against conventional
stacks; (4) passing Gate 2 donor-removal ablations on real proof and
optimization workloads; and (5) discharging end-to-end §7.3 optimizations with
linked target proofs and mutation-failure tests.

### 8.3 Conclusion

Software engineering repeats overlapping semantic facts across code, schemas,
lifecycle plumbing, formal models, and proof scripts, paying both the authoring
cost of those duplicates and the perspective-drift cost when they diverge.
Semantic compression—expressing shared structure once in `ApplicationModel`
under *every state has one owner* and *a predicate specifies a property, never a
proof strategy*—lets one compiler derive native and WebAssembly execution,
sub-second interactive architectural checks (`211 ms` `check`, `419 ms`
`verify`), and zero-script Lean 4 model and per-entry machine proofs checked
offline by independent kernels. In the capacity-allocation model, collapsing
that author-side setup cost $\iota$ is what moves formal verification across its
lifetime break-even threshold for everyday systems code; at the optimization
frontier, the same typed boundary defines the cut needed to retain verified
mathematical moves whose reuse repays their indexing and lookup tax.

---

## References

::: {#refs}
:::

---

## Appendix A. Projected systems surfaces (`v0.56.0` / `cfa17bcf7b`)

Capabilities projected from `ApplicationModel` (§2.1) without external IDL
compilers or runtime garbage collection:

| Surface | Declaration / Flag | Implemented guarantee (`v0.56.0` / `cfa17bcf7b`) |
|---|---|---|
| **Lifecycle effect phases** | `@phase_effects(birth: {alloc}, run: {})` | Checks startup-only allocation and zero steady-state allocation across `birth`, `accept`, `release`, `run`, `drain`, `dissolve` |
| **Units & secret taint** | `ByteCount`, `Duration`, `Decimal<18>`, `distinct`, `@sealed` `Credential` | Rejects unit/ID mixing statically; confines raw secrets to single-statement boundaries outside logs and wire types |
| **Seams & in-process pools** | `seam`, `intra_process::Rpc`, `api::Address` | Exhaustive routing over `Answer`, `Error`, `Refusal`, `ServerError`, `Lost`; deadlock-checked `Address` graphs; `9.95 µs` inline RPC |
| **Zero-copy shared rings** | `shm_ring` (`where intra_machine, zero_copy`), `Drain<T>`, `ring_layout` | Lock-free co-located process rings and checked foreign layouts without serialization copies |
| **Freestanding WebAssembly** | `hale build --target wasm32` | Direct `.wasm` + `.mjs` emission without `Emscripten` or `wasi-sdk`; capability gate rejects POSIX process/fs syscalls |
| **Constitutions & API bundles** | `constitution`, `hale check --matrix .`, `hale api export --check` | Enforces cross-seed RBAC and emits synchronized `OpenAPI`, `MCP`, `JSON Schema`, and `.proto` contracts |
| **PQ signing & topology diff** | **ML-DSA-65**, **`X25519MLKEM768`** (`pond`), `hale iris --diff` | Post-quantum release and `fleet` verification; live runtime topology diffing against the compiled model |
| **Governed organisms** | `dna::Dna`, `hale habitat` (*Companion draft*) | Digest-pinned `PURPOSE`, `law_touched` human Board escalation, signed Postgres records, and Vault `Skin` isolation |

---

## Appendix B. Historical verification sweep inventories and ordinal-to-record reconciliation

**Exact fixture lists, commands, and toolchains (§5.2).** Run A's 14 files (`59`
claims): `contracts` (`7`), `delivery` (`8`), `invoice` (`6`), `ledger` (`3`),
`linear` (`1`), `logging` (`3`), `obligations` (`6` intentional open controls),
`ordinary` (`6`), `progress` (`2`), `recurrence` (`2`), `scoreboard` (`4`),
`session` (`1`), `state` (`2`), `values` (`8`), run via
`python3 scripts/verification-coverage.py --hale ./target/release/hale --jobs 2 --replay-terms target/ingest-term-sweep`
on Linux x86-64 under `leanprover/lean4:v4.36.0` (with host `leanexport` and
`lean4lean`, exact external binary revisions unrecorded). Run B added
`normalize` (`2`), `packed` (`4`), `paired` (`2`), `quote` (`1`, `@ffi("js")`),
and `retry` (`1`) (`69` claims total) and ran
`python3 scripts/verification-coverage.py --hale ./target/release/hale --linked --target-cpu portable results`
under LLVM 18 / LLD, freestanding Wasm32, and `leanprover/lean4:v4.36.0` (raw
`results/*.json` summarized in PR `#2544`, not committed to git; `0` packages
had `whole_program = true`).

**Reconciling claim ordinals (`59` / `60`) with evidence records (`57` / `55`) in Run B (`c882cf4bb1`).**
In `package.rs` (lines 120–158), `linked_claims` counts source `claims` ordinals
in `artifact.bindings`, whereas `evidence` counts `artifact.entries`,
`artifact.command`, and `artifact.allocator` records:

| Run B (`c882cf4bb1`) category | x86-64 ordinals | x86-64 records (`interp + tmpl`) | Wasm32 ordinals | Wasm32 records (`interp + tmpl`) | Delta (`records - ordinals`) |
|---|---:|---:|---:|---:|---|
| **Claimed free & string functions** (`10` files) | `42` | `23` (`21 + 2` scratch) | `42` | `23` (`23 + 0`) | **$-19$:** shared entries (`6` claims on `ordinary::quote`, `5` on `invoice::invoice`, etc.) |
| **Mutating receiver loci** (`5` files) | `8` | `16` (`16 + 0`) | `8` | `16` (`16 + 0`) | **$+8$:** `1` locus claim emits `1` `hale-receiver` entry per method (`16` methods) |
| **Keyed session handlers** (`session`, `retry`) | `2` | `2` (`0 + 2`*) | `2` | `2` (`0 + 2`*) | **$0$:** `1` ordinal and `1` `keyed-handler` entry each (*interpreted in `#2588`/`#2665`*) |
| **Entry-less `bindings`** (`ledger` `2`, `packed` `4`, `values` `1`; +`quote` `1` Wasm) | `7` | `0` | `8` | `0` | **$-7$ native / $-8$ Wasm:** unsigned field-load bindings & `wasm32-env-notify-v1` add `0` `entries` |
| **Non-ordinal records** (`2` callers `charge`, `best`; `6` `command` proofs; `session`+`retry` `allocator`) | `0` | `16` (`10 + 6`) | `0` | `14` (`8 + 6`*) | **$+16$ native / $+14$ Wasm:** enclosing callers, `command_checked`, and `allocator` roots carry no claim ordinal (*upgraded in `#2584`*) |
| **Total** | **`59`** | **`57` (`47 + 10`)** | **`60`** | **`55` (`47 + 8`)** | `59 - 19 + 8 - 7 + 16 = 57` (x86-64); `60 - 19 + 8 - 8 + 14 = 55` (Wasm32); `0` unknown |
