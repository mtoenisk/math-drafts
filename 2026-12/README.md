# December 2026

[All months](../README.md)

## Synthetic arithmetic cohomology

Two companion research drafts dated 28 December 2026, prepared for Matthew Toeniskoetter and written by OpenAI Codex (GPT-6.3 Astra). Separate AI agents reviewed the proofs against the stated hypotheses.

**Lean status.** Neither draft has a Lean formalization. Both cite formal proofs of theorems used in their arguments. The Python checks below cover specific computations only.

| Paper | Manuscript | Files |
| --- | --- | --- |
| I | Recovering Galois fields from a single arithmetic cohomology length | [PDF](galois-rigidity/galois-rigidity.pdf) · [LaTeX](galois-rigidity/galois-rigidity.tex) |
| II | Regular intersections and spectral products for arithmetic seam graphs | [PDF](seam-graphs/seam-graphs.pdf) · [LaTeX](seam-graphs/seam-graphs.tex) |

Both PDFs were compiled with Tectonic 0.17.0.

### I. Recovering Galois fields from a single arithmetic cohomology length

Fix a finite group with its multiplication table and ordered irreducible characters. For totally imaginary Galois extensions of the rationals with these data, a single strictly positive seam can be chosen before the field or its height bound is known. One approximate normalized degree-one length then determines a defining polynomial, the marking up to class-preserving automorphisms and all labeled Artin Euler factors.

**Theorem 3.1** gives linear precision. For a length at most $H$, one reading with $O_G(1+H)$ bits of absolute accuracy suffices. Proposition 3.5 shows that linear growth is necessary for any fixed seam admitting recovery throughout the imaginary quadratic family. The result assumes access to a certified reading and places no bound on the running time of the search.

Read §§1–3 for the main construction. Section 6.5 works out the recovery of $\mathbb{Q}(\sqrt{-2})$ from a numerical interval. Theorem 7.1 gives a separate Gaussian construction with $O_G((1+H)^5)$ bits of absolute accuracy.

### II. Regular intersections and spectral products for arithmetic seam graphs

**Theorem 4.6** characterizes regularity of an assignment of cuts under a faithful length hypothesis. It tests for closing cycles and simultaneous local contacts of two chords on one labeled tree. The complete bipartite product in **Theorem 5.3** gives a second way to study the arithmetic information carried by graph cohomology.

Section 5 compares the product with exterior powers. For effective uncolored profiles with $h_1=1$, the higher lengths are generically algebraically independent on any compact interval of positive length. When supports may grow, the paper gives sharp bounds on higher lengths with the first two lengths held fixed.

### How the papers fit together

The main result of Paper I uses the two-axis comparison. Its later reconstruction from measurements in several arities uses the product proved in Paper II. Paper II can be read independently and cites Paper I as an application.

### Analytic results and synthetic inputs

Paper I applies the extended Riemann hypothesis for Dedekind zeta functions to every candidate compositum. The two Lean proofs cover all number fields.

- [Alpöge, Anonymous and Claude, Project 14](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/d4095ece07abc1a29b3b774a14932f72dc158b13/projects/14-l-function-zeros/src/Statements/ExtendedRiemannHypothesisProvedB.lean) also supplies a [separate proof of Artin holomorphy](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/d4095ece07abc1a29b3b774a14932f72dc158b13/projects/14-l-function-zeros/src/Statements/ArtinHolomorphyProved.lean). [Verification records](https://math.mit.edu/~drew/alpoge-anon-claude/projects/14-l-function-zeros/index.html)
- [OpenAI, family 384, Lean proof](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean) accompanies [The extended Riemann hypothesis for Dedekind zeta functions](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf). [Verification records](https://math.mit.edu/~drew/erh/)

The drafts rely separately on the cited results of [Synthetic arithmetic cohomology I. Construction and Riemann–Roch](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/paper.pdf) and [Artin holomorphy and positive interpolation](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Artin-holomorphy-and-positive-interpolation-December-25-2026/paper.pdf). Section 2 of each paper specifies the setting. The frame, length, interpolation and tensor hypotheses are stated where used.

### Reproducing the checks

Run these commands from the `2026-12` directory with Python 3.8 or newer. Both scripts use only the standard library. Compare the printed lines with the corresponding expected output linked below.

```sh
python3 galois-rigidity/check-quadratic.py
python3 seam-graphs/check-bipartite.py
```

- [Quadratic reconstruction](galois-rigidity/check-quadratic.py) checks the rational enclosures and the unique discriminant in Paper I, §6.5, given the analytic error bound proved there. [Expected output](galois-rigidity/quadratic-output.txt)
- [Bipartite product](seam-graphs/check-bipartite.py) compares cycle-cover enumeration and elementary symmetric functions for six sample spectra through five vertices per part. [Expected output](seam-graphs/bipartite-output.txt)
