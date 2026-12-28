# An atomic stable local domain without ACCP

[Manuscript](stable-local.pdf) · [LaTeX](stable-local.tex) · [Checksums](SHA256SUMS)

Let $k$ be any field. In the two-dimensional seminormal stable local domain constructed here, $x=Y(Y-1)$ is an atom and $h=X(X-1)$ is divisible by every power of $x$. After any number of divisions, the quotient is still a product of two atoms. For each integer $n\ge 0$,

$$
X(X-1)=\bigl(Y(Y-1)\bigr)^n\cdot\frac{X(Y-1)}{Y^{n+1}}\cdot\frac{Y(X-1)}{(Y-1)^{n+1}}.
$$

The same identity gives a strict ascending chain of principal ideals and an atomic factorization of every length at least two.

## The question

After Corollary 3.2(3) of [*On the arithmetic of stable domains*](https://pmc.ncbi.nlm.nih.gov/articles/PMC8404687/), Bashir, Geroldinger and Reinhart ask whether an atomic finitely stable local domain with stable maximal ideal must satisfy the ascending chain condition on principal ideals (ACCP). [Theorem 1.1](stable-local.pdf#page=2) answers this negatively even when every nonzero ideal is stable. Dimension two is the least possible.

## Reading guide

- [Theorem 2.1](stable-local.pdf#page=3) treats a domain $T$ containing $k$ with exactly two maximal ideals whose intersection is a nonzero principal ideal $xT$. The pullback $k+xT$ is atomic exactly when no nonzero prime ideal of $T$ lies in both maximal ideals.
- [Section 3](stable-local.pdf#page=4) constructs the two valuations in $k(X,Y)$, identifies the normalization and proves atomicity. [Remark 3.3](stable-local.pdf#page=5) shows what happens when the valuations share their first coordinate.
- [Section 4](stable-local.pdf#page=5) proves stability directly, including for ideals that are not finitely generated.
- [Section 5](stable-local.pdf#page=6) describes the length set of every nonzero nonunit, exhibits the infinite chain and identifies a nonatomic subring.
- [Proposition 5.1](stable-local.pdf#page=7) counts factorizations up to order and associates for every nonzero element in the intersection of all powers of the maximal ideal. Over the field of two elements, each such element has a unique factorization of length two and countably infinitely many of every greater length.

## Provenance

The ring specializes the two-valuation pullback of [Gabelli and Roitman, Proposition 8.5 in the combined preprint](https://arxiv.org/pdf/1403.1394#page=18). Their work supplies the local structure, normalization and stability. The explicit specialization, its atomicity proof and the factorizations of $h$ were recorded by 27 August 2026.

OpenAI Codex (GPT-6.3 Astra) wrote the draft on 28 December 2026 and derived the general pullback criterion, the description of all sets of lengths and the counts at each length. Separate AI agents reviewed the mathematical arguments. No human authorship or human verification is claimed.

## Building the manuscript

Run `tectonic stable-local.tex` to compile the single-file manuscript. The seven-page PDF was built with Tectonic 0.17.0.
