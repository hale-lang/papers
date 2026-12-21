# prime-torus

*The Prime Torus Cannot See the Critical Line: arithmetic blindness
and marked-boundary leakage for the Riemann zeta function* — draft
v0.3, August 2026. **Not yet submitted anywhere; treat as a working
draft. This paper makes no claim of progress on the Riemann
Hypothesis; its results are blindness (no-go) statements, an exact
leakage ledger, and an assembled architecture, with everything
classical cited as such.**

Headline results:

- **Theorem 1 (free-field criticality).** The Möbius lift of the free
  multiplicative structure of the integers to the infinite prime
  torus lies in H² exactly for σ > 1/2, with energy ζ(2σ)/ζ(4σ) —
  the critical exponent is present, unconditionally, before any zero
  of ζ is mentioned.
- **Theorem 2 (prime-torus blindness).** Unimodular completely
  multiplicative twists are unitary coordinate rotations, so every
  unmarked Haar statistic is twist-invariant — while Helson zeta
  functions realize essentially arbitrary zeros and poles in
  21/40 < Re s < 1 unconditionally (Seip; Bochkov–Romanov). No
  argument consuming only unmarked prime-torus geometry can decide a
  critical-line statement.
- **Theorem 3 (marked-boundary equivalence).** RH ⟺ convergence of
  the height-cut, phase-aligned readings Σ_{n≤x} μ(n)n^{−σ} for every
  σ > 1/2 (the criterion is Littlewood 1912; the decomposition — free
  field, then Archimedean height cutoff, then aligned phase — is the
  paper's restriction-theorem framing). Companion structural point:
  the prime-box and height-cutoff truncations of the same field
  separate in the strip; the analytic continuation lives in their
  difference.
- **Proposition 4 (boundary redistribution; the window tower).** The
  finite Möbius inverse defect 1 − ζV_{N,w} has an exact leakage
  ledger: hard windows push the defect past the boundary; the linear
  taper (Bettin–Conrey–Farmer's window) converts it to −Λ(m)/log N;
  the quadratic taper's channel is Selberg's Λ₂ — the taper degree
  walks the generalized von Mangoldt tower, with the first explicit
  two-prime convolution channel (Λ⋆Λ) appearing at degree two: a
  contact point with sieve parity phenomena, not a barrier statement.
- **Theorem 5 (finite-spectrum indeterminacy of the FE channel —
  CLASS-RELATIVE).** The uncompleted Riemann FE multiplier (exactly
  ζ's gamma ratio), the trivial-zero divisor, order/type, and the
  two-term Riemann–von Mangoldt asymptotic with its remainder class
  provably contain both RH-true and RH-false spectra: witnesses via
  Nakamura's functions (QJM 2023) times an explicit FE-symmetric
  quartic with a planted off-line quartet, plus a distributional
  realization in Burnol's property-S class. Critical-line placement
  is not determined on this class by that data; any UNIFORM argument
  factoring only through it must fail. SCOPE RIDER: not a ζ-fiber
  theorem — the witnesses share the data with each other, not with ζ
  (pole, linear counting coefficient, Dirichlet structure all
  differ); a proof of RH remains free to consume ζ's specific
  analytic data. Layered-marking reading via Hamburger: the
  Dirichlet-frequency expansion is already rigidifying; the Euler
  product is a further, stronger marking. (Ancestors, cited and
  distinguished: Pólya 1927; Potter–Titchmarsh 1935;
  Davenport–Heilbronn 1936; Kaczorowski–Kulas 2007.)

- **Theorem 6 (located boundary of the short-interval channel; new
  in v0.3).** The Matomäki–Radziwiłł short-interval variance bound
  (complex form: MRT Thm A.1, arXiv version) is a functional of the
  pretentious-distance datum alone, uniformly over all 1-bounded
  multiplicative functions — the channel's output factors through
  the pretentious projection (one twist frequency + one distance),
  and the class contains Bochkov–Romanov Helson twists with
  essentially arbitrary strip zeros: blind to strip placement. Yet
  the mean-value channel provably sees the edge σ = 1 (Halász;
  Granville–Soundararajan; Aymone with the F(1) = 0 hypothesis). The
  channel's seeing-boundary is LOCATED — includes the edge, excludes
  the line — with the crossing at the almost-all → all-intervals
  upgrade where phase/additive-energy data (Guth–Maynard) enters.
  Finite shadow certified: the MR adversarial rigging realized
  exactly (window [226, 236), ten private primes, a manufactured
  sign-change desert). Caveats built in: one-sided bound; per-
  function twist; degeneracy asserted for matched-distance families.

## Contents

- `paper.md`, `references.bib`, `build.sh` — the paper (pandoc →
  paper.pdf, gitignored).
- `code/` — the exact certificate suite (Python 3, sympy; no floating
  point in any proof-critical channel):
  - `prime_cascade.py` — the signed Möbius cascade: closed form,
    Mertens resolved front, reciprocal-Euler-product transform, the
    energy threshold, the failed-contraction witness, the Helson
    rotation identity (exact), the Boolean-cube Mertens form.
  - `inverse_defect.py` — Proposition 4's ledger, certified
    division-free in the free ℤ-module over {log p} and its Sym²
    (including Selberg's identity itself).
  - `fe_indeterminacy.py` — Theorem 5's computational ingredients:
    the Euler-operator multiplier lemma (both Mellin conventions),
    the Fourier locality identity, the planting quartic, the
    composition.
  - `dh_pencil.py` — the historical panel: the Davenport–Heilbronn
    family in exact ℚ(ζ₂₀) arithmetic; ξ certified as the
    self-duality tuning (= half-argument of the root number).
  - `interval_rigging.py` — Theorem 6's finite shadow: the
    Matomäki–Radziwiłł adversarial rigging as an exact witness.
  - `marked_lab.py` — the structure-search lab (EXPLORATORY: exact
    channels asserted; float channels loudly flagged).
  - `verify_all.py` — the suite runner with per-result grading
    (PROVED-BY-CODE / PROVED-IN-TEXT / CITED / EXPLORATORY).

## Status and honesty notes

Consistency pass, December 2026 (still v0.3; no theorem changed): the
"new here" and classical-ingredients lists were brought in line with
the v0.2 correction (two-prime convolution channel at degree two;
conditional BCF optimality) and extended with Theorem 6's
contributions; `marked_lab.py` [X4] now computes the twisted field's
own reading Σμ(n)²/n (it had summed λ(n)/n, the Helson zeta's
reading); `nakamura2025` is cited; Bochkov–Romanov is updated to its
journal publication; stale docstrings and one printed constant were
corrected. Suite: 6/6.

Draft v0.3 — Theorem 6 added (the located-boundary panel), completing
the triptych: torus channel blind (Thm 2), FE channel blind
class-relatively (Thm 5), short-interval channel blind with a located
seeing-boundary at the edge (Thm 6). The minimal-seeing-channel
question is now bracketed from both sides in Directions. All Theorem-6
inputs are cited (refereed or arXiv-with-correction-note); ours are
the factorization observation, the located framing, and the witness
pairing.

Prior status (v0.2) — first referee pass applied: Theorem 5 rewritten
class-relative with the scope rider (v0.1 overclaimed the ζ-fiber and
"all orders"; correction note kept in the paper); Proposition 4's
parity phrasing softened to the two-prime-convolution contact point;
the BCF window described as conditionally optimal with its reference
completed (Proc. Steklov 280 suppl. 2, 2013, S30–S36); the planted
quartet's positive-ordinate count corrected to two; Theorem 2
qualified "where defined" with the Andersson 2024 preprint noted
(Bochkov–Romanov load-bearing); Hamburger stated with full hypotheses
and the two marking layers separated; the Davenport–Heilbronn
corner/ray sentence softened. CI: the prime-torus verify workflow is
GREEN on GitHub Actions.

Prior status (v0.1): The two-sided no-go (Theorems 2 and 5) is stated with an
explicit invitation to correction; the nearest published results are
itemized in the paper's literature section (Kaczorowski–Kulas is the
closest theorem-shaped predecessor; Pólya 1927 the ancestor; the
all-orders counting-law agreement of Theorem 5's witness pair is the
discriminator no published pair reaches). Bib entries marked "TO BE
VERIFIED" await a factuality pass before circulation. Two residual
caveats are recorded in the paper: the Lax–Phillips appendix is cited
via the authors' 1980 survey (book page not independently read), and
Route B's extension of the counting theorem to Burnol's extended
class is an explicitly unpaid obligation (Route A carries the main
theorem). A companion paper in this collection, *The Tangent Space
Cannot See the Discriminant*, develops the same blindness-and-coupling
architecture at a Hodge-theoretic substrate.
