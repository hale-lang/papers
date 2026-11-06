# RETRIEVAL — what was read for this draft (2026-11-06)

Rule: a source is cited for a *statement* only if the row says FULL or
ABSTRACT and the statement used is recorded here. FLAG = cited by name for a
standard result without the text having been retrieved for this draft.

| key | status | statement used |
|---|---|---|
| equitzcover1991 | FULL (Stanford ISL PDF, text extracted) | abstract quoted verbatim in §5; Theorem 2 (Markovian characterization): achievable iff ∃ p(x̂₁,x̂₂|x) with I(X;X̂ᵢ) = R(Dᵢ) and p(x̂₁,x̂₂|x) = p(x̂₂|x)p(x̂₁|x̂₂), i.e. X → X̂₂ → X̂₁; §IV counterexample: alphabet {1,2,3}, p_X = ((1−p)/2, p, (1−p)/2), d = |x − x̂|, p < 3 − 2√2; "X̂₂ has only two states, thus preventing p(x|x̂₂) from having the degrees of freedom necessary" |
| rimoldi1994 | ABSTRACT (search summary; EPFL Infoscience record 96048; DOI 10.1109/18.272493) | characterizes the achievable rate pairs; interprets the Equitz–Cover Markov condition as characterizing the cases where the rate–distortion pair is achievable |
| alemi2018 | ABSTRACT | "derive variational lower and upper bounds on the mutual information between the input and the latent variable, and use these bounds to derive a rate-distortion curve" |
| chen2026 | FULL (195 pp., text extracted in the originating session) | §2.4 Jensen → ELBO; §3.2 three ELBO forms; the trigger for Theorem 1's record |
| alonyahav2021 | ABSTRACT | over-squashing: "exponentially growing information" compressed "into fixed-size vectors" |
| topping2022 | ABSTRACT | "negatively curved edges are responsible for the over-squashing issue" |
| thorupzwick2001 | ABSTRACT (search summary) | stretch 3 with Õ(n^{1/2})-bit tables; stretch 4k − 5 with Õ(n^{1/k}) |
| kleinrockkamoun1977 | ABSTRACT (search summary) | hierarchical clustering of nodes to reduce table length against path-length tradeoff |
| coverthomas2006 | FLAG | data-processing inequality; convexity and time-sharing for R(D); reverse water-filling — named, theorem numbers omitted |
| shannon1959 | FLAG | origin of rate–distortion theory |
| rook2026framework, rook2026convergence | FULL (this repository) | eq. (1); the cross-depth cost decomposition; the four-model probe |
| rook2026ahgr | FULL (originating program, unpublished) | T3 statement and "unwinding of definitions" remark; "fit is no evidence" |

Theorem 1's record: pre-registered derivation in the originating program,
locked 2026-11-03, classified blind twice (SHAPE / core-exact), math-reviewed;
the Gaussian numbers in §2 are from its committed `check.py`.
