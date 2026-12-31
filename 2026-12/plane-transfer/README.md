# Plane transfer and Hilbert–Kunz limits for surfaces

[Research draft v1.0](plane-transfer.pdf) · [LaTeX source](plane-transfer.tex) · [Checksums](SHA256SUMS)

Let $R$ be a standard graded algebra of Krull dimension two or three over a number field, and let $I$ be a proper homogeneous ideal of finite colength. [Theorem 1.1](plane-transfer.pdf#page=2) proves that the Hilbert–Kunz densities of the reductions of $(R,I)$ converge uniformly to one compactly supported Lipschitz function as the residue characteristic tends to infinity. This includes every place above each sufficiently large prime. In particular, the Hilbert–Kunz multiplicities converge. The ring may have nilpotents and components of different dimensions.

## Which reductions are compared?

For a pair over any field of characteristic zero, choose a finite presentation over a finitely generated integral $\mathbb Z$-algebra. After shrinking the base once, the geometric fibers have the same dimension and the ideals have finite positive colength.

- All geometric generic points of all components of the residue fibers give the same limiting density.
- For each error tolerance, one nonempty open of the base works for all its closed points. The open may depend on the tolerance.
- On a fixed model satisfying the fiber hypotheses, uniform convergence over **all** closed points as the characteristic grows is equivalent to convergence of the multiplicities over those points.

The first two conclusions require no prior limit for the multiplicities. [Section 16](plane-transfer.pdf#page=51) explains the distinction. For instance, the ideal $(X^2,Y^2,Z^2,uXY)$ in three variables over $\mathbb Z[u]$ gives multiplicity $8$ at $u=0$ and $6$ elsewhere in every characteristic.

## Reading the proof

[Theorem 1.2](plane-transfer.pdf#page=3) compares sections of Frobenius pullbacks of arbitrary vector bundles on normal projective surfaces. [Theorem 14.1](plane-transfer.pdf#page=46) gives the key inequality. Up to an arbitrarily small loss, a lower bound at one prime persists at every larger prime on the same open. The proof uses two intervals of degrees, a [commutator criterion for nilpotence](plane-transfer.pdf#page=32) and [two slope tests on a line](plane-transfer.pdf#page=40).

[Proposition 15.1](plane-transfer.pdf#page=49) compares powers at a single geometric point $x$. If $q=p^e$ with $e\ge 1$, the normalized degree counts $f_{q,x}$ and the density $f_x$ satisfy

$$
\|f_{q,x}-f_x\|_\infty \le C/q.
$$

One constant works across the family in all sufficiently large characteristics. Thus the first Frobenius power already gives the same limit across primes. The estimate concerns the error within a fiber.

## Applications

- [Corollary 17.1](plane-transfer.pdf#page=53) treats interpolation at a fixed smooth algebraic mark on a plane curve. [Corollary 18.1](plane-transfer.pdf#page=55) gives limits for higher cohomology with several twists.
- [Theorem A.1](plane-transfer.pdf#page=58) identifies the density endpoint with the largest $F$-threshold on the top-dimensional components. On equidimensional fibers one can use the threshold of the whole ring.
- [Theorem B.1](plane-transfer.pdf#page=61) extends the comparison to torus actions of complexity at most two. The ideal may mix torus weights.
- [Theorem C.1](plane-transfer.pdf#page=66) treats diagonal ideals in Segre products of factors of graded dimension two or three. The all-closed-points condition concerns the multiplicity of the product. [Example C.3](plane-transfer.pdf#page=68) shows why convergence on the factors alone does not suffice.

## Provenance

OpenAI Codex developed the arguments for Matthew Toeniskoetter. OpenAI Codex (GPT-6.3 Astra) prepared this research draft on 31 December 2026. Separate AI agents reviewed the geometric comparison, the passage to graded quotients and the applications. No Lean formalization accompanies this paper. No human authorship or human verification is claimed.

## Building the manuscript

The bibliography and figure are included in the single-file LaTeX source. The 69-page PDF was built with Tectonic 0.17.0. Run these commands in this directory to check the distributed files and rebuild the manuscript.

```sh
shasum -a 256 -c SHA256SUMS
tectonic plane-transfer.tex
```

On Linux, `sha256sum -c SHA256SUMS` can replace the first command. A fresh build can have different PDF metadata.
