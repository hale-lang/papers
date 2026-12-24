---
title: "Compilers as Multiperspective Stability"
subtitle: "A unified application model for systems programming, automatic verification, and knowledge-guided optimization"
author: Riley Rook
date: "Draft v0.9 — December 23, 2026"
---

**Abstract.** Conventional toolchains distribute one software system across
unlinked source files, wire schemas, deployment manifests, and external proof
scripts. Locally valid edits in one artifact silently break assumptions in
another, a failure mode we call *perspective drift*. We study perspective drift
through three linked questions: when formalizing an interface repays its setup
cost for a capacity-bounded coordinator; whether one compiler can hold systems
execution, architectural topology, and machine-code proofs in checked agreement
across an application; and whether verified mathematical transformations can be
retained offline to discover faster implementations soundly. We present
**Hale**, a systems language and compiler that elaborates a small surface syntax
into one typed recursive hypergraph (`ApplicationModel`) driving native and
WebAssembly code generation, deterministic replay, and standalone **Lean 4**
proof packages. Under the rule *every state has one owner*, vertical locus
ownership removes author-facing heap-aliasing obligations, yields $O(1)$ arena
dissolution without a garbage collector or borrow checker, and pairs sub-second
internal architectural checks during interactive development with offline
dual-kernel (`leanchecker`, `lean4lean`) signoff of generated model theorems and
supported ELF, Mach-O, and WebAssembly entry proofs. Finally, we formulate an
economic retention law, a three-view candidate-retrieval model, and five ordered
falsification gates for **a small math model in the optimizer**: an offline
library of verified transformation moves queried under a strict work cap and
accepted only by independent kernel replay.

---

## 0. What is ours, and what is not claimed

Draft `v0.9`, not yet submitted; prepared against pinned repository revisions
prior to tagging `v0.57.0`.

- **§2 (analytical model):** states a capacity-allocation cost model of
  interface formalization; rows 1–4 of Table 2.1 correspond to implemented
  compiler structures, and rows 5–6 belong to the §6 proposal.
- **§§3–5 (implemented toolchain and dated measurements):** report behavior
  pinned to tag `v0.56.0` (`e1a9392a4099d6652fb88e9c95b64979f9850f81`,
  2026-12-22), verification mainline `cfa17bcf7bfc874e0eee13dd713b4787836bb515`
  (2026-12-23, carrying the `v0.57.0` release-preparation changelog), historical
  verification sweeps **Run A** (`e0e8ad87ba`, 2026-12-21) and **Run B**
  (`c882cf4bb1`, 2026-12-21) in §5.2, and `depot` telemetry commit `af524fa`
  (2026-12-18) in §5.1.
- **§6 (proposal and micro-trials):** specifies a proposed Move engine,
  retention criterion, and budgeted micro-trials not deployed in the compiler.

**Ours:** the `%DESIGN v1` `ApplicationModel` and Hale compiler; the
compiler-level reading of the formalization threshold and per-channel asymmetry
(§2); the integration of single-owner systems semantics, zero-script Lean 4
model proofs, per-entry native/Wasm32 translation validation, and
dependency-graph proof ingestion (§3, §4); and the proposed verified Move
engine, three-view `(V, C, D)` retrieval model, and congestion-priced retention
law (§6).

**Not ours:** classical theorems of rate–distortion theory, data processing, and
successive refinement (§2); region memory, actor supervision, deterministic
replay, translation validation, equality saturation, superoptimization, library
learning, and sparse matrix rule joins (§7).

**Provenance (2026-12-23):** the multiperspective stability framing, the
three-view Move engine, the move-retention equations charging unrelated-lookup
tax, the `256`- versus `2,048`-unit budget trials, and the donor-removal
ablation gates in §6 were developed from internal Hale compiler experiments
before the December 23, 2026 literature audit in §7. Publication priority
belongs unconditionally to earlier authors where mechanisms overlap.

**Not claimed:** that Hale is feature-stable (it is pre-`1.0`); that general
program equivalence or unrestricted optimization is decidable; that `hale`
itself is a verified compiler (Lean trusts Hale's front-end projection, and
linked proofs cover selected entries rather than whole programs; §4.4); that
Lean compilation and kernel replay run in sub-second interactive time (§5.1); or
that §6.4 justifies GPU-resident retrieval before sparse CPU baselines and
donor-removal ablations pass.

---

## 1. Perspective drift and three linked questions

A compiler is for using time and compute to turn instructions into a machine.
Most mainstream compilers do this through a linear lowering pipeline rooted in
individual machine instructions and the abstractions accumulated to manage them.
Here, "needed to describe" is the same thing as "needed to manage," and
coordination is bounded by working capacity. Historically, human programmers
acted as a buffer in this circuit, holding unmodeled cross-system invariants in
working memory across disconnected tools. As code generation accelerates and
systems grow, that human buffer saturates, shifting the bottleneck from
writing code to verifying that a modified system stays coherent.

Signing off on an engineering design means certifying that the assembled machine
is sound. No structural engineer would stamp a bridge if handed ten million
unlabeled rivets instead of load calculations and certified tolerances. Signoff
requires representations that compress what a bounded reviewer must inspect
while guaranteeing that the blueprint and the built structure cannot silently
disagree.

Conventional software stacks fail both requirements. Source files, wire schemas,
deployment manifests, access-control rules, and external proof scripts each
describe one slice of a system without sharing a checked identity. A locally
valid edit—adding a retry loop, logging on a deterministic path, widening an
integer—can break an invariant assumed elsewhere. We call this **perspective
drift**. Faster code generation only compounds perspective drift when each view
still has to be reconciled by hand.

Addressing perspective drift raises three linked questions:

| Contribution | Research question | Section |
|---|---|---|
| **Theoretical** | When does formalizing an interface pay back its setup cost for a capacity-bounded coordinator? | §2 |
| **Engineering** | Can one compiler hold systems execution, architectural topology, and machine-code proofs in checked agreement across an application? | §3, §4, §5 |
| **Computational** | Can verified mathematical transformations be retained offline and reused to find faster implementations soundly? | §6 |

One constraint governs all three:

> **Central thesis.** *The same constraint governs the design of a software
> interface, the organization of a mathematical proof, and the construction of
> an optimizing compiler. Each must determine which internal complexity can be
> hidden behind a reusable, independently checkable representation, and whether
> the cost of constructing that representation is justified by its future use.*

Hale tests this thesis by connecting systems programming and **Lean 4**
[@demoura2021] through one canonical typed recursive hypergraph, the
`ApplicationModel`. At the language layer, Hale enforces one structural rule
(*every state has one owner*) so memory lifetimes, effect boundaries,
concurrency, and proof projections follow vertical ownership rather than aliased
shared state (§3). At the verification boundary, Hale pairs sub-second internal
model checks during editing with deterministic emission of standalone Lean 4
model and per-entry machine proofs checked offline by independent kernels (§4,
§5). At the optimization frontier, the same typed boundary defines an offline
library of verified transformation moves queried across three sparse views (§6).

---

## 2. Analytical model: multiperspective stability as capacity allocation

This section separates established information-theoretic theorems, analytical
consequences of an explicit cost function, modeling assumptions, and empirical
or conjectural hypotheses, drawing on three companion drafts
[@rook2026convergence; @rook2026framework; @rook2026blindness].

### 2.1 One application model, six representations

Every Hale build elaborates source into one relational `ApplicationModel`
(`%DESIGN v1`, invariant `I7`). Four projections are implemented on
`cfa17bcf7b`; two belong to the §6 proposal:

| Representation | Preserved structure | Status & role |
|---|---|---|
| **1. Source & origin map** | Declaration IDs, spans, seed boundaries, input digests | Counterexample reporting and reproducible extraction (*Implemented*) |
| **2. Typed program graph** | Binders, word width/signedness/overflow, units, vertical ownership, effect frontiers, message histories, ingested Lean DAGs | Boundary where Hale code and Lean 4 statements meet (*Implemented*) |
| **3. Checked evidence** | Fixed-point invariants, scoped substitutions, premise witnesses, audit and replay records | Certifies or refutes architectural, state, and functional claims (*Implemented*) |
| **4. Target correspondence** | Lowering choices, allocator contracts, linked ELF / Mach-O / Wasm32 bytes, ABI, API contracts | Connects model theorems to supported compiled entries (*Implemented; §4, §5.2*) |
| **5. Move interface** | Exposed inputs, ordered premise slots, E-closed side conditions, yielded relation, derivation DAG, cost records | Reusable unit of verified proof or program rewrite (*Proposed; §6.1*) |
| **6. Multi-view projections** | *Structure* (heads, variable repetition), *Semantics* (symbols, widths, units), *Applicability* (premise & producer slots) | Candidate retrieval and discrepancy readout (*Proposed; §6.2*) |

### 2.2 Simultaneous capacity span versus lifetime formalization amortization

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

**Lifetime setup amortization ($\varphi$-bimodality).** Now track one interface
across $N \ge 0$ cumulative uses (edits, calls, or proof applications). Let
$c, \sigma \ge 0$ measure per-use coordination work (work units/use). Let
$\iota_{\text{raw}} > 0$ measure one-time setup effort (schema, glue, or proof
construction) required whenever $\varphi > 0$, converted to per-use work units
by an explicit exchange rate $\lambda > 0$ via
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

**Derivation versus empirical hypothesis.** Equation (3) follows algebraically
from (2). Whether real software and proof workflows obey a step setup cost
$\iota \mathbf{1}[\varphi > 0]$ and linear marginal savings $c - \sigma$ is an
empirical hypothesis, not a theorem. As a baseline, (3) isolates two compiler
levers: (i) driving author-side $\iota$ down by projecting ownership, wire
contracts, and Lean obligations from one declaration (§3, §4), and
(ii) amortizing offline verification and indexing costs across future builds
whose reuse exceeds the post-tax threshold (§6.1).

### 2.3 Per-channel decomposition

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
$\varphi_r \to 1$. Between search and a proof kernel (§6), the same split pairs
an unconstrained proposal channel ($\varphi_{\text{propose}} = 0$) with a formal
acceptance gate ($\varphi_{\text{accept}} = 1$).

### 2.4 Interface blindness, computational cost, and terminal-depth physics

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
non-associative rounding rather than alphabet size (§6.3).

**Information cost versus computational cost.** Bounding interface entropy
$H(E(X))$ in (5) bounds state coupling for callers, *not* the computation
required to evaluate or prove a claim across that interface. A 64-bit signature
or one-line algebraic law carries small entropy yet may require exponential
proof search or billions of operations. Formal interfaces ($\varphi = 1$) keep
caller coordination bounded; §6 addresses the computation inside the boundary.

**Terminal-depth physics.** Decomposition down a locus tower ends at
*Mechanism-1* substrate parameters [@rook2026framework, §3.1]: 64-bit
two's-complement wrapping, byte offsets, ELF/Mach-O/Wasm32 instruction
encodings, and bus latencies. Because a portable model (`I1`) sees target facts
only through explicit target parameters (`I2`) and hypotheses
[@rook2026blindness, Theorem 3], end-to-end assurance requires per-artifact
machine checks (§4.3) and target cost models (§6.2).

---

## 3. Single-owner state and obligation reduction

Hale's core language rule—*every state has one owner*—governs memory lifetimes
and removes aliasing obligations from source-level reasoning. Every stateful
component is a `locus` subject to four `%DESIGN v1` invariants:

1. **Vertical-only ownership:** parents construct and own children exclusively
   in `params { ... }`; source code cannot form sideways pointers, shared
   mutable references, or ownership cycles.
2. **Bounded attachment:** collections declare explicit `@form` and `capacity`
   bounds (`@unbounded` must be written explicitly).
3. **Upward failure:** unhandled faults propagate to the owning parent's
   `closure` / `on_failure` policy.
4. **Explicit horizon closure:** foreign calls (`@ffi`) and external inputs
   enter `ApplicationModel` as `Hole` rows, partitioning claim verdicts into
   `holds`, `violated`, `uncertified`, or `invalid`.

### 3.1 Author obligations versus compiler physical obligations

In shared-memory languages (C, C++, Go, `unsafe` Rust), proving invariant
preservation requires the author to rule out aliasing across pointers and
threads. Vertical single-owner loci remove those author obligations while
leaving concrete physical layout and disjointness checks to the compiler and
artifact verifier:

| Shared-state obstacle | Removed for the author | Remaining compiler & artifact obligation |
|---|---|---|
| **Pointer aliasing & heap frame rules** | No sideways references exist in source; mutable fields and `@form` pools belong to one `locus` | Lowering and `--lean-artifact` (`handler.rs`, `record.rs`) still must prove byte-offset disjointness, non-overlapping caller/receiver words, and frame preservation (§4.3) |
| **Manual lifetimes & GC pauses** | Memory lifetime equals owner lifetime, plus $O(1)$ per-call scratch reset | Allocator wrappers, subregion balance (`scope_<f>`), and `@hot @budget(alloc_per_call = 0)` bounds (`4.5 GB → 4.0 MB` RSS in `GH #1947`) rest on runtime contracts or machine proofs (§4.4) |
| **Data races & hidden side effects** | Loci share no mutable state and interact via typed `bus` topics or exhaustive `seam` hops (`9.95 µs` inline on M1; `#2587`) | Concurrency reduces to per-owner transitions under serialized receiver execution; closed `@effects` (`syscall`, `block`, `time`, `entropy`, `env`, `ffi`, `publish`, `spawn`, `recursion`, `alloc`) fail closed |

**Replay inputs for stateful deterministic loci.** Marking a handler
`@deterministic` (`@effects(none: {time, entropy, env})`) excludes ambient host
reads; it does not make a stateful locus a function of one message alone. Next
state and emitted publications depend on **(1) initial locus parameters and
constructor overrides, (2) the serialized delivery order of incoming messages
and seam outcomes across subscriptions, and (3) each message's payload and
routing key**. In §4.1, a second delivery of `Message { id: k }` emits nothing
because an earlier delivery mutated `self.sent`. Flight logs (`LOTUS_OBS_RECORD`)
and `hale replay --diff` therefore record initial configuration, ordered ingress
deliveries, and external hole/seam outcomes together. Other projected surfaces
in `v0.56.0` / `cfa17bcf7b` appear in Appendix A.

---

## 4. Following one program from source to linked binary and refutation

Sections 4.1–4.4 follow **one exact file** at commit `cfa17bcf7b`—the
arbitrary-key retry worker `tests/lean/regressions/wasm-runtime-keys.hl`
(SHA-256 `06d5d066c1a6866a4e66c54031c8fb8680f8264bf91c2cd4c2b92ed1408a2e63`)—through
source, model proof, linked Wasm32 instruction verification and open native
targets, premise refutation, and dependency auditing. Section 4.3 contrasts it
separately with the narrower single-key fixture `tests/lean/verification/session.hl`
(SHA-256 `c51600a4ed2d300324c801da67da85a1fb43d96e5ecd1d87f06b861122222599`).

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

### 4.2 Model projection and verbatim emitted proof (`c_2`)

Running `hale verify wasm-runtime-keys.hl --lean pkg --lean-derive --check-lean pkg`
checks `routed` (`c_0`) and `replies` (`c_1`) on the route graph and projects
`once` (ordinal `2`) via `crates/hale-cli/src/verbs/check/lean/replay/records.rs`.
Because `Sent` sits in `Worker.params`, any external mutation path or added RPC
exposure onto `Worker::handle` drops `c_2` to `uncertified` (tested across seven
mutations in `tests/lean_verify/verification/session.rs`). In `pkg/Proofs.lean`,
the emitter writes verbatim:

```lean
def record_handler_2 : HaleHistory.Keyed.Records.Body :=
  ⟨"id", (.field "id"), (.field "id"), [], (.field "id")⟩

theorem records_2 : HaleHistory.Keyed.Records.Projects record_handler_2 :=
  HaleHistory.Keyed.Records.projects _
    ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl, by decide +kernel⟩

theorem c_2 : HaleHistory.Keyed.Checked HaleHistory.Keyed.direct :=
  records_2.keys
```

For each request ID, the model counts reply publications. Before a completed
delivery the count is zero. After one or more completed deliveries the count is
one. This assumes a single live worker, serialized handling, sufficient ledger
space, and no interruption between publication and recording the ID. Subscriber
receipt and recovery after restart are separate obligations.

### 4.3 Target matrix for `wasm-runtime-keys.hl` versus the fixed-key `session.hl`

Table 4.1 records every target strictly for source digest `06d5d066c1a6…`
(`wasm-runtime-keys.hl`) and claim ordinal `2` (`once`) at `cfa17bcf7b`. On
freestanding Wasm32 (`#2665`, `wasm_keyed.rs`), `--lean-artifact` decodes both
`Gateway::send` (`keyed-sender`) and `Worker::handle` (`keyed-handler`,
`ledger.slot = "sent"`, `storage = "set"`) at instruction level and binds
ordinal `2` via `c_2_bytes` (while leaving route claims `[0, 1]` in
`model_only_ordinals`); native ELF and Mach-O targets remain open for
runtime-keyed sets:

| Target (`06d5d066c1a6…`, ord. `2`) | Binary digest | Emitted theorem(s) | Explicit assumptions | Status at `cfa17bcf7b` |
|---|---|---|---|---|
| **`ApplicationModel`** (`--lean-derive`) | `N/A` *(model)* | `records_2`, `c_2` *(+ `c_0`, `c_1`; `term_proofs: [2]`)* | Faithful front-end projection; single live worker; serialized `handle`; sufficient `Sent` capacity; no interruption between send and `insert`; local session | **Checked:** `lake build` (`lean4:v4.36.0`) |
| **Freestanding Wasm32** (`--target wasm32 --lean-artifact`) | *Unarchived host `.wasm` embedded in `Artifact.lean`* | Sender: `c_2_submit`, `c_2_arguments`, `c_2_queue`; Worker: `c_2_runs`, `c_2_possible`, `c_2_paired`; Binding: **`c_2_bytes`** | Validated Wasm module, defined accesses, non-aliasing receiver & queue copy, `4096` B private shadow stack, arena calls preserving observations, intact subject data, local queue delivery without remote fanout, one live serialized receiver without reentry, private empty set, `Int` membership/insertion, no interruption between send and insert, paired queue copy & delivery | **Checked:** `lake build` (`lean4:v4.36.0`) + 4 valid-Wasm byte-tamper refusals in `wasm_session.rs` |
| **Linux x86-64 ELF** (`--lean-artifact`) | `—` *(open)* | *Open (`artifact` omitted; no `c_2_runs`)* | — | **Open:** native reader does not yet decode `@form(set)` membership/insertion |
| **macOS ARM64 Mach-O** (`--lean-artifact`) | `—` *(open)* | *Open (`artifact` omitted; no `c_2_runs`)* | — | **Open:** same native `@form(set)` gap as x86-64 |

**Separate, narrower three-target comparison (`session.hl`).** Cross-ISA native
and Wasm32 session proofs on `cfa17bcf7b` cover the narrower fixture
`tests/lean/verification/session.hl` (SHA-256 `c51600a4ed2d…`), where the only
key is `7`, the marker is `sent: Bool = false`, `on_unmatched` is `fail`, and
`once` is the sole claim (ordinal `0`). A Boolean slot cannot distinguish key
`7` from other keys, so `session.hl` cannot establish `wasm-runtime-keys.hl`'s
multi-key guarantee. For its single-key specification (`profile:
"hale-session-v1"`, `"evidence": "instruction-semantics"`), `--lean-artifact`
interprets the compiled wrapper across all three targets:

| Target (`c51600a4ed2d…`, ord. `0`, key `7`) | Binary digest | Artifact theorems | Concrete `"requires"` premises | Status at `cfa17bcf7b` |
|---|---|---|---|---|
| **Linux x86-64 ELF** (`portable`, LLD & GNU ld) | *Unarchived host build* | `c_0_runs`, `c_0_abort` | Live session, exclusive handler, stable local route, successful arena and `lotus_bus_dispatch_keyed_fallible_flat` calls, ELF symbol map, admitted x86-64 semantics | **Checked:** `lake build` (`lean4:v4.36.0`) + 4 byte-tamper refusals in `session.rs` |
| **macOS ARM64 Mach-O** (Apple `clang` 21) | *Unarchived host build* | `c_0_runs`, `c_0_abort` | Same live-session, exclusive-handler, stable-route, and dispatch contracts under Mach-O symbol map and admitted ARM64 semantics | **Checked:** `lake build` (`lean4:v4.36.0`) + 4 ARM64 tamper refusals in `session.rs` |
| **Freestanding Wasm32** (`.wasm` in `Artifact.lean`) | *Unarchived host build* | `c_0_runs`, `c_0_serves`, `c_0_abort` | Validated Wasm v1 module, defined accesses, `4096` B private shadow stack, stable subject/route/queue/serializer, canonical Boolean reads, live serialized receiver, stable marker, arena contracts, preserved shadow SP, private frame | **Checked:** `lake build` + `ingest-lean` root check + Wasm byte-tamper refusals in `wasm_session.rs` |

### 4.4 Premise refutation (`counterexample_2`), three-step audit, and TCB

**Removing `session` from `wasm-runtime-keys.hl`.** Deleting `, session` from
claim `once` (ordinal `2`) asks for `require exactly_once(topic Requests, topic
Replies, id)` across worker restarts. With `session`, traces run against one
live `Sent` set, so `insert` blocks later duplicates. Without `session`, the
transition system includes crash recovery over volatile memory
(`Storage := ⟨false, false⟩`: `retains = false`, `atomicCommit = false`) under
in-flight retries (`retryAfterRestart`). Since `Keyed.recovery_iff` requires
`retains = true ∧ atomicCommit = true`, `hale verify` exits non-zero (`recovery
counterexample for any id: deliver, lose acknowledgement, restart with the
private ledger cleared, retry. Two replies are published`), marks ordinal `2`
`"violated"` under `not_emitted`, and emits `counterexample_2` in `Proofs.lean`
(`replay.rs:406–414`):

```lean
open HaleHistory HaleHistory.Keyed in
theorem counterexample_2 :
    (∀ k, (Keyed.recover Keyed.direct ⟨false,false⟩
      (retryAfterRestart.map (Keyed.onlyKey k))).replies = [k,k]) ∧
    ¬ Keyed.recoveryOnce Keyed.direct ⟨false,false⟩ := by
  refine ⟨fun _ => rfl, ?_⟩
  rw [Keyed.recovery_iff]
  decide
```

(The single-claim fixture `session.hl` emits `counterexample_0` for key `7`.)

**Three post-package audit and replay operations.** `scripts/verification-coverage.py`
(lines 22–116) runs three separate checks after package emission:

1. **Generate the audit application:** `hale ingest-lean --fold-imports --package pkg --artifact app -o audit` checks `MANIFEST.json` file digests and `app`'s size/SHA-256, builds `pkg`, inventories selected roots into `audit/roots.txt` and `audit/coverage.json` (model `c_<n>`, `derivation_checked`, `c_<n>_runs`, counterexamples, method idempotency roots, and linked binding, entry, enclosing-caller, `command`, and `allocator` roots), and writes reachable declaration edges as `audit/main.hl`.
2. **Check dependency policies:** `hale verify audit/main.hl --lean replay --lean-derive --check-lean replay` checks five `forbid reaches` laws (`no_sorry`, `no_custom_axiom`, `no_native_decide`, `no_unsafe`, `no_hole`) and requires five emitted theorems with `not_emitted` empty. This inspects dependency edges only, not proof terms.
3. **Replay exported proof terms:** `lake env leanexport Main -- <roots> > proofs.jsonl` exports kernel proof bodies for every root in `coverage.json["roots"]`; the driver checks that every requested root has a non-null `thm.value` body (because `leanexport` can exit `0` when a name is missing) and replays `proofs.jsonl` with `lake env leanchecker --from-export proofs.jsonl` (`leanprover/lean4:v4.36.0`) and `lake env lean4lean --import proofs.jsonl` [@carneiro2024].

**Trusted computing base.** Four items remain trusted: (1) front-end extraction
from `.hl` source to `ApplicationModel`; (2) `whole_program = false` (linked
proofs check selected entries and tracked calls under `"requires"` contracts,
not startup-to-exit composition); (3) ELF/Mach-O symbol mapping, admitted
x86-64/ARM64/Wasm32 semantics, and remaining `"template"` records (§5.2); and
(4) `@ffi` calls and external brokers (`Hole` rows).

---

## 5. Measurements

### 5.1 Interactive tool latencies and edit-cycle convergence (`depot`)

Telemetry was collected on December 18, 2026 across all 35 consecutive `wand`
sessions (`c1`–`c35`, `18.17 h` combined LLM and tool wall time, `2,637` rounds)
on `depot` at commit `af524fa` (`10,087` LOC across 12 seeds, 49 loci, 24
`@sealed` loci, 2 native binaries `gateway`/`node`, 11 constitutional laws, `0`
`hale verify` findings, `262/262` two-node Docker+NATS assertions; later grown
to `16,658` LOC at `f0b7d46`). Standalone rows exclude compound shell chains
(`&&`, `;`, `|`), and failure parsing reads inner exit codes and error markers
through pipes. `hale verify` here runs Hale's internal Rust `ApplicationModel`
verifier; no `--lean` or `lake build` jobs ran during `c1`–`c35`.

| Command | Standalone `n` *(all)* | Median | p90 | Standalone pass | Scope checked |
|---|---:|---:|---:|---:|---|
| `Toolchain::doc` *(embed/seed/std)* | `89 / 30 / 293` | `0 / 42 / 158 ms` | `0 / 108 / 221 ms` | `100.0%` | Handbook, local seed types, `std::*` signatures & `@effects` |
| `hale doc --sigs` | `7` *(11)* | `112 ms` | `213 ms` | `100.0%` | Compact package signature headers |
| `hale fmt` | `28` *(48)* | `122 ms` | `129 ms` | `100.0%` | Canonical formatting |
| `hale check` | `37` *(81)* | **`211 ms`** | `414 ms` | `43.2%` | Syntax, types, units, ownership, fallibility |
| `hale verify` *(internal)* | `40` *(191)* | **`419 ms`** | `631 ms` | `60.0%` | Architectural claims, `@sealed`, `@form` bounds, taint |
| `hale fleet check` | `2` *(22)* | `560 ms` | `612 ms` | `100.0%` | Cross-binary topic bindings & fleet topology |
| `hale test` | `74` *(102)* | `1.43 s` | `2.24 s` | `67.6%` | Compiled seed unit tests |
| `hale check --matrix .` | `3` *(75)* | `1.53 s` | `1.63 s` | `90.7%` *(all)* | Repository constitution matrix |
| `hale build` *(LLVM 18)* | `6` *(37)* | `2.44 s` | `3.56 s` | `100.0%` *(`89.2%` all)* | Native optimized binary |

**Pooled edit-cycle convergence.** Across the full unsplit 35-session corpus,
**75 of 100 edit cycles** (from file edit to first passing qualifying gate among
`check`, `check --matrix`, `check --units`, `verify`, `test`, or `build`) passed
their first qualifying Hale check (`97 / 100` within three gates; mean `1.44`).
That cycle convergence metric differs from standalone per-call pass rates
(`43.2%` for `hale check`, `60.0%` for `hale verify`), which include iterative
repair calls inside the 25 multi-check cycles:

| Corpus slice | Cycles (`n`) | 1st gate | $\le 2$ | $\le 3$ | Mean | Max | Median cycle | p90 cycle |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| **Pooled total (`c1`–`c35`, primary)** | `100` | **`75.0%`** (`75/100`) | `88.0%` | **`97.0%`** | `1.44` | `8` | `27.0 s` | `239.0 s` |
| Phase 1 (`c1`–`c17`, descriptive) | `72` | `73.6%` (`53/72`) | `86.1%` | `95.8%` | `1.50` | `8` | `28.6 s` | `243.3 s` |
| Phase 2 (`c18`–`c35`, descriptive) | `28` | `78.6%` (`22/28`) | `92.9%` | `100.0%` | `1.29` | `3` | `27.0 s` | `120.9 s` |

**Why no treatment or improvement claim rests on the `c17`/`c18` split.** Only
the pooled `75 / 100` rate is used as an empirical claim. The `5.0`-point
difference between `c1`–`c17` (`53/72`) and `c18`–`c35` (`22/28`) is
statistically indistinguishable from binomial sampling variation (two-sided
Fisher's exact $p = 0.80$), and task mix, codebase size, embedded `0 ms`
documentation, and workflow prompts co-varied after `c17` without experimental
control. The two phase rows are retained solely to show that first-gate
convergence did not degrade as `depot` grew from initial scaffolding to `10,087`
LOC. Syntax errors accounted for `5.8%` of failed tool calls; the rest were
type, effect, claim, boundedness, or unit-test failures across tools spanning
`211 ms` to `2.24 s`. Together, Hale's compiler, verification, test, build, and
documentation tools accounted for `2.56%` (`0.47 h`) of recorded wall time
(`96.2%` / `17.48 h` in LLM inference).

**Offline Lean timings.** Writing a Lean package (`--lean`) takes under a
second, whereas `lake build`, `--lean-artifact` decoding, and dual-kernel replay
take seconds to tens of seconds: `~3 s` on the 8-claim `pilot.hl` package,
`14.3 s` standalone (`18.5–23.3 s` under parallel load) on `wide.hl`'s 4,096-key
proof, and `~60 s` for `--lean-derive` over a `DNA` tree (`claims-as-theorems.md`,
PRs `#2570`–`#2571`). Separate corpus-wide latency distributions for emission,
`lake build`, artifact checking, and term replay remain to be measured.

### 5.2 Historical verification sweeps and exact ordinal-to-record accounting

`scripts/verification-coverage.py` globs every top-level
`tests/lean/verification/*.hl` file. That directory held `14` `.hl` files in
Run A (`e0e8ad87ba`, 2026-12-21), `19` in Run B (`c882cf4bb1`, 2026-12-21), `23`
at `v0.56.0` (`e1a9392a40`), and **`112` discovered top-level `.hl` files** on
`cfa17bcf7b` (2026-12-23; discovery count only, not a pass count). Table 5.2
pins each run separately and distinguishes 5-policy dependency audits from
independent proof-term replay:

| Run ID & date | `hale` commit | Fixtures (`claims`) | Model & linked claim ordinals | Policy audits (`5` laws) | Dual-kernel term replay (`leanchecker` + `lean4lean`) |
|---|---|---|---|---|---|
| **Run A** (`2026-12-21`, `#2571`) | `e0e8ad87ba` *(merged `6ce6b24718`)* | `14` files (`59` claims; `0` excluded) | `53 / 59` model (`6` open; `14` `derivation`, `4` `runs`); `0` linked *(+`2` linked `ordinary.hl` pkgs: `6/6`)* | **`14 / 14`** *(+`2 / 2` `ordinary.hl`)* | **`14 / 14` pkgs, `71 / 71` roots** *(+`2 / 2` linked `ordinary.hl`, `15 / 15` roots each)* |
| **Run B-native** (`2026-12-21`, `#2544`) | `c882cf4bb1` *(`spike/verification-claims`)* | `18 / 19` files (`68` claims; excl. `quote.hl` `1`) | `62 / 68` model (`6` open); **`59 / 68` linked** (`3` `logging` model-only); `28 / 28` call sites; `16 / 16` receivers | **`18 / 18`** (`lake build` + 5-policy replay) | *Not run across all 18 pkgs* *(checked on `ordinary.hl` & `#2568`–`#2577`)* |
| **Run B-wasm32** (`2026-12-21`, `#2544`) | `c882cf4bb1` *(`spike/verification-claims`)* | `18 / 19` files (`66` claims; excl. `logging.hl` `3`) | `60 / 66` model (`6` open); **`60 / 66` linked** (`0` model-only); `28 / 28` call sites; `16 / 16` receivers | **`18 / 18`** (`lake build` + 5-policy replay) | *Not run across all 18 pkgs* *(checked on Wasm `ordinary.hl`)* |
| **Tree census** (`2026-12-23`) | `cfa17bcf7b` *(`origin/main`)* | `112` discovered `.hl` files | *Discovery only; full archival sweep pending* | — | — |

**Exact fixture lists, commands, and toolchains.**
Run A's 14 files (`59` claims): `contracts`(7), `delivery`(8), `invoice`(6),
`ledger`(3), `linear`(1), `logging`(3), `obligations`(6 intentional open
controls), `ordinary`(6), `progress`(2), `recurrence`(2), `scoreboard`(4),
`session`(1), `state`(2), `values`(8), run via `python3 scripts/verification-coverage.py --hale ./target/release/hale --jobs 2 --replay-terms target/ingest-term-sweep`
on Linux x86-64 under `leanprover/lean4:v4.36.0` (with host `leanexport` and
`lean4lean`, exact external binary revisions unrecorded). Run B added
`normalize`(2), `packed`(4), `paired`(2), `quote`(1, `@ffi("js")`), and
`retry`(1) (`69` claims total) and ran `python3 scripts/verification-coverage.py --hale ./target/release/hale --linked --target-cpu portable results`
under LLVM 18 / LLD, freestanding Wasm32, and `leanprover/lean4:v4.36.0` (raw
`results/*.json` summarized in PR `#2544`, not committed to git; `0` packages
had `whole_program = true`).

**Reconciling claim ordinals (`59` / `60`) with evidence records (`57` / `55`) in Run B (`c882cf4bb1`).**
In `package.rs` (`lines 120–158`), `linked_claims` counts source `claims`
ordinals in `artifact.bindings`, whereas `evidence` counts `artifact.entries`,
`artifact.command`, and `artifact.allocator` records:

| Run B (`c882cf4bb1`) category | x86-64 ordinals | x86-64 records (`interp` + `tmpl`) | Wasm32 ordinals | Wasm32 records (`interp` + `tmpl`) | Delta (`records - ordinals`) |
|---|---:|---:|---:|---:|---|
| **Claimed free & string functions** (`10` files) | `42` | `23` (`21 + 2` scratch) | `42` | `23` (`23 + 0`) | **$-19$:** shared entries (`6` claims on `ordinary::quote`, `5` on `invoice::invoice`, etc.) |
| **Mutating receiver loci** (`5` files) | `8` | `16` (`16 + 0`) | `8` | `16` (`16 + 0`) | **$+8$:** `1` locus claim emits `1` `hale-receiver` entry per method (`16` methods) |
| **Keyed session handlers** (`session`, `retry`) | `2` | `2` (`0 + 2`*) | `2` | `2` (`0 + 2`*) | **$0$:** `1` ordinal and `1` `keyed-handler` entry each (*interpreted in `#2588`/`#2665`*) |
| **Entry-less `bindings`** (`ledger` `2`, `packed` `4`, `values` `1`; +`quote` `1` Wasm) | `7` | `0` | `8` | `0` | **$-7$ native / $-8$ Wasm:** unsigned field-load bindings & `wasm32-env-notify-v1` add `0` `entries` |
| **Non-ordinal records** (`2` callers `charge`, `best`; `6` `command` proofs; `session`+`retry` `allocator`) | `0` | `16` (`10 + 6`) | `0` | `14` (`8 + 6`*) | **$+16$ native / $+14$ Wasm:** enclosing callers, `command_checked`, and `allocator` roots carry no claim ordinal (*upgraded in `#2584`*) |
| **Total** | **`59`** | **`57` (`47 + 10`)** | **`60`** | **`55` (`47 + 8`)** | `59 - 19 + 8 - 7 + 16 = 57` (x86-64); `60 - 19 + 8 - 8 + 14 = 55` (Wasm32); `0` unknown |

---

## 6. Proposal: a small math model in the optimizer

*Status: proposed architecture and preliminary micro-trials; not deployed in the
compiler.*

Bounding interface entropy $H(E(X))$ (§2.4) does not bound the search needed to
prove obligations or schedule instructions inside a module. Over
`ApplicationModel`, the per-channel split
($\varphi_{\text{propose}} = 0, \varphi_{\text{accept}} = 1$; §2.3) supports an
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

### 6.1 Moves, composition, and ex-ante discovery versus ex-post retention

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
or a cheaper offline work rate $\lambda < 1$ (§2.2).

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

### 6.2 Three-view projections, slot-preserving joins, and zero-check boundaries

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

### 6.3 Wrapping-`u64` reduction versus IEEE-754 `Float` non-associativity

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

### 6.4 Preliminary micro-trials and five falsification gates

Four small trials (through December 23, 2026) bound search overhead and confirm
that GPU execution is not yet justified:

| Trial | Measurement | Scope & design consequence |
|---|---|---|
| **Historical source index** (`102` queries) | `0.447 s` indexed vs. `46.88 s` scan; `88/102` empty buckets; `2` parser-artifact hits | Measures lookup latency and **empty-bucket sparsity** (not recall, which requires labeled relevant candidates per query); motivates typed ingestion (§2.1, §4.4) |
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

## 7. Related work, open problems, and conclusion

### 7.1 Related work

- **Multi-view consistency.** *ViewPoints* [@finkelstein1992], *Orthographic
  Software Modeling* around a *Single Underlying Model* [@atkinson2010], and
  bidirectional lenses [@foster2005] synchronize architectural and DSL views;
  Hale enforces one typed `ApplicationModel` inside a native/Wasm systems
  compiler coupled to Lean 4 model and per-entry machine proofs.
- **Verified compilation and binary translation validation.** CompCert
  [@leroy2009] and CakeML [@kumar2014] verify compiler passes once; Pnueli,
  Siegel & Singerman [@pnueli1998], Necula [@necula2000], Sewell, Myreen & Klein
  [@sewell2013] on seL4, and Alive2 [@lopes2021] validate compiled artifacts. In
  Lean 4, Aeneas [@ho2022] translates safe Rust for manual proofs, `lean4lean`
  [@carneiro2024] implements the Lean kernel in Lean, `Talos` [@talos2025] and
  `SpecTec` [@spectec2026] formalize WebAssembly verification, `Trivet`
  [@trivet2026] uses LLMs to fill Lean refinement holes for single LLVM IR
  functions, and `anthropics/rattle` [@rattle2026] compiles a single-process
  dependent-type language to verified x86-64 across multi-round proof loops.
  Hale pairs sub-second internal model checks (`211 ms` `check`, `419 ms`
  `verify`) during interactive edits on multi-binary services with
  deterministic, zero-LLM emission of Lean 4 model and supported
  ELF/Mach-O/Wasm32 entry proofs checked offline by `lake build` in seconds and
  audited via `hale ingest-lean`.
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
  C/C++/Go/Rust into native Lean 4 for agentic optimization. Hale's proposed
  Move engine keeps programs as zero-GC native/Wasm services and treats rewrites
  from an offline Move library as untrusted proposals gated by kernel replay and
  ownership contracts, without LLM calls inside compilation. `DreamCoder`
  [@ellis2021], `Stitch` [@bowers2023], and `Babble` [@cao2023] extract
  equational libraries, while Berlot-Attwell, Rudzicz & Si [@berlotattwell2024]
  exposed single-use bloat under compute-matched budgets, motivating (6a)–(6b);
  `GraphBLAS` [@kepner2016] and `TensorLog` [@cohen2020] formalize sparse matrix
  rule joins, and `Loogle` [@breitner2023], `LeanDojo` [@yang2023], and
  `Sledgehammer` [@blanchette2016] precede §6.2–§6.4's slot-preserving three-view
  retrieval and budgeted premise selection.

### 7.2 Open problems

Five problems remain open: (1) native x86-64/ARM64 `--lean-artifact` proofs for
runtime-keyed `@form(set)`/`@form(hashmap)` handlers (bringing native parity to
`wasm-runtime-keys.hl`; §4.3) and `whole_program` startup-to-exit composition;
(2) archiving a reproducible `--linked --replay-terms` bundle (with pinned
`leanexport` and `lean4lean` revisions and separate emission, `lake build`,
artifact, and replay latency distributions) across the 112-file `cfa17bcf7b`
corpus; (3) scaling `refines`, `invariant`, and `@idempotent` proofs across
$10^4$–$10^5$ LOC multi-seed trees; (4) passing Gate 2 donor-removal ablations
on real proof and optimization workloads; and (5) discharging end-to-end §6.3
optimizations with linked target proofs and mutation-failure tests.

### 7.3 Conclusion

We asked when interface formalization repays its setup cost, whether one
compiler can keep an application's execution and proof representations in
agreement, and how verified mathematical transformations can be retained to
discover faster implementations. Representation economics under bounded capacity
governs all three. Assigning every piece of state one vertical owner removes
author-facing heap-aliasing setup so interactive type, effect, and internal
architectural checks finish in a few hundred milliseconds (`211 ms` `check`,
`419 ms` `verify`), while the same `ApplicationModel` deterministically emits
standalone Lean 4 model theorems and supported ELF, Mach-O, and WebAssembly
entry proofs for multi-second offline kernel and dual-checker signoff. Because
bounded interface entropy does not remove the computational cost of finding
proofs or schedules inside a module boundary, that typed boundary also defines
the cut needed to retain sunk, verified mathematical moves whose future reuse
pays for their indexing and lookup tax—turning compilation from a one-way
lowering pipeline into an auditable, cumulative engineering instrument.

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
