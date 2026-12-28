# Hereditary atomicity without ACCP in every prime characteristic

[Manuscript](ha-prime.pdf) · [LaTeX](ha-prime.tex) · [Lean sources](lean-v1.1.0.tar.gz) · [Example using the theorems](PrimeCharacteristic.lean) · [Checksums](SHA256SUMS)

For every prime $p$ there is a one-dimensional integrally closed domain $D$ with constant field exactly $\mathbb F_p$ in which every unital subring is atomic, yet an infinite strictly ascending chain of principal ideals starts at $zD$. The domain is integral over $\mathbb F_p[z]$. This answers [Question 10.1 of *A Hereditarily Atomic Domain without ACCP*](https://arxiv.org/pdf/2611.31549#page=21) in the negative.

**Authorship.** GPT-6 Astra found an initial construction. Claude Fable 5.2 and Claude Opus 5.5 developed the construction over the prime field and wrote the earlier draft of 3 December 2026. OpenAI Codex (GPT-6.3 Astra) wrote this new exposition for Matthew Toeniskoetter, dated 28 December 2026. Separate AI agents reviewed the proofs. No human authorship or human verification is claimed. Codex implemented the Lean formalization.

## Reading guide

[Theorems A and B](ha-prime.pdf#page=2) describe the ring and the subrings that fail ACCP. The [diagram on p. 3](ha-prime.pdf#page=3) distinguishes the two kinds of extension. [Example 5.7](ha-prime.pdf#page=21) gives the first ordinary step over $\mathbb F_2$. Sections 7–9 combine the steps, identify small divisors and recover Frobenius powers from a strict chain. [Section 10](ha-prime.pdf#page=46) proves the main results and describes the residue fields along the chain.

## Guide from Lean to the paper

Start with [the worked example](PrimeCharacteristic.lean). Its theorem `fixedCurve` obtains all the principal properties from one witness. The namespace for the results below is `HereditaryAtomicity.PrimeCounterexample`. Lean uses `e 0` for $z$ and `y i` for the paper's $y_{i+1}$. Module links point to the exact revision also included in the archive.

| Lean source and declaration | Manuscript |
| --- | --- |
| [FixedCurve](https://github.com/mtoenisk/hereditary-atomicity-and-accp/blob/93c28f6c79dc87192672ca9ed2de9384aec44571/lean/HereditaryAtomicity/PrimeCounterexample/FixedCurve.lean) · `exists_fixedFieldCurve`, [FixedFieldCurve](https://github.com/mtoenisk/hereditary-atomicity-and-accp/blob/93c28f6c79dc87192672ca9ed2de9384aec44571/lean/HereditaryAtomicity/PrimeCounterexample/FixedFieldCurve.lean) · `FixedFieldCurve` | [Theorem A](ha-prime.pdf#page=2) and [Corollary D](ha-prime.pdf#page=3). The single witness carries the chain, hereditary atomicity, integrality, dimension and constant field. |
| [FixedFieldCurve](https://github.com/mtoenisk/hereditary-atomicity-and-accp/blob/93c28f6c79dc87192672ca9ed2de9384aec44571/lean/HereditaryAtomicity/PrimeCounterexample/FixedFieldCurve.lean) · `frobeniusReturn`, `subring_invariants` and `subring_pullback_homeomorphism` | [Theorem B](ha-prime.pdf#page=2) and [Theorem 9.6](ha-prime.pdf#page=46) on that witness. Every element has some Frobenius power in each subring failing ACCP. The exponent may depend on the element and subring. |
| [CurveFibreSubring](https://github.com/mtoenisk/hereditary-atomicity-and-accp/blob/93c28f6c79dc87192672ca9ed2de9384aec44571/lean/HereditaryAtomicity/PrimeCounterexample/CurveFibreSubring.lean) · `hereditarilyACCP_of_missing_powers`, [FixedCurve](https://github.com/mtoenisk/hereditary-atomicity-and-accp/blob/93c28f6c79dc87192672ca9ed2de9384aec44571/lean/HereditaryAtomicity/PrimeCounterexample/FixedCurve.lean) · `exists_fixedFieldCurve_with_subrings` | [Corollary C](ha-prime.pdf#page=3). The subring $\mathbb F_p + e_1 D$ omits every Frobenius power of $y_1$. |
| [CurveFirstStep](https://github.com/mtoenisk/hereditary-atomicity-and-accp/blob/93c28f6c79dc87192672ca9ed2de9384aec44571/lean/HereditaryAtomicity/PrimeCounterexample/CurveFirstStep.lean) · `irreducible_zero` and `irreducible_one` | [Example 5.7](ha-prime.pdf#page=21). The two explicit irreducibility calculations of degrees 50 and 53. |
| [HayesHsuTheorem](https://github.com/mtoenisk/hereditary-atomicity-and-accp/blob/93c28f6c79dc87192672ca9ed2de9384aec44571/lean/HereditaryAtomicity/PrimeCounterexample/HayesHsuTheorem.lean) · `hsuCoefficientEstimate` | [§5](ha-prime.pdf#page=17). The finite-field estimate supplying the required polynomials. |
| [FixedCurveExistence](https://github.com/mtoenisk/hereditary-atomicity-and-accp/blob/93c28f6c79dc87192672ca9ed2de9384aec44571/lean/HereditaryAtomicity/PrimeCounterexample/FixedCurveExistence.lean) · `CurveSchedule.Run.fixedFieldCurve_of_floor_run` and `exists_fixedFieldCurve_of_hsu` | [Construction 7.8](ha-prime.pdf#page=33) and [Theorem 7.10](ha-prime.pdf#page=34). The hypotheses used to assemble the fixed-field example. |

**Scope.** The paper proves Theorem B for every choice allowed by Construction 7.8. The formal existence theorem supplies a witness for each prime with the stated recovery property for all its subrings failing ACCP. This guide makes no claim that every permitted paper choice has been identified with a Lean run. The package also proves stronger properties of its witness and contains other examples, listed in the [package guide](https://github.com/mtoenisk/hereditary-atomicity-and-accp/blob/93c28f6c79dc87192672ca9ed2de9384aec44571/lean/HereditaryAtomicity/PrimeCounterexample/README.md).

## Reproduction

Run `tectonic ha-prime.tex` to compile the single-file manuscript. The supplied PDF uses Tectonic 0.17.0 and has 49 pages.

The archive contains the entire `lean/` directory from [commit 93c28f6](https://github.com/mtoenisk/hereditary-atomicity-and-accp/tree/93c28f6c79dc87192672ca9ed2de9384aec44571/lean) of *Hereditary Atomicity and ACCP*. It includes pinned dependencies, checks, examples, licenses and [notices](https://github.com/mtoenisk/hereditary-atomicity-and-accp/blob/93c28f6c79dc87192672ca9ed2de9384aec44571/lean/THIRD_PARTY.md) for the Riemann–Roch and Stepanov sources. The archive is repacked for this manuscript and has its own checksum.

Use a clean directory, Git, Bash, Python 3.9 or later and [elan](https://lean-lang.org/install/). Run the source check before the first Lake command. Lake selects Lean 4.34.1 and downloads the external dependencies.

```sh
shasum -a 256 -c SHA256SUMS
tar -xzf lean-v1.1.0.tar.gz
cd lean
python3 scripts/check_source.py .
lake exe cache get
bash scripts/check.sh
```

The [published Lean release](https://github.com/mtoenisk/hereditary-atomicity-and-accp/releases/tag/lean-v1.1.0) records a successful build and transitive axiom audit. The extracted source inventory, dependency pins, links and import coverage of all 1,979 modules were checked for this copy. The full build and axiom audit were not repeated during packaging.
