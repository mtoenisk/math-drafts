# Filtered torsion and action periods of polynomial submersions of the plane

[Research draft](submersions.pdf) · [LaTeX source](submersions.tex) · [Checksums](SHA256SUMS)

Let $F$ be a complex polynomial of degree $r>1$ with no critical points in the plane. For a polynomial $H$ of degree $D$, consider the equation

$$
J(F,B)=F_x B_y-F_y B_x=a(F)H.
$$

When does it have a polynomial solution $B$ with a nonzero multiplier $a\in\mathbb{C}[t]$? How small can the degree of $a$ be?

For $F=x+x^2y$ and $H=1$, multiplying the rational primitive $1/x$ by $F$ gives $B=1+xy$. Could we dispense with the factor $F$? If $J(F,P)=1$ for a polynomial $P$, then $1+xy-FP$ would be a polynomial in $F$. Yet it takes the distinct values $1$ and $0$ on the two components of $F=0$.

## Results

- [Theorem 1](submersions.pdf#page=2) gives two sharp bounds in the cokernel of $J(F,-)$. The space $T_D$ of torsion classes represented in degree at most $D$ has dimension at most $\sum_{j=1}^{D+1}\min(j,r-2)$. Its $\mathbb{C}[F]$-span has dimension at most $(r-2)(D+1)$.
- [Theorem 2](submersions.pdf#page=2) shows that whenever a nonzero multiplier exists, the monic multiplier of least degree has degree at most $(r-2)(D+1)$.
- [Theorem 3](submersions.pdf#page=3) detects whether a multiplier exists and recovers it using a finite Hankel matrix of periods on one ordinary fibre. For fixed $F$, $H$ and fibre, one general integral cycle suffices. A homology basis removes the need to choose a general cycle. The criterion requires exact periods and gives no numerical zero test.

For $r\ge3$, the span attains its bound in some degree exactly when, in affine coordinates,

$$
F=Cx^{r-1}y+g(x),\qquad Cg'(0)\ne0,\qquad \deg g\le r-2.
$$

These polynomials attain both dimension bounds in every degree. Within this family, a density $H$ attains the multiplier bound exactly when its $y^D$ coefficient in these coordinates is nonzero. Equality for $T_D$ alone forces the same form for $r\ge3$ when $D\ge r-3$. [Example 11](submersions.pdf#page=13) shows why the threshold matters.

## Reading guide

- [Section 2](submersions.pdf#page=4) compares the principal parts of a primitive on the components of a reducible fibre. [Lemma 5](submersions.pdf#page=6) gives an explicit basis in the extremal family. The next example gives a three-dimensional module whose largest cyclic submodule has dimension two.
- [Section 3](submersions.pdf#page=7) connects the components by comparing branches at infinity. In [Section 4](submersions.pdf#page=8), [Proposition 8](submersions.pdf#page=9) recovers principal-part differences from contact orders. [Proposition 9](submersions.pdf#page=10) counts how many independent coordinates are needed.
- [Section 5](submersions.pdf#page=12) derives the affine normal form from equality for the filtered space.
- [Section 6](submersions.pdf#page=13) passes from one cycle to a polynomial relation. [Section 7](submersions.pdf#page=17) bounds the number of moments needed. [Example 16](submersions.pdf#page=19) shows why a cycle chosen in advance can miss a nonzero obstruction.

## Provenance

OpenAI Codex (GPT-6.3 Astra) prepared this research draft for Matthew Toeniskoetter on 28 December 2026. Separate AI agents reviewed the arguments. No Lean formalization accompanies this paper. No human authorship or human verification is claimed.

## Building the manuscript

The bibliography is included in the single-file LaTeX source. The supplied 20-page PDF was built with Tectonic 0.17.0. To check the supplied files and then rebuild the manuscript, run the following commands in this directory.

```sh
shasum -a 256 -c SHA256SUMS
tectonic submersions.tex
```

On Linux, `sha256sum -c SHA256SUMS` can replace the first command. The checksums cover the distributed files. A fresh build can have different PDF metadata.
