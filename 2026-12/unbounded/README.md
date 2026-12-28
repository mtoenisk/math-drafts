# Completely unbounded almost Dedekind domains and divisorial ideals

[Manuscript](unbounded.pdf) · [LaTeX](unbounded.tex) · [Checksums](SHA256SUMS)

In the domain $D$ constructed here, the only divisors of $2$ are $1,-1,2,-2$. For every positive integer $n$, some maximal ideal $M$ satisfies $2D_M=(MD_M)^n$.

[Theorem 1.1](unbounded.pdf#page=2) answers the two questions [Hasenauer asked after Theorem 3.15](https://doi.org/10.1216/JCA-2016-8-1-61). There is a completely unbounded almost Dedekind domain, and it can be atomic. The example lies between $\mathbb Z[t]$ and $\mathbb Q[t]$. Every nonzero nonunit has unbounded normalized orders at the maximal ideals. Every nonzero element has finitely many actual divisors, so every unital subring is a finite factorization domain.

[Theorem 1.2](unbounded.pdf#page=2) characterizes boundedness for **all almost Dedekind domains**. The group of divisorial fractional ideals is free abelian exactly when each nonzero element has bounded orders. The bound can depend on the element. [Spirito, Corollary 4.11(a)](https://link.springer.com/article/10.1007/s40879-026-00903-7) gives the implication from boundedness to freeness.

[Theorem 1.3](unbounded.pdf#page=3) calculates the class groups of the example. The principal fractional ideals split off the divisorial ideal group. The Picard group is free of countably infinite rank. The divisorial class group is nonfree, although every countable subgroup is free. It contains no nonzero divisible subgroup, yet its quotient by the Picard group has a rational vector space of dimension $2^{\aleph_0}$ as a direct summand.

## Discovery and authorship

OpenAI Codex obtained the construction on 22 November 2026 and the freeness criterion and general quotient results on 23 November 2026 during Matthew Toeniskoetter’s investigation of hereditary atomicity. The splitting and calculation of the class groups of this example were obtained on 28 December 2026. On that date OpenAI Codex (GPT-6.3 Astra) wrote this research draft. Separate AI agents reviewed the mathematical arguments. No human authorship or human verification is claimed.

## Reading guide

- [Section 2](unbounded.pdf#page=3) constructs the evaluation sets over each prime. Lemma 2.2 clears negative valuations one level at a time and leads to the description of all maximal localizations.
- [Section 3](unbounded.pdf#page=5) proves complete unboundedness and finite factorization. [Example 3.4](unbounded.pdf#page=6) separates the ring from the integer-valued polynomials in both directions.
- [Section 4](unbounded.pdf#page=6) embeds groups of integer sequences in the divisorial ideal group. Factorial weights give the obstruction to freeness.
- [Section 5](unbounded.pdf#page=8) treats the quotients by invertible and principal ideals. Corollary 5.3 detects boundedness from the abstract divisorial class group for countable rings.
- [Section 6](unbounded.pdf#page=9) uses three local orders at a time to recover polynomial exponents. The resulting retraction onto the principal ideals explains why the bounded exponent hypothesis in the last part of Corollary 5.3 matters.

## Building the manuscript

Run `tectonic unbounded.tex` to compile the single-file manuscript. The 12-page PDF was built with Tectonic 0.17.0.
