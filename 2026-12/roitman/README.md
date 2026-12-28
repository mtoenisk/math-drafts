# Counterexamples to two conjectures of Roitman on polynomial factorization

[Manuscript](roitman.pdf) · [LaTeX](roitman.tex) · [Lean sources](lean-roitman.tar.gz) · [Worked examples](RoitmanExamples.lean) · [Checksums](SHA256SUMS)

For every prime characteristic and in characteristic zero, one countable local domain $D$ answers both conjectures on page 189 of [Moshe Roitman, *Polynomial extensions of atomic domains*](https://doi.org/10.1016/0022-4049(93)90122-A). The ring $D[X]$ is atomic, yet $D[X,Y]$ contains a height-one prime without atoms. Three coefficients of a linear form in that prime generate an ideal $I$ such that every polynomial in $D[X]$ of content $I$ is a product of two polynomials of positive degree.

**Discovery and authorship.** OpenAI Codex found the counterexamples on 11 December 2026 during Matthew Toeniskoetter’s investigation of polynomial atomicity. The bounded factorization example came first, followed by the valuation construction and the normal example. The original Lean proofs of both refutations on a single domain and of the normal counterexample to Conjecture I were completed and checked on 11 December. OpenAI Codex (GPT-6.3 Astra) wrote this research draft on 28 December 2026. Separate AI agents reviewed the mathematical arguments. No human authorship or human verification is claimed.

## Reading guide

- [Theorems 1.1 and 1.2, pp. 2–3](roitman.pdf#page=2) distinguish the two local examples. The first has algebraically closed fraction field. The second is integrally closed.
- [Theorem 3.1 and Example 3.2, pp. 5–6](roitman.pdf#page=5) give the shortest counterexample to the content conjecture and an exact formula for the number of forced positive-degree factors.
- [The construction with several valuations, pp. 7–11](roitman.pdf#page=7) shows how to factor a quadratic in one variable and prevent an atomic factorization of a linear form with the very same coefficients in two variables. The table on [p. 9](roitman.pdf#page=9) illustrates the construction.
- [Sections 5 and 6, pp. 11–17](roitman.pdf#page=11) control the divisors introduced by a completed extension with $UV=b$ and use the resulting criterion to build the normal example.
- [Section 7, pp. 17–18](roitman.pdf#page=17) answers [Gonzalez, Gotti and Panpaliya, Question 4.2](https://arxiv.org/pdf/2501.04990#page=12) and explains why multiplying a polynomial by an atomic product can succeed when raising it to a power fails.

## Guide from Lean to the manuscript

The first proof in [RoitmanExamples.lean](RoitmanExamples.lean) extracts both negative answers from one domain in a prescribed characteristic. In the archive the same file is under `lean/examples/`. The notation `Polynomial (Polynomial D)` represents the bivariate ring. The content ideal is `f.contentIdeal`, while a positive-degree factor has positive `natDegree`.

The paths below are relative to `lean/Roitman/` after extraction. Start with `Main.lean` for the first construction and `Normal/Main.lean` for the second.

| Lean declaration or module | Manuscript result |
| --- | --- |
| `Roitman.roitman_full` in `Main.lean` and `Roitman.Conclusion` in `Conclusion.lean` | [Theorem 1.1](roitman.pdf#page=2). The characteristic, ring, fraction field, triple, scalar and prime obstruction belong to the same example. |
| `Linear.lean` · `stronglyAtomic_of_polynomial` and `not_atomic_bivariate_of_no_mcd` | [Lemma 2.1](roitman.pdf#page=3). Atomicity gives an MCD for every pair, while a triple without an MCD obstructs a linear form. |
| `Content.lean` · `scalar_quotient_content` and the field `Conclusion.scalar_quotient` | [Corollary 2.3](roitman.pdf#page=4) on the first example. The least attainable maximal splitting length is two for every integral scalar quotient. Taking the scalar to be one gives the direct answer to Conjecture II. |
| `Construction.lean` · `build_tower` and `Realization.lean` · `Complete.realize` | [Section 4](roitman.pdf#page=7). The formal version schedules extensions inside one ambient field. The paper builds a chain of countable fields. |
| `Prime.lean` · `linePrime_obstruction` and `Conclusion.obstruction` | [Proposition 4.4](roitman.pdf#page=10) and [Corollary 7.1](roitman.pdf#page=17). The contracted prime has height one and its specified member divides no atomic product. |
| `Conclusion.not_fg`, `pair_witness`, `trace_le` and `no_witness` | [Remark 4.5](roitman.pdf#page=11) and the first example in [Proposition 7.2](roitman.pdf#page=17). The triple has no finite witness. |
| `Normal/Node.lean`, `Normal/NodeNormal.lean` and `Normal/Block.lean` | [Section 5](roitman.pdf#page=11) and [Lemma 6.3](roitman.pdf#page=15). The formal lifting argument uses Weierstrass preparation. The paper gives successive corrections with degree bounds. |
| `Normal/Solve.lean`, `Normal/UnionAtomic.lean` and `Normal/UnionTriple.lean` | [Section 6](roitman.pdf#page=13). A polynomial request and a common-divisor request have different successor steps. Their conclusions persist in the union. |
| `Roitman.Normal.roitman_counterexample` in `Normal/Main.lean` | [Theorem 1.2](roitman.pdf#page=3) through the normal local counterexample, atomicity in one variable, the pair and triple assertions and failure of atomicity in two variables. |

**Scope.** Section 3, including the bounded factorization formula and the valuation criterion, is proved in the manuscript. The normal Lean statement does not assert the failure of atomicity for every positive power of the linear form, noncoherence, the two-generator witness bound or almost atomicity in all polynomial extensions. Those are further conclusions of the paper. The stronger atom-free prime assertion in Lean concerns the first example.

## Reproducing the files

Compile the 19-page paper with `tectonic roitman.tex`. The supplied PDF was built with Tectonic 0.17.0.

The archive contains the complete project sources needed by both constructions, a Lake manifest, toolchain pin, checks and examples. No sibling checkout is needed. Start in a clean copy of this folder with [elan](https://lean-lang.org/install/), Git, Bash and Python 3.9 or later.

```sh
shasum -a 256 -c SHA256SUMS
tar -xzf lean-roitman.tar.gz
cd lean
shasum -a 256 -c SHA256SUMS
python3 scripts/check_imports.py
export LEAN_NUM_THREADS=3
lake exe cache get
bash scripts/check.sh
```

**Verification on 28 December 2026.** The standalone package built from a clean project build directory with Lean 4.34.1 and cached external dependencies at the nine pinned revisions. All 224 library modules were covered. The successor tests, worked examples and expanded theorem statements passed. The transitive axiom audit covered 2,968 project and client declarations. The only axioms reported for the three exported theorems were `propext`, `Classical.choice` and `Quot.sound`. The archive includes the checks under `lean/checks/` and the source and dependency notes in `lean/THIRD_PARTY.md`.
