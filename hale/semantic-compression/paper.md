---
title: "Semantic Compression in Software Construction"
subtitle: "Measuring maintained description, edit fan-out, and verification burden under a unified application model"
author: Riley Rook
date: "Draft v0.1 — December 25, 2026"
---

**Abstract.** Conventional software stacks force engineers and coding agents to
state overlapping semantic facts repeatedly across unlinked artifacts:
executable domain code, wire schemas, routing and memory-lifecycle glue,
deployment policies, shadow specification models, and handwritten tactic
scripts. That duplication inflates the maintained description that must fit in
bounded working capacity and amplifies edit fan-out, allowing single
modifications to induce silent perspective drift. We formalize **semantic
compression**—distinct from cryptic syntactic brevity—as the structural
reduction of independently maintained representations and manual edit sites
across four axes: implementation and lifecycle plumbing, interface and wire
contracts, change amplification, and verification burden. Connecting
representation fragmentation to capacity-allocation bounds ($m_{\max}(\varphi)$
and formalization break-even $N^* = \iota / (c - \sigma)$), we audit
single-stack baselines in **Hale**, which elaborates ordinary code and
declarative `claims` into one typed `ApplicationModel`. Across a
`10,087`–`16,658` LOC storage service (`depot`) with `0` duplicate schema,
specification, or proof files, `169` `.hl` verification fixtures in
`hale 0.57.0` (`e6fb7c945`) emitting `1,000+`-line dual-kernel-checked Lean 4
packages from `0` handwritten proof-script lines, and controlled local `35B`
versus `DeepSeek` clean-room runs (`T1`–`T3`) where verified summaries cut `p90`
round tokens by `82%`, we establish baseline observables and pre-register a
4-cell, 3-gate matched-control protocol (`Depot-Core` and `c17`/`c19` evolution)
required before claiming cross-language compression ratios.

---

## 0. What is ours, and what is not claimed

Draft `v0.1`, not yet submitted; prepared as the software-measurement companion
to the Hale compiler and verification draft (`hale/multiperspective-stability/`,
[@rook2026stability]) and the capacity-allocation series
[@rook2026convergence; @rook2026framework; @rook2026blindness]. All toolchain,
service, and agent measurements in this paper are pinned to exact repository
revisions:

- **Compiler and verification corpus (§4):** `hale` release tag `v0.56.0`
  (`e1a9392a4099d6652fb88e9c95b64979f9850f81`, 2026-12-22) and `hale 0.57.0`
  verification mainline `e6fb7c945f188c9c3d2627d5c4d2bf6a01e1954f` (2026-12-25,
  `169` `.hl` verification fixtures and `41` standalone `.lean` operational
  harnesses), together with completed historical dual-kernel verification sweeps
  **Run A** (`e0e8ad87ba`, 2026-12-21) and **Run B** (`c882cf4bb1`, 2026-12-21)
  under `leanprover/lean4:v4.36.0`.
- **Full-stack service and brownfield evolution traces (§3, §5.1):** `depot` at
  interactive telemetry snapshot `af524fa` (2026-12-18, `10,087` `.hl` LOC
  across `12` seeds and `35` interactive sessions `c1`–`c35`) and expanded
  service snapshot `f0b7d46` (2026-12-21, `16,658` `.hl` LOC plus `2,470` LOC
  browser console and `2,655` LOC black-box end-to-end oracle, preserving
  verbatim evolution sessions `c5`–`c19`).
- **Controlled clean-room local-model benchmark and representation ablation
  (§5.2):** `depot-bench-v1` (2026-12-15, executed on `hale 0.44.0` across
  `T1-catalog`, `T2-backends`, and `T3-integrate` under single-model clean-room
  isolation).

This paper separates three epistemic tiers so analytical structure, single-stack
measurements, and unexecuted cross-language comparisons are never conflated:

1. **Analytical model and operational metrics (§§1–2):** the distinction between
   token-level syntactic brevity and architectural semantic compression; the
   fragmented working-capacity span bound $m_{\max}^{\text{frag}}(k)$ and
   lifetime formalization threshold $N^* = \iota / (c - \sigma)$; and a
   four-part observable decomposition pairing application description
   $S_{\text{authored}}$ (reported alongside shared toolchain machinery
   $S_{\text{toolchain}}$), change fan-out $A(e)$, author verification burden
   $L_{\text{proof}}$, and oracle turnaround $\tau_{\text{oracle}}$.
2. **Measured single-stack Hale baselines and within-Hale ablations (§§3–5):**
   4-way codebase accounting and four preserved brownfield modifications
   (`c18`, `c16`, `c19`, `c17`) on `depot` (§3); zero-script verification burden
   versus emitted kernel certificates across `e6fb7c945` (§4); and `35`-session
   interactive agent telemetry alongside the controlled 4-way `depot-bench-v1`
   local-model evaluation and within-model documentation ablation (§5).
3. **Declared pre-registered cross-language experiment (§6):** a locked 4-cell,
   3-gate, 2-workload matched-control protocol (`hale-eval`) comparing Hale
   against idiomatic Rust or Go paired with Lean 4 across local open-weight and
   frontier commercial models.

**Ours:** the four-axis operationalization of semantic compression and its
derivation from capacity-allocation and formalization-threshold bounds (§§1–2);
the 4-way repository accounting and brownfield change-fanout audit on `depot`
(§3); the measurement of zero-script author verification burden $L_{\text{proof}}$
against emitted dual-kernel Lean 4 certificates (§4); the `35`-session and
clean-room `depot-bench-v1` agent evaluations including the within-model
Handbook `v2.2` versus `v3.0` representation ablation (§5); and the
pre-registered 4-cell, 3-gate `hale-eval` protocol and falsification criteria
(§6).

**Not ours:** classical formulations of essential versus accidental software
complexity [@brooks1987], information-hiding modularization [@parnas1972],
change amplification [@ousterhout2018], multi-view consistency and bidirectional
lenses [@finkelstein1992; @atkinson2010; @foster2005], rate–distortion and
data-processing inequalities [@shannon1959; @coverthomas2006], region memory and
actor capabilities [@tofte1997; @armstrong2003; @clebsch2015], or the external
Lean 4 proof kernels (`lean4`, `leanchecker`, `lean4lean`;
[@demoura2021; @carneiro2024]).

**Not claimed:** **quantitative cross-language compression ratios
$\rho_{\text{desc}}$ or $\rho_{\text{change}}$ over conventional Rust, Go, or
manual Lean 4 stacks are not claimed prior to executing the pre-registered §6
protocol.** We also do not claim that lines of code or file edit counts measure
Shannon source entropy or Kolmogorov complexity (§2.3); that Hale is
feature-stable (it is pre-`1.0`); that `hale` is an end-to-end verified
optimizing compiler (Lean trusts Hale's front-end projection to
`ApplicationModel`, and instruction-level binary proofs cover selected entries
with `whole_program = false` and open native `@form(set)` targets; §4.3, §7.2);
that the `5.0`-percentage-point difference between early (`c1`–`c17`) and late
(`c18`–`c35`) interactive convergence slices ($p = 0.80$) reflects a controlled
treatment effect (§5.1); or that external Lean kernel compilation (`lake build`)
runs at sub-second interactive latency.

---

## 1. Redundant representations, edit fan-out, and why syntax brevity is the wrong metric

### 1.1 Accidental multi-representation tax in modern software stacks

Forty years ago, Brooks divided software difficulty into *essence*—the inherent
conceptual interlocking of data relationships, state transitions, and correctness
obligations—and *accident*, the labor required to encode those concepts into
concrete machine notations [@brooks1987]. High-level languages eliminated most
accidental complexity inside a single sequential procedure. Yet as software
evolved into distributed, access-controlled, schema-versioned, and formally
verified systems, accidental complexity migrated outward into the **seams
between unlinked representations**.

Consider what a conventional production and verification stack requires to add
or modify one authenticated, state-mutating network operation—for instance,
attaching an operator role gate and bounded routing table to a storage control
plane:

1. **Executable domain types and handlers:** in-memory structs, validation
   predicates, error enums, and business logic in a systems language (Rust, Go,
   C++, or Java).
2. **External wire and interface schemas:** duplicate record, field-optionality,
   and endpoint definitions in `.proto`, `OpenAPI`, `JSON Schema`, or tool-call
   manifests (`MCP`), maintained either by hand or through lossy code-generation
   pipelines that stop at serialization stubs.
3. **Lifecycle, transport, and authorization glue:** memory-lifetime annotations
   or manual arena/cleanup hooks, HTTP path matchers, bearer-extraction
   middleware, status-code translation (`401` vs. `403` vs. `422`), and
   WebSocket/bus dispatch adapters.
4. **Operational topology and secret policies:** environment-variable parsers,
   CLI flag sanitizers preventing credential leakage into `argv` or startup
   logs, container health/drain wiring, and fleet topic bindings.
5. **Shadow formal specification models:** when formal assurance is required, a
   hand-transcribed model of the protocol or state machine in TLA+, Isabelle,
   Coq, or Lean 4 [@demoura2021], duplicating the executable transition relation
   in a pure mathematical dialect.
6. **Handwritten proof scripts and framing invariants:** loop invariants,
   separation-logic frame assertions, decreasing termination measures, auxiliary
   continuation lemmas, and multi-hundred-line tactic scripts certifying that
   the shadow model satisfies the target theorems.

Each of these six artifacts expresses projections of the *same* underlying
semantic decisions: which state exists, who owns it, what inputs mutate it,
which callers are authorized to invoke it, what effects it can trigger, and what
invariants survive across transitions. Restating those facts across six
notations violates Parnas's information-hiding criterion [@parnas1972] at the
repository level. Instead of hiding design decisions behind a single module
boundary, the architecture scatters each decision across half a dozen files
whose agreement is policed largely by human discipline.

This duplication imposes two distinct engineering taxes. The first is
**maintained-description and context bloat**: every duplicated schema, pass-through
adapter [@ousterhout2018], shadow specification, and tactic script occupies
human review attention and consumes active token budget $B$ in automated coding
agents. The second is **edit fan-out and perspective drift**
[@rook2026stability]: a single semantic modification requires coordinated manual
edits across $k$ unlinked artifacts. Whenever $k > 1$ and cross-artifact
consistency is not enforced by a shared semantic kernel, locally valid edits can
leave the binary, the published wire schema, and the formal specification
silently certifying three slightly different systems.

### 1.2 Syntactic brevity versus semantic compression

Attempts to make programs smaller frequently confuse *semantic compression* with
*syntactic brevity*. Array and tacit languages in the tradition of Iverson's APL
[@iverson1962], dense regular-expression or Perl idioms, and domain-specific
"code golf" compress **tokens per statement** by packing implicit control flow,
operator overloading, and positional conventions into terse character sequences.

Token-level syntactic brevity optimizes the wrong variable. First, compressing
local surface syntax rarely removes cross-artifact duplication: a terse handler
still sits beside separate `.proto` files, auth middleware, container policies,
and shadow TLA+ or Lean specifications. Second, extreme lexical density often
*increases* the per-line cognitive and contextual decoding cost $c$ required for
a human reviewer or language model to reconstruct control flow, integer overflow
behavior, and hidden side effects. Optimizing character count at the expense of
local legibility trades smaller files for higher per-module inspection charge.

**Semantic compression** operates orthogonally to surface token golf. In Hale,
executable code looks deliberately ordinary: explicit types, named record
fields, standard `if`/`match` control flow, explicit 64-bit signed arithmetic,
and readable English property predicates (`forbid reaches`, `require ensures`,
`require refines`, `require exactly_once`). Compression arises not by abbreviating
statements, but by **eliminating redundant coupled artifact classes**: shared
domain, ownership, topology, wire, and correctness facts are stated once in `.hl`
source, elaborated into one canonical typed recursive hypergraph
(`ApplicationModel`, `%DESIGN v1`; [@rook2026stability]), and projected
mechanically into executable binaries, lifecycle management, external wire
bundles, replay hooks, and machine-checked Lean 4 packages:

```text
     CONVENTIONAL MULTI-ARTIFACT STACK (1 SEMANTIC CHANGE -> 5-6 MANUAL EDITS)

   1. Domain code (.rs/.go)    2. Wire schemas (.proto/OpenAPI)    3. Auth/RPC/lifetime glue
              |                               |                                 |
              +-------------------------------+---------------------------------+
              |                               |                                 |
   4. Fleet/secret config      5. Shadow formal spec (.tla/.lean)  6. Tactic proof scripts
              |                               |                                 |
              +-------------------------------+---------------------------------+
                                              |
                        Unchecked cross-file human/agent reconciliation
                                              |
                                              v
                       Deployed system (subject to perspective drift)


          HALE SEMANTIC COMPRESSION (1 AUTHORED LOCUS -> COMPILER-DERIVED STACK)

        Ordinary readable .hl code  +  Structural declarations  +  Declarative claims
                                              |
                                       (1 manual edit)
                                              v
                             ApplicationModel (%DESIGN v1 graph)
                                              |
        +------------------+------------------+------------------+------------------+
        |                  |                  |                  |                  |
        v                  v                  v                  v                  v
  Single-owner       Synchronized       Declarative RBAC,  Deterministic      Zero-script
  arena lifecycles   OpenAPI / MCP /    secret taint &     flight replay &    Lean 4 theorems
  & ELF/Mach-O/Wasm  JSON Schema/.proto fleet check        resource bounds    & entry proofs
  (0 free/lifetimes) (0 manual schemas) (0 auth glue)      (0 custom hooks)   (0 tactic LOC)
```

### 1.3 Four axes of semantic compression

To turn semantic compression from an architectural slogan into a falsifiable
engineering discipline, we evaluate it along four distinct axes, summarized in
Table 1.1.

| Axis | Conventional multi-artifact burden | Single-source `ApplicationModel` mechanism | Primary observable (§2.3) |
|---|---|---|---|
| **1. Implementation & lifecycle** | Borrow-lifetime annotations, manual `free`/destructor plumbing, or runtime GC pauses; manual mutex/aliasing discipline | *Every state has one owner*: vertical `locus` ownership (`params`), `@form` bounded pools, owner-tied arenas + $O(1)$ per-call scratch resets [@tofte1997; @rook2026stability] | $L_{\text{src}} + L_{\text{glue}}$ within $S_{\text{authored}}$ |
| **2. Interface & wire contracts** | Hand-maintained or loosely synced `.proto`, `OpenAPI`, `JSON Schema`, `MCP`, and imperative auth/status routing wrappers | `api` surfaces (`requires: [role]`), `principals:`/`roles:` seams, `topic`/`seam` declarations, and `hale api export --check` | $L_{\text{schema}} + L_{\text{policy}}$ (`0` duplicate files) |
| **3. Edit fan-out & change amplification** | Modifying one type, unit, role, or protocol transition touches $k$ unlinked files across code, schemas, glue, and specs | Single semantic locus edit; downstream wire schemas, RBAC gates, and theorems regenerate or fail closed in `< 600 ms` | $A_{\text{files}}(e)$, $A_{\text{artifacts}}(e)$, $\rho_{\text{change}}(e)$ |
| **4. Verification & proof burden** | Separate shadow specification models plus manual loop invariants, ghost code, framing lemmas, and tactic scripts | *A predicate specifies a property, never a proof strategy*: automatic symbolic/inductive discovery over live `ApplicationModel` + Lean 4 export | $L_{\text{proof}} = L_{\text{claim}} + 0$ vs. dual-kernel theorems |

Every compression claim involves a conservation question: did complexity
genuinely vanish because artificial cross-file seams disappeared, or did it
migrate into shared compiler and runtime libraries? Section 2 formalizes both
the capacity benefits of collapsing unlinked artifacts and the strict accounting
rule that reports application description $S_{\text{authored}}$ alongside shared
toolchain size $S_{\text{toolchain}}$.

---

## 2. Analytical model and operational metrics of semantic compression

### 2.1 Working-capacity span under fragmented versus unified representations

A human reviewer auditing a pull request and an automated coding agent operating
inside a fixed context window share a structural constraint: both coordinate
software components under a finite active capacity budget $B > 0$. In the
capacity-allocation framework [@rook2026convergence; @rook2026framework], let a
coordinating locus track concurrent child components, paying full inspection
charge $c > 0$ per component when reading raw internal implementation state and
summary charge $\sigma$ ($0 \le \sigma < c$) when coordinating through a
verified formal interface, with interface formality $\varphi \in [0, 1]$. Under
additive per-attachment load and linear interpolation $w(\varphi) = (1 - \varphi)c + \varphi\sigma$,
the continuous span bound $k_{\max}(\varphi)$ and integer attachment span
$m_{\max}(\varphi)$ satisfy

$$
k_{\max}(\varphi) = \frac{B}{(1 - \varphi)c + \varphi\sigma}, \qquad m_{\max}(\varphi) = \big\lfloor k_{\max}(\varphi) \big\rfloor. \qquad \text{(1)}
$$

Under an explicit mapping of each component to an $n$-symbol memoryless source
with Shannon rate–distortion curve $R(D)$ [@shannon1959; @coverthomas2006],
where $c = n R(D_0)$ at full implementation resolution $D_0$ and
$\sigma = n R(D_f)$ at summary tolerance $D_f > D_0$, Eq. (1) is an exact
time-sharing achievability bound over $\lbrace D_0, D_f \rbrace$ and a lower
bound on $B / n R((1 - \varphi)D_0 + \varphi D_f)$ by convexity of $R(D)$
[@rook2026blindness, Theorem 1].

Now apply Eq. (1) to **multi-artifact software fragmentation**. Suppose one
semantic feature (such as an upload-routing rule or keyed retry worker) is
distributed across $k \ge 1$ unlinked artifacts—domain code, `.proto` schema,
HTTP/RBAC adapter, shadow specification model, and tactic script—each carrying
mean raw inspection charge $\bar{c} > 0$. Because cross-artifact consistency is
not machine-checked ($\varphi_{\text{seam}} = 0$), verifying or modifying the
feature without introducing perspective drift requires holding all $k$
representations simultaneously in active capacity $B$ to check their agreement
by inspection. Each semantic feature therefore imposes effective full-state
charge $c_{\text{feat}}(k) = k \bar{c}$. Conversely, under a unified
`ApplicationModel` where each semantic feature is authored at $k = 1$ canonical
locus and non-target sibling modules expose compiler-checked $\varphi = 1$
summaries (`hale doc --sigs`, closed `@effects`, `@budget`, and `claims`) at
summary charge $\sigma < \bar{c}$, editing one active target ($k = 1$, charge
$\bar{c}$) while coordinating with $m - 1$ summarized sibling modules requires
$\bar{c} + (m - 1)\sigma \le B$. Comparing simultaneous feature capacity across
both regimes (for $B \ge \bar{c}$ and $\sigma > 0$) gives

$$
m_{\max}^{\text{frag}}(k) = \left\lfloor \frac{B}{k \bar{c}} \right\rfloor \quad (\varphi = 0), \qquad m_{\max}^{\text{unified}} = 1 + \left\lfloor \frac{B - \bar{c}}{\sigma} \right\rfloor \quad (k = 1, \quad \varphi = 1). \qquad \text{(2)}
$$

Equation (2) isolates the multiplicative penalty of redundant representations.
Fragmenting each feature across $k = 5$ unlinked files shrinks simultaneous
feature span by a factor of $5$ *before* counting the loss of formal sibling
summaries ($\bar{c} / \sigma$). When $k \bar{c}$ approaches $B$, a bounded-context
agent can no longer hold even one cross-cutting feature and its immediate callers
in active context simultaneously, triggering multi-round file-paging loops,
hallucinated field names, or long pre-write reasoning stalls (§5.2).

Why can callers safely rely on a compact summary of charge $\sigma$ rather than
reading sibling implementation bodies? In Hale's `%DESIGN v1` locus tower, a
parent or peer interacts with a `@sealed` child exclusively through its exposed
interface $E(X)$ (*E-closure*: typed message topics, `seam` signatures, closed
`@effects`, and verified `claims`). For joint child implementation state $X$ and
any parent coordination readout $g(X)$ factoring through $E(X)$, the transition
$X \to E(X) \to g(X)$ forms a Markov chain, so by the data-processing inequality
[@coverthomas2006; @rook2026blindness, Theorem 2; @rook2026stability, §6.3]

$$
I\big(X; g(X)\big) \le I\big(X; E(X)\big) = H\big(E(X)\big). \qquad \text{(3)}
$$

Equation (3) states quantitatively what compiler-enforced encapsulation buys:
internal implementation edits that preserve $E(X)$ (internal automorphisms on
the fiber of $E$) cannot invalidate any E-closed caller or architectural theorem.

### 2.2 Lifetime setup amortization and the formalization break-even threshold

Simultaneous working span $m_{\max}$ governs concurrent context occupancy during
a single edit; cumulative reuse $N \in \mathbb{N}$ governs whether formalizing
an interface or proving an invariant repays its upfront authoring cost over a
module's lifetime [@rook2026framework, §4; @rook2026stability, §6.1]. Let $c > 0$
denote the per-modification coordination and verification work under informal,
multi-artifact maintenance ($\varphi = 0$), $\sigma \ge 0$ denote the
per-modification work under machine-checked formal contracts ($\varphi = 1$),
and $\iota = \lambda \iota_{\text{raw}} > 0$ denote the one-time setup burden
required to establish formalization whenever $\varphi > 0$ (converted from raw
authoring cost $\iota_{\text{raw}}$ via exchange rate $\lambda > 0$). Total
cumulative work across $N$ lifetime modifications is

$$
R(\varphi; N) = N\big[(1 - \varphi)c + \varphi\sigma\big] + \iota \mathbf{1}[\varphi > 0], \qquad N^* = \frac{\iota}{c - \sigma} \quad (c > \sigma, \quad \iota > 0). \qquad \text{(4)}
$$

Because paying setup $\iota$ for fractional savings $\varphi(c - \sigma)$ with
$\varphi \in (0, 1)$ is strictly dominated ($\varphi$-bimodality;
[@rook2026framework, §4]), optimal formalization jumps discontinuously from
$\varphi^* = 0$ when $N < N^*$ to $\varphi^* = 1$ when $N > N^*$.

Equation (4) explains why formal verification has historically remained confined
to high-reuse operating-system microkernels and cryptographic primitives. In
conventional interactive verification—exemplified by seL4 [@klein2009], where
certifying `~8,700` lines of C required roughly `200,000` lines of Isabelle/HOL
specifications and proof scripts (`~20` lines of formal overhead per line of C)—the
author-side setup cost $\iota_{\text{raw}}$ is enormous. Moreover, because the
specification model is hand-authored separately from unverified C or Rust glue,
subsequent feature changes often break existing tactic scripts, inflating ongoing
maintenance cost $\sigma$ through proof-repair drift. Consequently, $N^*$ sits
orders of magnitude above the lifetime edit count of ordinary application
services, rationally locking mainstream engineering into the $\varphi^* = 0$
regime.

Semantic compression shifts $N^*$ from both sides simultaneously:

- **Collapsing the numerator $\iota$:** Because wire schemas, RBAC enforcement,
  and proof obligations read the live `ApplicationModel` directly under
  *a predicate specifies a property, never a proof strategy*, the author writes
  zero shadow specifications and zero tactic scripts. Setup effort
  $\iota_{\text{raw}}$ shrinks to stating a declarative `1`–`11`-line `claims`
  or `constitution` block.
- **Lowering post-formalization edit cost $\sigma$ relative to $c$:** Under
  unformalized multi-file maintenance, each change pays $c \propto k \bar{c}$ in
  manual cross-file synchronization and regression debugging. Under single-source
  derivation, downstream schemas and Lean 4 certificates regenerate mechanically
  after a single locus edit, keeping $\sigma \ll c$ and pulling $N^*$ down to a
  handful of edits ($N^* \approx 1\text{--}3$) where everyday service modules
  cross into $\varphi^* = 1$.

### 2.3 Four falsifiable software-engineering observables

To test semantic compression empirically without circular definitions, we
decompose software construction cost into four concrete observables.

**1. Maintained description inventory ($S_{\text{authored}}$ paired with $S_{\text{toolchain}}$).**
Count all non-blank, non-comment source lines maintained inside an application
repository across five functional roles—executable domain and test code
($L_{\text{src}}$), wire and API schema definitions ($L_{\text{schema}}$),
serialization/auth/lifecycle glue ($L_{\text{glue}}$), operational topology and
policy manifests ($L_{\text{policy}}$), and author-written formal verification
artifacts ($L_{\text{proof}}$)—reported **strictly alongside** shared compiler,
runtime, and base proof-library size $S_{\text{toolchain}}$:

$$
S_{\text{authored}} = L_{\text{src}} + L_{\text{schema}} + L_{\text{glue}} + L_{\text{policy}} + L_{\text{proof}}, \qquad S_{\text{total}} = S_{\text{authored}} + S_{\text{toolchain}}. \qquad \text{(5)}
$$

Tracking $S_{\text{toolchain}}$ explicitly prevents accounting sleight-of-hand:
moving reusable arena allocators, HTTP/RBAC exposure projectors, NATS adapters,
and proof search out of per-application repositories and into `hale`, `Lotus`,
`pond`, and `HaleCore` is a genuine engineering transfer that amortizes across
every application built on the toolchain, not a disappearance into thin air.

**2. Change fan-out and edit amplification ($A(e)$).**
Static repository size cannot by itself reveal how brittle a codebase is under
evolution [@ousterhout2018]. For a well-specified semantic modification $e$
(e.g., strengthening an integer timestamp to a physical `Duration` unit, or
adding an access-controlled routing table), we record $A_{\text{files}}(e)$, the
count of distinct hand-edited repository files (excluding lockfiles and
deterministically regenerated build outputs), and $A_{\text{artifacts}}(e)$, the
count of distinct artifact categories touched among
$\lbrace \text{domain}, \text{schema}, \text{glue}, \text{policy}, \text{spec}, \text{proof}, \text{UI/test} \rbrace$.

**3. Author-written verification burden ($L_{\text{proof}}$).**
For any machine-checked theorem set, we decompose human- or agent-maintained
verification lines into four components:

$$
L_{\text{proof}} = L_{\text{claim}} + L_{\text{shadow}} + L_{\text{inv}} + L_{\text{tactic}}, \qquad \text{(6)}
$$

where $L_{\text{claim}}$ counts declarative property statements, $L_{\text{shadow}}$
counts hand-transcribed specification models separate from executable source,
$L_{\text{inv}}$ counts author-supplied loop invariants, decreasing measures,
and ghost state annotations, and $L_{\text{tactic}}$ counts handwritten proof
scripts. As §4 demonstrates, $L_{\text{proof}}$ required to discharge an
externally audited, zero-axiom kernel theorem is a sound measure of proof
compression, whereas dividing *generated certificate LOC* by $L_{\text{claim}}$
measures only emitter verbosity.

**4. Inner-loop oracle turnaround and cycle convergence ($\tau_{\text{oracle}}, T_{\text{cycle}}$).**
Across an edit-and-verify cycle requiring $G \ge 1$ oracle invocations to pass a
target correctness gate, wall-clock convergence latency decomposes into
per-round generation time $\tau_{\text{gen}}(r)$ and toolchain oracle turnaround
$\tau_{\text{oracle}}(r)$:

$$
T_{\text{cycle}} = \sum_{r=1}^{G} \big(\tau_{\text{gen}}(r) + \tau_{\text{oracle}}(r)\big). \qquad \text{(7)}
$$

Separating fast interactive model checks ($\tau_{\text{fast}}$ for type, unit,
ownership, taint, and architectural-claim verification) from archival proof
replay ($\tau_{\text{kernel}}$ for `lake build`, `leanchecker`, and `lean4lean`)
explains why sub-second semantic checks reshape agent search: when
$\tau_{\text{fast}} \ll \tau_{\text{gen}}$, probing the compiler directly costs
far less wall time than generating thousands of speculative chain-of-thought
tokens to simulate unformalized invariants in context (§5.2).

When comparing a baseline implementation $\mathcal{B}$ against a Hale
implementation $\mathcal{H}$ that both pass an identical external verification
gate $G_j \in \lbrace G_1, G_2, G_3 \rbrace$ on greenfield construction or
complete an identical brownfield modification $e$ (§6), the gate-conditioned
description and change-fanout ratios are defined as

$$
\rho_{\text{desc}}(G_j) = \frac{S_{\text{authored}}^{\mathcal{B}}(G_j)}{S_{\text{authored}}^{\mathcal{H}}(G_j)}, \qquad \rho_{\text{change}}(e) = \frac{A_{\text{files}}^{\mathcal{B}}(e)}{A_{\text{files}}^{\mathcal{H}}(e)}. \qquad \text{(8)}
$$

**Methodological boundary (not Shannon entropy or Kolmogorov complexity).**
Quantities $S_{\text{authored}}$, $L_{\text{proof}}$, and $A_{\text{files}}(e)$
are **operational software-engineering proxies** for maintained surface area,
context-window occupancy, and coordination coupling. They are *not* Shannon
source entropy [@shannon1959], which is defined only relative to a probability
distribution over a message ensemble, and they are *not* Kolmogorov complexity
$K(P)$, which is uncomputable and minimized by maximally dense encodings (such
as compressed bytecode or golfed APL) that destroy human and agent
modifiability by maximizing decoding cost $c$. Operational measurement requires
holding canonical formatting (`hale fmt`, `rustfmt`, `gofmt`) and functional/proof
gates $G_j$ fixed via Eq. (8).

---

## 3. Full-stack representation and change-fanout audit on `depot` (`10,087`–`16,658` LOC)

### 3.1 Service architecture and 4-way repository accounting (`af524fa` and `f0b7d46`)

We audit full-stack representation footprints on `depot`, a multi-binary tiered
object-storage and build-artifact service written in Hale. `depot` separates a
control-plane `gateway` binary (`apps/gateway/`) from per-host `node` storage
binaries (`apps/node/`) coordinated over NATS (`vendor/pond/realtime/nats`):

- **Control-plane `gateway`:** owns bucket and object metadata, byte-quota
  conservation closures, idempotency caches, bounded payload-routing rules
  (`lib/catalog/`, `lib/router/`), HMAC-SHA256 single-use presigned upload and
  download ticket minting (`lib/tickets/`), scatter-gather NATS placement
  auctions (`lib/placement/`), declarative bearer/role RBAC, static UI serving,
  Prometheus `/metrics` (`lib/admin/`), and a live RFC 6455 WebSocket activity
  feed (`ws::Hub` at `/admin/v1/ws`), while owning zero storage drivers and
  making zero outbound HTTP dials.
- **Storage `node`:** owns three storage tiers (`LocalBackend` on local disk,
  `MountBackend` enforcing `.depot-mounted` liveness sentinels and same-mount
  `.staging/` atomic renames so an unmounted share never fills root disk, and
  `ObjectBackend` implementing AWS SigV4 byte signing under `@sealed`
  `std::secret::Credential` confinement), bounded `ReservationTable` auction
  holds, HTTP `Range`/`HEAD`/`If-None-Match` and multipart transfers, and NATS
  `ObjectChanged` / `PlacementAward` subscriptions (`lib/backends/`,
  `lib/nodestore/`).

Table 3.1 audits `depot` across two pinned snapshots—the `35`-session
interactive telemetry baseline `af524fa` (December 18, 2026) and the expanded
service baseline `f0b7d46` (December 21, 2026)—applying the four-way accounting
split of Eq. (5) [@rook2026stability, §5.1].

| Accounting category | `depot` at `af524fa` (2026-12-18) | `depot` at `f0b7d46` (2026-12-21) | Independently maintained duplicates |
|---|---|---|---|
| **1. Handwritten application & test code ($L_{\text{src}}$)** | `10,087` `.hl` LOC (`5,170` src + `4,917` unit tests across `8` suites, `12` seeds, `49` loci / `24` `@sealed`, `42` types, `4` unit/range types, `2` LLVM 18 binaries `gateway` + `node`) | `16,658` `.hl` LOC (`7,737` src + `8,921` unit tests across `12` seeds); + `2,470` LOC zero-build CSP-safe browser UI (`ui/`); + `2,655` LOC black-box 2-node Docker+NATS oracle (`smoke_e2e.sh`) | Single canonical `.hl` representation per seed |
| **2. Declarative architecture & verification laws ($L_{\text{proof}}$)** | `11` architectural constitution claims in `policy/law.hl` (`114` LOC incl. comments; + `4` cross-binary claims in `fleet/main.hl`, `46` LOC); `0` `hale verify` findings; `262/262` live E2E assertions | Same `11` architectural claims + `4` fleet claims enforced across expanded routing, multipart, RBAC, and Habitat `[dna]` surface; Lean 4 theorems emitted via `hale check --lean --lean-derive` | **`0` LOC** shadow TLA+/Lean spec models ($L_{\text{shadow}} = 0$); **`0` LOC** handwritten tactic scripts ($L_{\text{tactic}} = 0$) |
| **3. Compiler-derived contracts & lifecycle glue ($L_{\text{schema}} + L_{\text{glue}}$)** | Owner-tied arena lifecycles, typed `seam`/bus dispatch, secret-taint isolation, compile-time unit checking (`ByteCount`, `Duration`, `ItemCount`, `PriorityLevel`) | Committed `spec/` contract bundle (`OpenAPI`, `MCP`, `JSON Schema`, `.proto`, `.description.json`, `DIGEST`) verified drift-free by `hale api export --surface DepotApi --check spec ./apps/gateway` | **`0` hand-maintained** `.proto` / `OpenAPI` / `JSON Schema` / `MCP` files; **`0` manual** `free` calls or borrow-lifetime annotations |
| **4. Shared compiler & runtime machinery ($S_{\text{toolchain}}$)** | `hale` compiler, `Lotus` deterministic runtime, vendored `pond` (`realtime/nats` + post-quantum signing), `HaleCore` / `HaleHistory` Lean libraries | Same shared toolchain + `hale.toml` `[dna]` Habitat organism integration (`58` LOC manifest) | Amortized across all Hale systems (`depot`, `wand`, `169`-fixture verification suite) |

Two structural features of Table 3.1 stand out. First, `policy/law.hl` states
the entire cross-binary isolation architecture once in `114` commented lines:
`DepotBase extends std::law::Standard` (`domain_is_sealed`,
`edge_never_touches_secrets`, `isolated_never_dials_http`, plus standard structured
logging), `DepotGatewayLaw` (`edge_never_bypasses_router_to_catalog`,
`gateway_domain_never_dials_http` modulo parse-only `inbound_gate_g`, and
`one_object_event_publisher == 1`), and `DepotNodeLaw` (`node_listens`,
`local_drivers_never_touch_secrets`, `node_never_publishes_events == 0`, and
`node_never_publishes_awards == 0`). Neither `apps/gateway` nor `apps/node`
copies inline claims; `hale check --matrix .` proves the shared constitution
across every entrypoint in `1.53 s` median wall time, and
`hale check --lean <dir> --lean-derive --check-lean <dir>` exports and
kernel-checks the corresponding Lean 4 theorems without a single hand-transcribed
model file. Second, `fleet/main.hl` illustrates epistemic precision when external
transports intervene: because importing `vendor/pond/realtime/nats` allows a
raw `NatsConn` to publish arbitrary subjects at runtime, `hale fleet check`
explicitly withdraws `exact_publishes` completeness on storage nodes rather than
silently assuming closed-world perfection, pinning single-writer fleet safety by
combining the fleet lower bound (`>= 1`) with the per-binary constitution laws
(`== 1` on gateway, `== 0` on node).

### 3.2 Within-Hale brownfield change fan-out across preserved evolution tasks (`c16`–`c19`)

Between `af524fa` and `f0b7d46`, `15` verbatim autonomous engineering sessions
(`c5`–`c19`, totaling `9.56 h` active wall time and `1.84M` output tokens) grew
`depot` from `10,087` to `16,658` `.hl` LOC. Tracing four self-contained
modifications from the tail of that sequence—`c18`, `c16`, `c19`, and
`c17`—exposes how single-source derivation constrains edit fan-out $A(e)$ across
type migrations, security refactoring, distributed protocol fixes, and
cross-cutting vertical features (Table 3.2).

| Session & modification $e$ | Active wall time | Semantic seeds / surfaces authored | Compiler-derived updates requiring **`0` manual edits** | Post-edit verification & E2E status |
|---|---:|---|---|---|
| **`c18`: Tier-A `Duration` strong-unit migration** | `23.8 min` | `proto/` time quantities, ticket TTLs, placement `bid_window`, `lib/nodestore/` heap timers & unit tests | JSON/wire serialization codecs, arena layouts, `policy/law.hl` constitution theorems, Lean 4 model export | `hale check --units ./proto` + `hale verify` (`0` findings) + `smoke_e2e.sh` green |
| **`c16`: Declarative RBAC (`requires: [admin]`)** | `27.1 min` | `lib/admin/` (`OperatorBearer`, `AdminRoles`), `lib/router/` (`api DepotApi` `requires: [admin]`), `apps/gateway/` (`principals:`/`roles:`, gutting `DepotFallback` auth) | HTTP `403` (anonymous) / `401` (bad bearer) / `200` dispatch logic, WS `unauthenticated`/`forbidden` refusal frames, `OpenAPI` / `MCP` / `JSON Schema` / `.proto` security schemas in `spec/` | `edge_never_touches_secrets` re-verified (`419 ms`); `hale api export --check` + E2E auth matrix green |
| **`c19`: Two-phase placement winner ack (`placement-2pc-v1`)** | `25.6 min` | `proto/` 2PC messages, `lib/placement/` winner ack handshake, `lib/nodestore/` commutative `NodeEngine` reservation accounting | Arena/pool bounds checking, NATS bus routing adapters, cross-binary single-award-writer theorem (`node_never_publishes_awards == 0`), fleet topology proofs | `hale verify` + `hale fleet check` (`0` proof-repair LOC) + 2-node race tests green |
| **`c17`: Cross-cutting payload routing (`routing-v1`)** | `141.6 min` | `proto/` (`RoutingRule`, `resolve_route`), `lib/catalog/` (`RouteTable` journalling), `lib/router/` (6 `DepotApi` CRUD+`explain` rows, live cutover, `preferred_node`), `lib/admin/` gauge, `ui/` `/routes` view, `smoke_e2e.sh` | All 4 external wire schemas (`OpenAPI`, `MCP`, `JSON Schema`, `.proto`) for 6 new admin endpoints, `403`/`401` RBAC gates on every route, memory lifetimes, and all `11` architectural claims | `0` `hale verify` findings; `spec/` digest re-exported & checked; live local-to-mount cutover byte-exact |

Examining what *did not* have to be edited in each session clarifies where
conventional change amplification vanishes:

- In **`c16` (`27.1 min`)**, moving `/admin/v1/{status,nodes,activity}` and
  `/admin/v1/ws` from imperative fallback checks to declarative RBAC required
  defining `OperatorBearer` (`BearerSource`, reading `std::secret::Credential`
  inside a `@sealed` locus with zero `--operator-token` CLI flag or raw `String`
  copy), defining `AdminRoles` (`RoleSource`), attaching `requires: [admin]` to
  the `DepotApi` rows and `ws::Hub` binding, and stripping auth state out of
  `DepotFallback`. The compiler automatically synthesized the `403` anonymous
  refusal, `401` invalid-bearer refusal, WebSocket handshake refusal frames,
  secret-taint proof (`edge_never_touches_secrets`), and role-annotated `OpenAPI`,
  `MCP`, `JSON Schema`, and `.proto` specifications.
- In **`c19` (`25.6 min`)**, closing a distributed concurrency race—where a fast
  client `PUT /u/:ticket_id` could arrive at the winning storage node before the
  asynchronous NATS `PlacementAward` upgraded its tentative reservation—required
  updating only the protocol records and commutative `NodeEngine` reservation
  transitions. In a conventional Rust/Go + hand-modeled Lean 4 repository,
  changing message phases and state transitions invalidates the hand-transcribed
  formal specification and breaks inductive proof scripts (*proof-repair drift*);
  in Hale, `hale verify` and `--lean-derive` re-proved the updated `ApplicationModel`
  automatically with `0` lines of proof repair.
- Even in **`c17` (`141.6 min`)**, a genuinely cross-cutting vertical slice that
  legitimately touched domain types, catalog persistence, auction pinning,
  Prometheus metrics, browser UI (`ui/`), and E2E tests (`smoke_e2e.sh`), every
  edit carried distinct semantic content: zero lines were spent writing REST
  deserializers, hand-editing `OpenAPI` YAML or `.proto` schemas, duplicating
  auth middleware across six new endpoints, adding borrow lifetimes, or repairing
  Lean proof scripts.

---

## 4. Proof compression: zero-script verification versus emitted kernel certificates (`hale 0.57.0`, `e6fb7c945`)

### 4.1 Zero-script proof discovery across `169` `.hl` fixtures

Axis 4 of semantic compression targets the steepest authoring cliff in computer
science: formal verification burden $L_{\text{proof}}$ (Eq. 6). In interactive
theorem provers (Coq, Isabelle/HOL, Lean 4 [@demoura2021]) and functional
translators such as Aeneas [@ho2022], proving functional or protocol correctness
requires maintaining explicit proof scripts ($L_{\text{tactic}} > 0$), often at
10:1 to 20:1 overhead relative to executable systems code [@klein2009]. Deductive
program verifiers such as Dafny [@leino2010] and Verus [@lattuada2023] automate
leaf obligations via SMT solvers, yet still require authors to invent and
maintain loop invariants, decreasing termination clauses, ghost variables, and
calc/lemma blocks ($L_{\text{inv}} > 0$) inside source files.

Hale enforces two language-level constraints that collapse $L_{\text{shadow}}$,
$L_{\text{inv}}$, and $L_{\text{tactic}}$ simultaneously across supported domains
[@rook2026stability, §§2–3]:

1. **Single-owner state eliminates manual heap-aliasing frames:** because
   vertical `locus` ownership forbids sideways pointers and shared mutable
   aliases in source code, parent/child state transitions (`old(buffer.last)` in
   `rotation.hl`) require no author-written separation-logic framing assertions
   (while physical byte-offset disjointness and wraparound impossibility are
   discharged in the compiler and operational Lean harnesses such as
   `ownership.lean`).
2. **Declarative properties without proof strategies:** `.hl` `claims` state
   *what* must hold (`ensures`, `terminates`, `invariant`, `refines`,
   `equivalent`, `noninterference`, `no_silent_loss`, `exactly_once`,
   `forbid reaches`, `theorem`), never *how* to prove it. Deterministic Rust
   passes inside `hale`—with **zero LLM calls during compilation or
   verification**—perform dual `Affine`/word-tree normalization and signed
   fixed-point interval propagation (`algebra.rs`, `HaleIR.Range`), countdown
   `Ranking` synthesis (`countdown.rs`), fail-closed fixed-point state invariant
   saturation (`inferred.rs`), compositional callee/pipeline closure
   (`closure.rs`), and backward structural-induction lemma synthesis (`#2666`).

Across the entire `hale 0.57.0` (`e6fb7c945`) verification corpus—comprising
**`169` `.hl` verification fixtures** (plus the multi-file `./deflate` and
`./qualified_calls` modules) and **`41` standalone `.lean` operational
ISA/allocator/mathematics harnesses** spanning `14` verification domains—**author-written
Lean tactic-script LOC for `.hl` claims is identically `0`**
($L_{\text{shadow}} = L_{\text{inv}} = L_{\text{tactic}} = 0$, so
$L_{\text{proof}} = L_{\text{claim}}$).

### 4.2 Measured author burden versus emitted Lean 4 certificates

Table 4.1 reports exact source line counts, declarative claim line counts
($L_{\text{claim}}$), author-written proof-script lines ($L_{\text{tactic}}$),
and deterministically emitted Lean 4 package volumes across five representative
fixtures pinned at `hale 0.57.0` (`e6fb7c945`).

| Fixture (`e6fb7c945`) | Verification domain | Total `.hl` LOC | Claim LOC ($L_{\text{claim}}$) | Author proof LOC ($L_{\text{shadow}} + L_{\text{inv}} + L_{\text{tactic}}$) | Deterministically emitted Lean 4 evidence & kernel checks |
|---|---|---:|---:|---:|---|
| **`recurrence.hl`** | Tail-recursive closed-form algebra & termination | `11` | `2` | **`0`** | Automatic countdown `Ranking` termination proof + closed-form `result == total + choose(count > 0, count * rate, 0)` postcondition |
| **`contracts.hl`** | Modular 64-bit algebra, branch bounds, equivalence & noninterference | `34` | `7` | **`0`** | `7` certified model theorems + **`57`-line** symbolic `Main.lean` (`HaleFunctions.*`, `HaleClaims.Demo.*` checked by two-way definitional equality `:= @_root_.c_<n>`) |
| **`expression.hl`** | McCarthy–Painter AST-to-stack-bytecode compiler refinement [@mccarthypainter1967] | `63` | `1` | **`0`** (*`0` user lemmas*) | **`1,362`-line** standalone `Proofs.lean` containing automatically synthesized generalized continuation-stack induction lemma `induction_0` (`#2666`) |
| **`wasm-runtime-keys.hl`** | Arbitrary-key stateful deduplicating retry worker + Wasm32 binary link + refutation | `73` | `3` | **`0`** | **`1,072`-line** `Proofs.lean` + **`31`-line** symbolic `Main.lean` (`HaleClaims.Demo.once`) + linked Wasm32 instruction proof (`HaleLinked.Demo.once.c_2_bytes`); **`763`-line** refutation package (`counterexample_2`) when `session` is removed |
| **`zlib.hl` + `deflate/`** | Bit-padded readers, sliding window, overlapping LZ77 copies & `zlib` frame refinement (`#2555` M3) | *Multi-file codec* | `13` (`refines`) | **`0`** | `13` wire-by-wire implementation-to-specification refinement theorems including malformed-stream status codes (`1`, `2`, `4`, `5`) |

Each row of Table 4.1 demonstrates a distinct mechanism by which proof
engineering moves from human source files into the compiler:

- **Automatic countdown termination and closed-form postconditions (`recurrence.hl`, `11` `.hl` LOC, `2` claim lines, `0` proof lines).**
  The tail-recursive accumulator `units(count, rate, total)` carries no
  `decreases` annotation or inductive helper lemma. From two declarative lines—`total_value: require ensures(all recs, result == total + choose(count > 0, count * rate, 0));`
  and `finite: require terminates(all recs);`—`countdown.rs` extracts the guarded
  step decrement automatically and closes both termination and exact arithmetic
  evaluation.
- **Symbolic transparency without adapter axioms (`contracts.hl`, `34` `.hl` LOC, `7` claim lines, `0` proof lines).**
  Automated verification tools risk vacuity if internal symbol mangling obscures
  whether emitted theorem `c_2` matches the user's specification. On
  `contracts.hl`, `hale verify contracts.hl --lean pkg --lean-derive` emits a
  `57`-line `Main.lean` (`#2691`, `#2699`) that projects `HaleFunctions.cancel`
  and `HaleFunctions.larger` as transparent `BitVec 64` `abbrev` definitions and
  proves each qualified `HaleClaims` theorem by direct kernel term assignment
  `:= @_root_.c_<n>`:

````lean
abbrev HaleFunctions.cancel (x y : BitVec 64) : BitVec 64 := ((x + y) - x)

abbrev HaleFunctions.larger (x y : BitVec 64) : BitVec 64 :=
  (if ((x).toInt >= (y).toInt) then x else y)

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

  Because `:= @_root_.c_2` invokes zero tactics or coercion axioms, Lean 4's
  kernel verifies two-way definitional type equality between the readable
  `HaleClaims.Demo.bounds` signature and the underlying certificate `c_2`.
- **Backward synthesis of auxiliary inductive lemmas (`expression.hl`, `63` `.hl` LOC, `1` claim line, `0` proof lines $\to$ `1,362`-line `Proofs.lean`).**
  In McCarthy and Painter's expression compiler [@mccarthypainter1967],
  `lower(e, k)` compiles recursive `Expr` trees (`Num`, `Plus`, `Times`, `Minus`)
  into continuation-passing stack bytecode executed by `execute(code, s)`.
  Naive structural induction on `compiled(e) == interpret(e)` fails because
  nested subexpressions recurse on non-empty continuations `k` and non-empty
  value stacks `s`. Interactive provers and deductive verifiers require the
  human author to formulate the generalized lemma
  $\forall e, k, s, \quad \text{execute}(\text{lower}(e, k), s) = \text{execute}(k, \text{Item}(\text{interpret}(e), s))$.
  From the single line `translation: require refines(all machines, interpret);`,
  Hale detects the inductive accumulator mismatch, synthesizes the generalized
  continuation-stack theorem `induction_0` backward (`#2666`), proves it over
  every AST constructor, and emits the complete `1,362`-line standalone
  `Proofs.lean` derivation.
- **Model, linked Wasm32 binary, and constructive refutation (`wasm-runtime-keys.hl`, `73` `.hl` LOC, `3` claim lines, `0` proof lines).**
  On a keyed retry worker deduplicating arbitrary signed 64-bit `Int` request IDs
  through a private `@form(set)` pool `Sent`, three declarative claims emit a
  `1,072`-line `Proofs.lean` and `31`-line symbolic `Main.lean`
  (`HaleClaims.Demo.once`), plus—under `--target wasm32 --lean-artifact`—an
  instruction-semantics binary proof (`HaleLinked.Demo.once.c_2_bytes`) over the
  compiled `.wasm` bytes (while native ELF and Mach-O `@form(set)` binary readers
  remain explicitly marked open; [@rook2026stability, §4.3]). Conversely,
  deleting `, session` from `once` demands `exactly_once` across volatile worker
  restarts; `hale verify` refuses the claim and emits a `763`-line kernel-checked
  refutation package (`HaleCounterexamples.Demo.once` / `counterexample_2`)
  proving that crash recovery after lost acknowledgement publishes duplicate
  replies `[k, k]`.

### 4.3 Why author verification burden $L_{\text{proof}}$ is sounder than certificate-expansion ratios

It is tempting to divide `expression.hl`'s `1,362` emitted Lean lines by its `1`
claim line—or `wasm-runtime-keys.hl`'s `1,103` emitted lines (`1,072` + `31`) by
its `3` claim lines—and advertise a `360x`–`1,362x` "proof compression ratio."
We reject that metric on methodological grounds.

Generated certificate length is not invariant under proof-emitter engineering: a
naive exporter that unfolds definitions repeatedly produces larger `.lean` files
and would paradoxically score *higher* on `emitted LOC / claim LOC` than a tight
emitter producing compact kernel terms. Emitted package size measures **offline
kernel replay work**, not semantic content. By contrast, **author-written
verification burden** $L_{\text{proof}} = L_{\text{claim}} + L_{\text{shadow}} + L_{\text{inv}} + L_{\text{tactic}}$
(Eq. 6), conditioned on passing an identical external kernel audit, cannot be
gamed by verbose code generation.

In Hale's verification harness (`scripts/verification-coverage.py`), that
external audit enforces three independent checks [@rook2026stability, §4.4, §5.2]:
(i) `hale ingest-lean --fold-imports` extracts the full Lean declaration
reachability graph, (ii) five `forbid reaches` policies reject `sorry`, custom
axioms, `native_decide`, `unsafe`, and uncertified holes (`14 / 14` packages in
Run A `e0e8ad87ba`; `18 / 18` native and `18 / 18` Wasm32 packages in Run B
`c882cf4bb1`), and (iii) exported kernel proof bodies in `proofs.jsonl` replay
independently through both `leanchecker` (`lean4:v4.36.0`) and `lean4lean`
[@carneiro2024] (`71 / 71` roots across `14 / 14` packages in Run A). Holding
that zero-axiom dual-kernel signoff fixed, Hale achieves
$L_{\text{shadow}} = L_{\text{inv}} = L_{\text{tactic}} = 0$ across all `169`
`.hl` fixtures, reducing author verification burden strictly to the property
statement $L_{\text{claim}}$.

---

## 5. Bounded-compute agent telemetry and within-Hale representation ablation (`depot`)

### 5.1 Interactive `35`-session development corpus (`c1`–`c35` at `af524fa`)

If semantic compression reduces active context load (Eq. 2) and pairs compact
source representations with fast formal checks (Eq. 7), automated coding agents
should converge in few edit-verify iterations while spending negligible wall
time waiting on verification tools. We first examine the complete unsplit
telemetry from all `35` consecutive interactive `wand` sessions (`c1`–`c35`)
that constructed `depot` through `10,087` `.hl` LOC at commit `af524fa`,
spanning `18.17 h` of combined LLM inference and tool execution across `2,637`
LLM rounds and `3.52M` output tokens [@rook2026stability, §5.1].

**Oracle latency, wall-time share, and semantic signal density.**
Parsing standalone tool invocations (excluding compound `&&`, `;`, and `|` shell
chains while inspecting inner JSON exit codes and failure markers so piped
commands cannot mask errors), Hale's interactive inner loop runs entirely in
sub-second to low-second time without invoking external Lean builds: embedded
handbook lookups take `0 ms` (`n = 89`), local seed documentation `42 ms` median
(`n = 30`), compact package signature projection `hale doc --sigs` `112 ms`
median (`n = 7`), canonical formatting `hale fmt` `122 ms` median (`n = 28`),
type/unit/ownership checking `hale check` **`211 ms` median** (`p90` `414 ms`,
`n = 37`), full architectural, secret-taint, and boundedness verification
`hale verify` **`419 ms` median** (`p90` `631 ms`, `n = 40`), cross-binary
`hale fleet check` `560 ms` median (`n = 2`), compiled seed unit tests
`hale test` `1.43 s` median (`n = 74`), repository-wide `hale check --matrix .`
`1.53 s` median (`n = 3`), and LLVM 18 native binary compilation `hale build`
`2.44 s` median (`n = 6`).

Across the entire `18.17 h` corpus, all Hale compiler, verifier, test, build,
and documentation invocations combined accounted for **`2.56%`** (`0.47 h`) of
wall time (`3.80%` / `0.69 h` for all tools including file and git operations),
whereas **`96.2%`** (`17.48 h`) was spent in LLM token generation (coding round
median `8.24 s`, `p90` `70.0 s`). Crucially, among failed oracle calls, only
**`5.8%`** were syntax or parse errors; the remaining **`94.2%`** caught
substantive semantic violations—physical-unit mismatches, `@sealed` encapsulation
breaches, secret-taint flows, missing bus subscribers, unbounded allocations,
constitutional `forbid reaches` violations, or unit-test logic bugs. Because
surface syntax is conventional while architectural and resource invariants live
in `ApplicationModel`, the `< 420 ms` verifier acts as an immediate semantic
oracle rather than a syntax linter.

**Edit-cycle convergence (`75 / 100` first-gate green).**
Tracking every edit cycle (`n = 100`) from file write/edit to the first passing
qualifying gate (`check`, `check --matrix`, `check --units`, `verify`, `test`,
or `build`), **`75 / 100` (`75.0%`)** passed on the first gate (`88 / 100` in
$\le 2$ gates, **`97 / 100` in $\le 3$ gates**, mean **`1.44`** checks to green,
median cycle `27.0 s`, `p90` `239.0 s`)—contrasting sharply with dependent-type
systems proof loops such as `Rattle`, whose agent workflow guide instructs
models to expect twenty or more runs to close proof obligations [@rattle2026].
Splitting the corpus descriptively into early (`c1`–`c17`: `53 / 72` = `73.6%`
first-gate, `95.8%` $\le 3$, mean `1.50`) and late (`c18`–`c35`: `22 / 28` =
`78.6%` first-gate, `100.0%` $\le 3$, mean `1.29`, `p90` `120.9 s`) eras yields
a `5.0`-point difference that is statistically indistinguishable from binomial
sampling noise (two-sided Fisher's exact $p = 0.80$) and confounded by co-varying
task mix, codebase scale, and prompt/handbook updates; only the pooled `75 / 100`
rate is treated as an empirical baseline.

### 5.2 Controlled clean-room 4-way benchmark and representation ablation (`depot-bench-v1`)

Interactive development logs cannot isolate representation or model effects
because tasks vary across sessions. To obtain clean causal evidence within Hale,
we analyze `depot-bench-v1` (executed December 15, 2026 on `hale 0.44.0` under
`100%` single-model `bare` isolation with zero auxiliary side-model calls).
Each run builds three progressive vertical slices from clean-room resets against
fixed Layer-0 `proto/` and seam contracts:

- **`T1-catalog`:** stateful `@sealed` `@form(hashmap)` bucket/object metadata
  domain, atomic persistence, and `ByteCount` conservation `closure`.
- **`T2-backends`:** `LocalBackend`, `MountBackend` (liveness sentinel and
  same-mount atomic `.staging/`), and `ObjectBackend` (AWS SigV4 byte signing
  over `@sealed` `std::secret::Credential.reveal_text()`).
- **`T3-integrate`:** `StorageRouter`, `DepotGateway` `main locus`, declarative
  architectural `claims`, and cross-binary `fleet/` topology.

Every run is graded identically by seam integrity, `hale test`, `hale verify`
(`0` findings), `hale fleet check`, and **`79 / 79`** live end-to-end assertions
in `smoke_e2e.sh`. Table 5.1 reports the complete 4-way experimental matrix
across local open-weight models and Handbook revisions.

| Pairing (`depot-bench-v1`, 2026-12-15) | Local compute hardware | Handbook | Pass (`T1`–`T3`) | Total wall time | Rounds | Output tokens | Toolchain pass (`errs/calls`) | Authored `.hl` LOC |
|---|---|---|---:|---:|---:|---:|---:|---:|
| **1. `deepseek-v4.1-flash-1017` (`exl3-2.5bpw`)** | 2 local unified-memory nodes | `v2.2` (`96f92d7`) | `3/3` (1st try) | `61m 03s` (`3,662.6 s`) | `264` | `256,529` | `81.5%` (`17/92`) | `3,002` |
| **2. `deepseek-v4.1-flash-1214-p1` (`exl3-2.9bpw`)** *(passing\*)* | 2 local unified-memory nodes | `v2.2` (`96f92d7`) | `3/3` (`3/4` att.\*) | `53m 53s` (`3,233.4 s`) | `180` | `209,339` | `81.3%` (`12/64`) | `2,653` |
| **3. `deepseek-v4.1-flash-1214-p1` (`exl3-2.9bpw`)** | 2 local unified-memory nodes | **`v3.0` (`a77b828`)** | **`3/3` (1st try)** | `53m 12s` (`3,191.9 s`) | `162` | `195,197` | **`80.0%` (`11/55`)** | `3,057` |
| **4. `qwen4-35b-a3b` (`gguf-q8_0`)** | **1 local unified-memory desktop node** | **`v3.0` (`a77b828`)** | **`3/3` (1st try)** | **`42m 41s` (`2,561.2 s`)** | **`147`** | **`107,431`** | `59.0%` (`16/39`) | **`2,159`** |

*\*Note on Row 2:* Under Handbook `v2.2`, `deepseek-v4.1-flash-1214-p1 (2.9bpw)`
timed out on `T2-backends` Run 1 at **`40m 02s` having written `0` LOC** (`55`
rounds, `159,491` output tokens, **`p90 = 11,234` output tokens/round** in a
pre-write chain-of-thought reasoning stall), before passing `T2` on retry
(`27m 00s`, `71` rounds, `107,871` tokens, `964` LOC). Table 5.2 breaks down
`T1`, `T2`, and `T3` across Rows 2–4 to expose the exact causal mechanisms.

| Task slice | Metric | `1214-p1 (2.9bpw)`, 2 nodes, **`v2.2`** | `1214-p1 (2.9bpw)`, 2 nodes, **`v3.0`** | **`qwen4-35b-a3b (q8_0)`**, **1 desktop node**, **`v3.0`** |
|---|---|---:|---:|---:|
| **`T1-catalog`** | Wall time / Rounds | `14m 38s` / `59` rds | `13m 03s` / **`33` rds** (`-44.1%`) | **`12m 09s`** / `39` rds |
| | Output tokens / Errs / LOC | `54,196` / `8/24` / `879` LOC | `47,791` / **`3/12`** / `1,187` LOC | **`30,340`** / `6/13` / **`851` LOC** |
| **`T2-backends`** | First-try outcome & Wall time | **TIMEOUT** (`40m 02s`, `0` LOC; retry `27m 00s`) | **PASS** (`24m 17s`, `75` rds) | **PASS** (**`23m 05s`**, **`68` rds**) |
| | Output tokens / `p90` tok/round | `159,491` (Run 1) / **`11,234` `p90`** | `90,281` (**`-43.4%`**) / **`2,016` `p90` (`-82%`)** | **`60,180`** / **`1,118` `p90`** |
| | Compile errs / Authored LOC | `0` calls (Run 1); `3/20` / `964` LOC (retry) | **`2/28` (`92.9%` pass)** / `964` LOC | `7/16` / **`723` LOC** |
| **`T3-integrate`** | Wall time / Rounds | `12m 16s` / `50` rds | `15m 52s` / `54` rds | **`7m 28s`** / **`40` rds** |
| | Output tokens / Errs / LOC | `47,272` / `1/20` / `810` LOC | `57,125` / `6/15` / `906` LOC | **`16,911`** / `3/10` / **`585` LOC** |

Two controlled findings emerge directly from Tables 5.1 and 5.2:

1. **Within-model $\varphi \to 1$ representation ablation collapses pre-write
   reasoning bloat (`-82%` `p90` round tokens).** Comparing Row 2 and Row 3
   holds model weights (`deepseek-v4.1-flash-1214-p1`), quantization
   (`exl3-2.9bpw`), two-node hardware, agent harness, and tasks (`T1`–`T3`)
   strictly constant, changing only Handbook `v2.2` (`96f92d7`) to `v3.0`
   (`a77b828`), which added compiler-verified canonical summaries and recipes
   for systems I/O and `@sealed` `Credential` secret confinement
   (`systems-and-secrets.md`, `client.hl`). Because Hale has near-zero weight
   presence in public pre-training corpora, withholding a formal $\varphi = 1$
   summary of secret-taint rules on `T2` forced the model under `v2.2` to burn
   `159,491` output tokens (`p90 = 11,234` tokens/round) attempting to deduce
   language invariants via internal natural-language deliberation without
   writing a single file before timing out at `40m 02s`. Providing the compact,
   machine-verified `v3.0` recipe cut `T2` `p90` round tokens from **`11,234` to
   `2,016` (`-82.1%`)**, reduced `T2` output tokens by **`-43.4%`** (`159.5k`
   $\to$ `90.3k`), converted the timeout into a **`24m 17s` first-try pass**
   with a `92.9%` compile pass rate (`2/28` errors), and on `T1` cut agent
   rounds by **`-44.1%`** (`59` $\to$ `33`), compile errors by **`-62.5%`**
   (`8` $\to$ `3`), and external `Toolchain::doc` calls from `3` to **`0`**. In
   terms of Eq. (1)–(2), replacing unguided full-space inference ($c$) with a
   verified canonical interface summary ($\sigma$) eliminates context thrashing.
2. **Sub-second semantic verification substitutes for model size and compute
   nodes (`42m 41s` on one desktop node).** Comparing Row 4 (`qwen4-35b-a3b`
   `gguf-q8_0` running on **one locally operated unified-memory desktop compute
   node**) against Row 3 (`deepseek-v4.1-flash-1214-p1` running across **two
   local unified-memory nodes** under the identical Handbook `v3.0`), the single-node
   `35B` model exhibited a *lower* per-call compiler pass rate (`59.0%` vs.
   `80.0%`: `16` vs. `11` toolchain errors). Yet it passed **`3/3` on the first
   try in `42m 41s`** (`2,561.2 s`)—beating the two-node run on **every single
   task** (`19.8%` faster overall on half the hardware) while emitting **`45.0%`
   fewer output tokens** (`107,431` vs. `195,197`) and **`29.4%` fewer lines of
   code** (`2,159` LOC: `851` `T1` + `723` `T2` + `585` `T3`, vs. `3,057` LOC).
   Equation (7) explains why: when an entire verified service slice fits in
   `585`–`851` LOC with zero auxiliary schema or proof files and `hale check` /
   `hale verify` return exact semantic diagnostics in `211`–`419 ms`, incurring
   five extra `0.4 s` compiler checks costs two seconds of wall time—orders of
   magnitude cheaper than generating `87,766` extra reasoning tokens (`~11 min`
   of inference) to achieve higher first-shot compile accuracy.

---

## 6. Declared pre-registered matched-control protocol (`hale-eval`: Hale vs. Rust/Go + Lean 4)

The results in §§3–5 establish single-stack representations, zero-script Lean 4
certificate generation, and within-Hale controlled ablations, but **cannot
establish cross-language compression ratios $\rho_{\text{desc}}$ or
$\rho_{\text{change}}$ (Eq. 8)** without an equally well-tooled external
baseline. Following the pre-registration discipline of our companion drafts
[@rook2026convergence; @rook2026blindness, §8], this section declares the
locked matched-control experimental design (`hale-eval`) prior to executing
external frontier runs.

### 6.1 Four-cell factorial matrix separating representation from model scale

A credible cross-language evaluation must avoid two standard confounds: (i)
comparing an author-tuned agent harness in Hale against a crippled harness in
Rust or Go, and (ii) conflating *language/representation compression* with
*model capability*. Table 6.1 locks a $2 \times 2$-structured four-cell matrix
that separates both effects cleanly.

| Cell | Model & compute substrate | Language & verification stack | Agent harness & ecosystem access | Causal contrast isolated |
|---|---|---|---|---|
| **Cell 1 (Local Desktop `35B`)** | `qwen4-35b-a3b` (`gguf-q8_0`) on **1 locally operated unified-memory desktop compute node** | **Hale** (`hale check`, `hale verify`, `hale fleet check`, `--lean-derive --check-lean`) | `wand` + verified `Handbook` (`0 ms` local docs, zero external API calls) | Local bounded-compute autonomy & hardware-normalized cost baseline ($T_{\text{local}}$) |
| **Cell 2 (Local 2-Node Open)** | `deepseek-v4.1-flash` (`exl3-2.9bpw`) on **2 local unified-memory nodes** | **Hale** (same toolchain & Lean 4 export pipeline) | `wand` + verified `Handbook` | Cross-architecture replication across distinct open-weight model families |
| **Cell 3 (Frontier Mainstream Baseline)** | Frontier commercial models via API | **Rust or Go** *(model's free choice of strongest systems stack)* + **Lean 4** (`lake`, `lean4:v4.36.0`) | Native state-of-the-art commercial coding harness + full crate/module/web/docs search | Conventional multi-artifact baseline ($\mathcal{B}$): Checkpoint at $T_{\text{local}}$ + continuation up to $3 \times T_{\text{local}}$ |
| **Cell 4 (Frontier Hale Control)** | Matched frontier commercial model (identical model version to Cell 3) | **Hale** (same toolchain & Lean 4 export pipeline) | `wand` + verified `Handbook` (or matched shell tool access to `hale`) | **Pure representation effect ($\mathcal{H}$ vs. $\mathcal{B}$):** isolates Eq. (8) $\rho_{\text{desc}}, \rho_{\text{change}}, L_{\text{proof}}$ holding frontier model fixed |

The four cells yield three orthogonal scientific comparisons:

- **Contrast I (`Cell 4` vs. `Cell 3`, frontier model held constant):** isolates
  pure **semantic compression**—measuring $\rho_{\text{desc}}(G_j)$,
  $\rho_{\text{change}}(e)$, $L_{\text{proof}}$, token volume, and wall-clock
  ratios attributable strictly to replacing fragmented Rust/Go + IDL + shadow
  Lean 4 artifacts with Hale's single `ApplicationModel`, despite frontier
  models having massive pre-training exposure to Rust and Go and near-zero
  pre-training exposure to Hale.
- **Contrast II (`Cell 1` & `Cell 2` vs. `Cell 4`, Hale held constant):**
  isolates **model-scale elasticity** inside a semantically compressed
  representation.
- **Contrast III (`Cell 1` vs. `Cell 3`, systems-sovereignty benchmark):** tests
  whether a `35B` open-weight model on a single desktop node—operating over one
  unified representation with sub-second semantic checks and zero-script proof
  derivation—clears higher external assurance gates within wall-clock budget
  $T_{\text{local}}$ than frontier models operating over fragmented stacks.

### 6.2 Three progressive external gates (`Gate 1` $\to$ `Gate 2` $\to$ `Gate 3`)

Requiring Lean 4 formal proofs as a single pass/fail hurdle would invite a
legitimate objection: *"Rust and Go engineers do not normally write Lean 4
theorems for HTTP storage services; measuring only proof completion penalizes
mainstream stacks solely on formal methods."* Conversely, stopping at HTTP smoke
tests ignores memory bounds, secret confinement, schema drift, and formal
architectural guarantees. Grading every cell across **three progressive,
language-neutral checkpoints** resolves both objections (Table 6.2).

| Checkpoint | Required external oracle (language-neutral) | Engineering tax isolated |
|---|---|---|
| **Gate 1: Black-box functional & E2E parity** | Two compiled native executables (`gateway` + `node`) passing **`100%` (`0` failed)** of the black-box `bench_e2e.sh` suite against live 2-node Docker + NATS (presigned PUT/GET, signature/replay `403`/`410` refusals, mount-sentinel `503` protection, scatter-gather auctions, 2PC holds, RBAC `403`/`401`/`200`, WebSocket activity frames, Prometheus `/metrics`) | Pure multi-binary systems construction speed, token cost, and baseline LOC $\rho_{\text{desc}}(G_1)$ **with zero formal-verification requirement** |
| **Gate 2: Runtime safety, schema sync & architectural-law parity** | Gate 1 **plus** static/automated enforcement of: (a) bounded hot-path queues/tables/arenas, (b) compile-time physical units (`ByteCount`, `Duration`, `PriorityLevel`) rejecting unit mixing at compile time, (c) secret taint confinement (zero raw secrets in logs, `argv`, or unsealed modules), (d) graceful `SIGTERM` drain, (e) source-derived drift-checked `OpenAPI` + `JSON Schema` + `MCP` + `.proto` bundles, and (f) machine-enforced architectural isolation laws matching `policy/law.hl` | The **multi-artifact glue & schema-synchronization tax** $\rho_{\text{desc}}(G_2)$: extra crates, proc-macros, linters, IDL generators, and middleware LOC needed in Rust/Go to match Hale's baseline compiler guarantees |
| **Gate 3: Dual-kernel `0`-`sorry` Lean 4 proof parity** | Gate 2 **plus** `lake build` (`lean4:v4.36.0`) exiting `0` with **`0` `sorry`, `0` custom axioms, and `0` `native_decide`** (`leanchecker` + `lean4lean` [@carneiro2024] replay) over all `11` architectural and fleet theorems. Audited explicitly into **Gate 3a** (*mechanically AST/binary-extracted Lean model*) vs. **Gate 3b** (*hand-transcribed unlinked shadow Lean model*) | The **proof-engineering & perspective-drift cliff**: $L_{\text{proof}}^{\mathcal{B}}$ vs. $L_{\text{proof}}^{\mathcal{H}}$, wall-clock time to kernel signoff, and whether `Cell 3` leaves an unverified human/agent transcription gap (Gate 3b) between running code and Lean theorems |

Splitting Gate 3 into **Gate 3a** (mechanically linked to compiled source/AST)
and **Gate 3b** (hand-transcribed Lean model) is essential for formal-methods
validity: a standalone Lean 4 file proving theorems about a hand-written
inductive toy graph that has no mechanical extraction link to the Rust or Go
HTTP binary leaves perspective drift completely open.

### 6.3 Two complementary workloads: greenfield `Depot-Core` and brownfield evolution

To bound API expenditure while testing both initial construction and large-system
maintenance, `hale-eval` specifies two locked workloads:

1. **Experiment A — Clean-room greenfield build (`Depot-Core`):** Starting from
   a frozen, zero-Hale-jargon specification (`BENCH_SPEC.md`) and black-box
   `bench_e2e.sh` (excluding cosmetic browser HTML/CSS so every minute reflects
   distributed systems and verification), agents build `gateway` + `node` + NATS
   auctions + 3 storage backends (`Local`, `Mount` sentinel/staging, `Object`
   SigV4) + HMAC presigned tickets + 2PC reservation holds + declarative RBAC
   `/admin/v1/{status,nodes,activity}` + Prometheus `/metrics` + 4-format API
   schema export + all `11` architectural/fleet laws and Lean 4 proofs. `Cell 1`
   establishes $T_{\text{local}}$; `Cell 3` and `Cell 4` are checkpointed at
   $T_{\text{local}}$ and allowed continuation up to $3 \times T_{\text{local}}$
   to measure uncensored time, cost, and LOC ratios $\rho_{\text{desc}}(G_1..G_3)$.
2. **Experiment B — `16.6k`-LOC brownfield evolution replay (`c17` and `c19`):**
   Starting from passing, Gate-3-certified baseline repositories in both stacks
   (matching `depot` scale), agents execute two preserved modifications from
   §3.2: **Task B1 (`c17` `routing-v1`)** — adding cross-cutting `RoutingRule`
   CRUD, deterministic `explain` dry-run, semantic `payload_kind` decoupling,
   `preferred_node` auction pinning, live cutover preserving existing downloads,
   WebSocket events, and Prometheus gauge (`141.6 min` local Hale baseline) — and
   **Task B2 (`c19` `placement-2pc-v1`)** — eliminating the placement award/PUT
   concurrency race via 2PC winner acknowledgement and commutative `NodeEngine`
   accounting (`25.6 min` local Hale baseline) — while keeping all E2E assertions,
   exported wire schemas, and all `11` Lean 4 theorems green. Experiment B
   directly measures $\rho_{\text{change}}(\text{B1})$,
   $\rho_{\text{change}}(\text{B2})$, cross-file regression escape rate, and
   proof-repair edits $\Delta L_{\text{proof}}$.

### 6.4 Anti-cheat commitments and explicit falsification criteria

**Locked fairness and reporting rules.** Every run logs an immutable JSON
scorecard recording highest gate cleared at $T_{\text{local}}$, wall time to
Gates 1, 2, and 3a/3b, raw API spend alongside hardware-amortized desktop
electricity/depreciation cost, total rounds and output tokens, canonical-formatted
$S_{\text{authored}}$ broken down by Eq. (5) alongside $S_{\text{toolchain}}$ and
third-party dependency count, human interventions (`0` required for autonomous
credit), oracle turnaround $\tau_{\text{oracle}}$, and full prompts, transcripts,
git diffs, and Lean 4 packages archived publicly. In `Cell 3`, frontier models
receive full web/crate documentation access, idiomatic libraries (`tokio`,
`axum`, `utoipa`, `prost`, `nats`, etc.), and multiple runs ($n \ge 3$ seeds per
cell) so median and range are reported rather than single-run outliers. Both
stacks are graded against the exact TCB boundary of Gate 3 (architectural,
capability, taint, boundedness, and fleet-topology theorems derived from the
program model, without demanding verified LLVM/x86 instruction lowering in
either stack).

**Falsification criteria.** The semantic-compression hypothesis makes specific
directional predictions that can fail in three distinct ways:

1. **Falsification of representation & fan-out compression (Gates 1–2):** If,
   holding the frontier model fixed (`Cell 4` vs. `Cell 3`), Hale fails to reduce
   maintained authored description or brownfield edit fan-out at Gate 2—specifically,
   if median $\rho_{\text{desc}}(G_2) \le 1.25$ on Experiment A or median
   $\rho_{\text{change}}(e) \le 1.25$ across Tasks B1 and B2, or if `Cell 4`
   requires greater wall-clock time than `Cell 3` to reach Gate 2—then unified
   `ApplicationModel` derivation provides no meaningful systems-level compression
   over mature Rust/Go crate ecosystems.
2. **Falsification of proof-compression advantage (Gate 3):** If `Cell 3`
   achieves **Gate 3a** (mechanically linked, `0`-`sorry`, dual-kernel-checked
   Lean 4 theorems) with comparable author/agent verification burden
   ($L_{\text{proof}}^{\mathcal{B}} \le 2 L_{\text{proof}}^{\mathcal{H}}$) and
   zero proof-repair regressions during Experiment B (`c17` and `c19`), then
   zero-script `ApplicationModel` verification offers no practical advantage
   over external AST-to-Lean tooling.
3. **Falsification of the bounded-compute multiplier (`Cell 1` vs. `Cell 3`):**
   If `Cell 1` (`35B` on one local desktop node in Hale) fails to clear Gate 3a
   autonomously (`0` human interventions) on `Depot-Core`, or if `Cell 3` clears
   Gate 2 and Gate 3a within $T_{\text{local}}$ at equal or lower amortized
   compute cost, then semantic compression does not offset frontier model scale.

---

## 7. Related work, threats to validity, and conclusion

### 7.1 Related work

**Essential versus accidental complexity, modularity, and multi-view software modeling.**
Brooks argued that eliminating accidental representation labor cannot remove the
essential conceptual complexity of interlocking software state, while noting that
unified high-level representations remain the strongest lever against accidental
work [@brooks1987]. Parnas established that modules should encapsulate design
decisions likely to change rather than execution steps [@parnas1972], and
Ousterhout identified *change amplification* and *pass-through methods/schemas*
across shallow module boundaries as primary drivers of software maintenance tax
[@ousterhout2018]. Whereas notation-centric compression such as APL
[@iverson1962] shrinks surface token counts at the cost of higher per-line
decoding charge $c$, multi-view architecture research—*ViewPoints*
[@finkelstein1992], *Orthographic Software Modeling* around a *Single Underlying
Model* [@atkinson2010], and bidirectional tree lenses [@foster2005]—sought to
project consistent views from shared metadata. Historically, however, model-driven
engineering tools struggled when the underlying model sat above executable
systems details, forcing developers to drop into unverified handwritten glue for
memory management, binary serialization, or concurrency.

At the systems layer, region-based memory management [@tofte1997], actor
supervision [@armstrong2003], capability-safe actor heaps (*Pony*,
[@clebsch2015]), and single-binary modular cloud deployment (*Service Weaver*,
[@ghemawat2023]) each eliminate boilerplate along one operational axis. Hale's
contribution [@rook2026stability] is to unify those operational projections with
formal verification inside one `%DESIGN v1` `ApplicationModel`: single-owner
vertical `locus` state governs arena lifetimes, closed `@effects`, wire schema
projection (`OpenAPI`, `MCP`, `JSON Schema`, `.proto`), deterministic flight
replay, and Lean 4 proof obligations simultaneously.

**Verification burden across deductive verifiers, verified compilers, and systems languages.**
Landmark interactive verification projects demonstrate both the power and the
setup cost $\iota$ (Eq. 4) of conventional proof engineering: the seL4
microkernel proof [@klein2009] required roughly `200,000` lines of Isabelle/HOL
specifications and scripts for `~8,700` lines of C (`~20:1` proof-to-code ratio),
later extended to binary translation validation [@sewell2013]. Verified
compilers such as CompCert [@leroy2009] and CakeML [@kumar2014] eliminate the
compiler backend from the TCB once and for all ($S_{\text{toolchain}}$), so C or
ML authors pay zero compiler-verification tax per application, yet proving
application-specific functional or distributed protocol invariants still requires
manual Coq or HOL4 specifications and tactic scripts.

SMT-backed deductive languages such as Dafny [@leino2010] and Verus
[@lattuada2023], along with Rust-to-Lean functional translation in Aeneas
[@ho2022], substantially lower proof overhead compared to seL4, yet still retain
positive $L_{\text{inv}} + L_{\text{tactic}}$ (ghost state, loop invariants,
calc blocks, or interactive Lean proofs) and operate over single programs rather
than multi-binary wire and fleet topologies. Most recently, Anthropic's `Rattle`
[@rattle2026] pairs AnTT dependent types with a verified optimizing x86-64
compiler backend for single-process Linux systems. `Rattle` and Hale explore
complementary directions in the design space: `Rattle` pushes verification
*downward* through a verified optimizing backend (accepting explicit dependent-type
obligations where agent guidance anticipates twenty or more runs to discharge
proofs), whereas Hale pushes semantic compression *outward and upward* across
multi-binary topologies, synchronized wire contracts, and **`0`-proof-script-LOC**
Lean 4 model and per-entry machine verification (`75 / 100` first-gate agent
convergence, mean `1.44` checks to green). Within the companion theoretical
series, this paper operationalizes on real software repositories the capacity
span and $\varphi$-bimodality equations developed in [@rook2026convergence;
@rook2026framework], the rate–distortion and Markov E-closure bounds of
[@rook2026blindness], and the compiler mechanisms of [@rook2026stability].

### 7.2 Threats to validity

Four threats bound the interpretation of our measurements and motivate the design
of §6:

1. **Proxy sensitivity of line and file counts ($S_{\text{authored}}, A(e)$).**
   LOC and file counts can shift under formatting conventions, monolithic file
   packing, or aggressive helper extraction into external libraries. We mitigate
   this threat by enforcing canonical formatters (`hale fmt`, `rustfmt`,
   `gofmt`), conditioning Eq. (8) on identical external black-box and kernel
   gates (`Gate 1`–`Gate 3`), accounting explicitly for $S_{\text{toolchain}}$
   and third-party dependencies, and pairing static description counts with
   dynamic brownfield fan-out $A_{\text{artifacts}}(e)$ and end-to-end agent
   wall time and token expenditure.
2. **Pre-training distribution asymmetry (bias against Hale).** Contemporary
   open-weight and frontier models train on billions of tokens of Rust, Go,
   `OpenAPI`, `.proto`, and standard library idioms, while seeing virtually zero
   Hale in pre-training—requiring Hale runs to supply language semantics
   in-context via `Handbook` and `Toolchain::doc`. As §5.2 demonstrated, missing
   a single in-context recipe (`v2.2` vs. `v3.0`) can trigger a `40m` reasoning
   stall on unfamiliar `@sealed` taint rules. Crucially, in §6 (`Cell 4` vs.
   `Cell 3` and `Cell 1` vs. `Cell 3`), this pre-training asymmetry favors the
   Rust/Go baseline, making any speed or token advantage observed in Hale a
   conservative lower bound on structural representation efficiency.
3. **Trusted-computing-base asymmetry in formal verification.** Hale's `0`
   author-written proof-script lines certify theorems over `ApplicationModel`
   (replayed through `leanchecker` and `lean4lean`) plus instruction-semantics
   binary validation on supported compiled routines (`wasm-runtime-keys.hl` on
   Wasm32; `session.hl` and `ordinary.hl` across ELF, Mach-O, and Wasm32), while
   leaving front-end `.hl` $\to$ `ApplicationModel` extraction in the TCB,
   `whole_program = false`, and native `@form(set)` binary decoding open
   [@rook2026stability, §4.4]. Comparing $L_{\text{proof}}$ against systems like
   CompCert or `Rattle` without noting that those systems verify whole-backend
   machine lowering would overstate Hale's backend assurance; Gate 3 in §6
   explicitly matches scope to program-model architectural, taint, boundedness,
   and topology theorems.
4. **Domain concentration prior to `hale-eval` execution.** While our proof-compression
   audit (§4) spans `169` `.hl` fixtures across `14` domains—including
   expression compilers, DEFLATE/`zlib` codecs, orthographic ray tracing,
   quantized neural pipelines, finite-index math, and keyed session retries—our
   full-stack service and brownfield evolution traces (§3, §5) currently focus
   on a single `16,658`-LOC distributed storage system (`depot`), and `Cell 3` /
   `Cell 4` of §6 remain pre-registered rather than executed.

### 7.3 Conclusion

The dominant tax in modern software construction—for human engineers and
bounded-context coding agents alike—is no longer writing individual functions,
but maintaining agreement across half a dozen unlinked representations of the
same system. Syntactic brevity cannot remove that tax; **semantic compression**
removes it by stating domain logic, single-owner state lifecycles, wire
exposures, architectural isolation laws, and correctness properties once in a
canonical `ApplicationModel` and deriving binaries, synchronized schemas, and
kernel-checked Lean 4 certificates mechanically.

In capacity-allocation terms, collapsing $k$ unlinked artifacts into one
E-closed locus prevents $1/k$ working-context fragmentation ($m_{\max}$), while
driving author-written shadow specifications and tactic scripts to **`0` LOC**
collapses formalization setup cost $\iota$ below the lifetime break-even
threshold $N^* = \iota / (c - \sigma)$ for everyday systems code. Empirically,
that architecture scales across `depot`'s `16,658` `.hl` LOC with zero duplicate
schema or proof files, discharges `169` `.hl` verification fixtures in
`hale 0.57.0` (`e6fb7c945`) emitting `1,000+`-line dual-kernel-checked Lean 4
derivations from `0` tactic lines, cuts `p90` agent reasoning tokens by `82%`
when paired with verified canonical summaries, and allows a `35B` open-weight
model on a single local desktop node to ship a verified three-stage distributed
storage slice in `42m 41s`. Executing the pre-registered `hale-eval` 4-cell,
3-gate protocol (§6) will subject cross-language compression ratios to direct
falsification under matched external oracles.

---

## References

::: {#refs}
:::
