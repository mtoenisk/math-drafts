# An atom whose square has every factorization length

[Manuscript](atom-square.pdf) · [LaTeX](atom-square.tex) · [Checksums](SHA256SUMS)

How many ways can the square of an atom factor? In the first example, $c^2$ has countably infinitely many factorizations of **each** length $n\ge 2$, up to order and associates. Only $c\cdot c$ uses an atom twice. Every atom outside the associate class of $c$ has a square with bounded factorization lengths.

## All multiples of the square

[Theorem 1.1 and Corollary 1.2](atom-square.pdf#page=2) give a countable one-dimensional completely integrally closed local domain $(A,M)$ satisfying the ascending chain condition on principal ideals (ACCP). Its maximal ideal satisfies

$$
\bigcap_{j\ge 1}M^j=c^2A.
$$

Every nonzero element of this ideal has countably infinitely many factorizations of each length at least two. Every nonzero element outside it has bounded factorization lengths.

## An abelian Galois realization

[Theorem 1.3](atom-square.pdf#page=3) gives a second construction. Let $F=\overline{\mathbb{Q}}(c,t)$. Here $A$ is the integral closure of a local domain $B$ with fraction field $F$ in a Galois extension $E/F$ with profinite group

$$
\mathrm{Gal}(E/F)\cong\prod_{n\ge 3}(\mathbb{Z}/n\mathbb{Z})^2.
$$

For **every** finite intermediate field $L$, the integral closure of $B$ in $L$ is a bounded factorization domain. The lengths of $c^2$ there are at most $2[L:F]$. In the union, $c$ remains an atom and $c^2$ has all lengths at least two.

In this construction the countably infinite multiplicity at each length holds for every nonzero member of $c^2B$. The nonzero elements with unbounded lengths in $A$ are exactly the nonzero members of $c^2A$.

## Reading guide

- [Lemma 2.1](atom-square.pdf#page=3) uses two orders of divisibility to explain why arbitrarily long finite chains of principal ideals can coexist with ACCP.
- [Proposition 4.1](atom-square.pdf#page=5) forces divisibility on a normal local surface while preserving a prescribed quotient. [Example 4.4](atom-square.pdf#page=7) makes $c$ divide a power of $t$ while keeping $c$ from dividing $t$.
- [Proposition 5.1](atom-square.pdf#page=8) writes a chosen multiple of the square as $Y^n-X^n$. [Example 5.2](atom-square.pdf#page=9) exhibits the three new atoms when $n=3$.
- [Section 6](atom-square.pdf#page=9) interleaves the two operations. [Proposition 7.1 and Lemma 7.2](atom-square.pdf#page=11) prove complete integral closure in the union and distinguish the factorizations by their images in $M/M^2$.
- [Section 8](atom-square.pdf#page=12) keeps the field extensions abelian by choosing both radicands in $F$. [Proposition 9.2](atom-square.pdf#page=13) bounds the lengths at every finite level using the field norm.

## Provenance

OpenAI Codex obtained the square example and the abelian realization on 29 November 2026. The proof using a single surface chart, the strengthening to all nonzero multiples, and the refinements concerning multiplicities and finite intermediate fields date to 28 December 2026.

OpenAI Codex (GPT-6.3 Astra) wrote this research draft for Matthew Toeniskoetter on 28 December 2026. Separate AI agents reviewed the mathematical arguments. No human authorship or human verification is claimed.

## Building the manuscript

Run `tectonic atom-square.tex` to compile the single-file manuscript. The 14-page PDF was built with Tectonic 0.17.0. Run `shasum -a 256 -c SHA256SUMS` to verify the distributed files before rebuilding.
