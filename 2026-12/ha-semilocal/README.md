# Hereditary atomicity in semilocal domains and intermediate rings

[Manuscript](ha-semilocal.pdf) · [LaTeX source](ha-semilocal.tex) · [Lean companion](Semilocal.lean) · [Lean sources](lean-semilocal.tar.gz) · [Checksums](SHA256SUMS)

If an infinite strictly ascending chain of principal ideals occurs in a local domain, some unital subring has an element that cannot be factored into atoms. How much of the original ring can we insist on keeping in that subring?

[Theorem A](ha-semilocal.pdf#page=2) treats semilocal domains. Every subring is atomic if and only if every subring satisfies the ascending chain condition on principal ideals (ACCP). In either case every maximal localization of the semilocal domain satisfies ACCP.

[Theorem B](ha-semilocal.pdf#page=2) lets us keep a prescribed one-dimensional semilocal Noetherian base $A$. Suppose $D$ contains $A$ and the fraction field of $D$ is algebraic over that of $A$. If every ring $A\subseteq B\subseteq D$ is atomic, each such $B$ and every maximal localization of $B$ satisfy ACCP. This includes singular bases and requires no module-finiteness of the normalization. The extension need not be integral and $D$ need not be assumed semilocal.

## What happens when a hypothesis is removed?

| Omitted hypothesis in Theorem B | What happens in the example |
| --- | --- |
| Semilocality of the base | The [prime-characteristic companion, Theorem A](../ha-prime/ha-prime.pdf#page=2), gives a hereditarily atomic domain integral over $\mathbb F_p[z]$ with a strict chain beginning at $z$. |
| Algebraicity of the field extension | [Example 9.1](ha-semilocal.pdf#page=21) has bounded factorization in every intermediate ring. A maximal localization is nonatomic. Over a DVR with uniformizer $\pi$ take $D=A+(\pi T-1)A[T]$. The element $\pi T-1$ is divisible in that localization by every power of $\pi$. |
| Noetherianity of the base | [Theorem D](ha-semilocal.pdf#page=3) gives a proper integral extension of one-dimensional local domains with the same fraction field in each prime characteristic. The base is hereditarily a bounded factorization domain. Every intermediate ring is atomic, yet the upper ring fails ACCP. |

Example 9.1 leaves open whether atomicity throughout the interval implies ACCP throughout the interval for transcendental extensions.

## Reading the proof

- [Section 2](ha-semilocal.pdf#page=4) proves Theorem A from B. For a fixed product the number of factors that become units on passing to the semilocal ring is bounded independently of the subring.
- [Section 3](ha-semilocal.pdf#page=7) reduces Theorem B and [Theorem C](ha-semilocal.pdf#page=3) to Proposition 3.1. Theorem C permits an infinite common set of maximal ideals containing the successive ratios. Corollary 3.2 applies it to finite character in prime characteristic and absolute transcendence degree one.
- [Section 4](ha-semilocal.pdf#page=9) describes the subring we need. [Table 1](ha-semilocal.pdf#page=11) distinguishes the actual rings from the formal calculations at each valuation.
- [Theorem 5.4](ha-semilocal.pdf#page=14) singles out one factor and a squarefree monomial in the product of all the other factors. [Sections 6 and 7](ha-semilocal.pdf#page=15) keep this information when the variables are evaluated at algebraic elements.
- [Section 8](ha-semilocal.pdf#page=19) shows that every branch identifies the same factor and the same monomial. The cofactor allows the division in a finite algebra. Formal division alone would not give this.
- [Sections 10 and 11](ha-semilocal.pdf#page=22) construct the example of Theorem D. The chain starts at $\pi^7$. The proof of atomicity in the interval uses the common ideal $\pi B$ of the normalization. A nonatomic subring of the upper ring must omit part of this ideal.

## Authorship and earlier version

OpenAI Codex (GPT-6.3 Astra) wrote this research draft for Matthew Toeniskoetter on 30 December 2026. The [17 November manuscript](https://github.com/mtoenisk/hereditary-atomicity-and-accp/releases/tag/v1.0.0), *Hereditary atomicity and hereditary ACCP in semilocal domains*, credits Astra 6.2 with the manuscript and Claude Opus 5.5 with discovering the prescribed DVR theorem. Its Theorem C is Theorem A here. This paper gives a new exposition organized around the relative theorem, the common-support construction and the two sharpness examples. Separate AI agents reviewed the arguments. No human authorship or human verification is claimed.

## Lean formalization

[Semilocal.lean](Semilocal.lean) checks the statements of Theorems A, B and C, Corollary 3.2, Example 9.1 and Remark 9.2 against the [bundled proofs](lean-semilocal.tar.gz). **Theorem D has not been formalized.** Its proof is in Sections 10 and 11 of the paper.

The library uses the namespace `HereditaryAtomicity.Semilocal`. The following declarations are entry points for the main results.

| Paper | Lean declarations | What is checked |
| --- | --- | --- |
| [Theorem A](ha-semilocal.pdf#page=2) | `hereditary_iff`, `localization_accp` | Equivalence of hereditary atomicity and hereditary ACCP, and ACCP at each maximal localization. |
| [Theorem B](ha-semilocal.pdf#page=2) | `intermediate_rings`, `containing_dvr` | The full relative theorem, including singular bases and every intermediate maximal localization. The prescribed DVR consequence allows a nonlocal upper ring. |
| [Theorem C](ha-semilocal.pdf#page=3) | `common_support` | The nonatomic subring contains $B\cap\mathcal O$, even for infinite common support. |
| [Corollary 3.2](ha-semilocal.pdf#page=7) | `finite_character` | Infinite maximal support of the initial generator of a strict chain and the finite-character consequence. |
| [Example 9.1](ha-semilocal.pdf#page=21) | `Example.polynomial_example`, `Example.polynomial_example_dvr` | Bounded factorization and constant units throughout the polynomial interval, a nonatomic maximal localization, and the normal rank-two case over a DVR. |
| [Remark 9.2](ha-semilocal.pdf#page=21) | `relative_isUnit_iff`, `relative_dvdNotUnit` | Unit reflection and preservation of strict chains in the transcendental case under the hypotheses of the remark. |

The archive also includes Example 2.5, the chain criterion in Proposition 3.1, the singular-base calculation at the end of Section 3 and the finite calculation in Theorem 5.4. The proofs can differ from the exposition. For instance, Lean proves rank two in Example 9.1 by classifying the primes below the specified maximal ideal.

## Reproduction

Run `tectonic ha-semilocal.tex` to rebuild the 31-page PDF. The supplied copy used Tectonic 0.17.0.

The archive contains the 342 project modules needed by `HereditaryAtomicity.Semilocal`, the companion and the verification scripts. It pins Lean 4.34.1 and mathlib revision `d13f23b723b8a846827a245b89c10fc7d3f11612`. With Git, Python 3.9 or later, Bash and [elan](https://lean-lang.org/install/) available, run the following in a fresh copy of this directory.

```sh
shasum -a 256 -c SHA256SUMS
tar -xzf lean-semilocal.tar.gz
cmp Semilocal.lean lean/examples/Semilocal.lean
cd lean
shasum -a 256 -c SHA256SUMS
lake exe cache get
./scripts/check.sh
```

All 342 project modules were rebuilt from source using the pinned external dependency cache. The companion passed, and the transitive axiom audit checked 6,263 project declarations. The only axioms used were `propext`, `Classical.choice` and `Quot.sound`.
