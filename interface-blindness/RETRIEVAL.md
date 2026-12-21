# RETRIEVAL — what was read for this draft (v0.2.1, 2026-11-06)

Grades: FULL = full text read (PDF extracted); ABSTRACT = the abstract itself
read; SUMMARY = a search engine's summary of the abstract read, cited by name
and for one-line content only; FLAG = not retrieved, cited by name for a
standard result, never for a quoted statement or theorem number. "For this
draft" includes the originating program's session of the same week.

| key | grade | statement used |
|---|---|---|
| equitzcover1991 | FULL (Stanford ISL PDF, text extracted) | abstract verbatim (§5); Theorem 2 as paraphrased (chain X → X̂₂ → X̂₁, D₁ ≥ D₂); §IV counterexample: alphabet {1,2,3}, p_X = ((1−p)/2, p, (1−p)/2), d = |x − x̂|, p < 3 − 2√2 in the sketched instance, "X̂₂ has only two states"; their Theorem 3 for the class; §V.B finite alphabet with Hamming distortion refinable; chain-rule eqs. (23)–(29); Yamamoto cited as their ref. [12] |
| rimoldi1994 | SUMMARY (EPFL Infoscience record 96048; DOI 10.1109/18.272493; fetches of Infoscience, IEEE Xplore and Semantic Scholar all failed or rate-limited on 2026-11-06; retrieval owed) | characterizes achievable rate pairs; multi-stage citation |
| yamamoto1981 | FLAG (IEEE Xplore and Semantic Scholar fetches failed 2026-11-06; retrieval owed) | cascade source coding, named only |
| alemi2018 | ABSTRACT | "derive variational lower and upper bounds on the mutual information … and use these bounds to derive a rate-distortion curve" — cited for the RD reading of the VAE only |
| higgins2017 | FLAG | the β-weighted objective, named only |
| chen2026 | FULL (195 pp., text extracted in the originating session) | §2.4, §3.2 ELBO forms; the trigger |
| xu2020 | ABSTRACT | predictive V-information under a predictive family V; "in violation of the data processing inequality" |
| voitatitov2020 | FULL (PDF extracted) | online (prequential) code, eq. (4); timesteps 0.1–100 % of the dataset |
| alonyahav2021 | ABSTRACT | "exponentially growing information" compressed "into fixed-size vectors" |
| topping2022 | ABSTRACT | "negatively curved edges are responsible for the over-squashing issue" |
| thorupzwick2001 | SUMMARY | stretch 3 with Õ(n^{1/2})-bit tables |
| kleinrockkamoun1977 | SUMMARY | hierarchical clustering to reduce table length against path length |
| coverthomas2006 | FLAG | data-processing inequality; convexity and time-sharing for R(D); reverse water-filling in the standard form R_k = ½ log(σ_k²/λ)⁺; theorem numbers omitted |
| shannon1959 | FLAG | definition of R(D), named only |
| rook2026framework, rook2026convergence | FULL (this repository) | eq. (1); "a calibration, not a derivation"; the four-model probe |
| rook2026ahgr | FULL (originating program, unpublished) | I1–I3 verbatim; Cor. 3.4 verbatim; §5.1 hypotheses (exposed interface, E-closure); §5.4 "unwinding of definitions" and the substrate-facing falsifier; the model's exogenous streams "independent across loci" and finite type alphabet |
| rook2026acframework | FULL (originating program) | the cross-depth decomposition and its "depth-perspective residual" |
| rook2026triangulation | FULL (originating program) | "Same author, same generator ⇒ fit is EXPECTED and carries ZERO evidential weight" |
| rook2026rungladder | FULL (originating program; quarantined N = 1) | the "measurement programme on B, c, σ, φ" sentence, verbatim |

Theorem 1's record: question, classes and protocol pre-registered 2026-11-03 in
the originating program; derivation written after the lock, math-reviewed,
classified blind twice (the second a confirmation read on the corrected
derivation); class SHAPE / core-exact. The Gaussian numbers are from its
committed `check.py` with n = 1.
