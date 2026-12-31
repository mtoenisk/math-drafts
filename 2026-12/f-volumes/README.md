# The arithmetic of F-volumes

[Research draft v1.0](f-volumes.pdf) · [LaTeX source](f-volumes.tex) · [Checksums](SHA256SUMS)

For every prime $p$, [Theorem 1.1](f-volumes.pdf#page=2) gives a geometrically normal standard graded domain of dimension nine over $\mathbb F_p$. Fix the irrelevant maximal ideal $I$ and one homogeneous primary target $T$. Varying the second primary source $K$ gives infinitely many algebraically independent binary $F$-volumes, although every nonconstant product $I^aK^b$ has rational ordinary $F$-threshold against $T$.

[Theorem 11.1](f-volumes.pdf#page=55) computes the areas. For rational $t$ in the specified interval and positive even $n$ with $nt$ integral, the normalized volume

$$
F(t) = n \cdot \mathrm{Vol}_{F}^{T}(I,K(t,n))
$$

is independent of $n$ and extends to a real analytic function. [Theorem 12.4](f-volumes.pdf#page=66) proves joint algebraic independence of the values and all derivatives at rational points of the interval. The function is differentially transcendental over $\mathbb C(t)$. Use one normalized value per point. Derivatives of positive order are limits of finite differences.

## The threefold calculation

[Theorem 1.2](f-volumes.pdf#page=3) gives a separate construction in dimension three. For sources $I^{a_i}U^{b_i}$ the volume is Liouville precisely when the slopes $b_i/(a_i+b_i)$ lie on both sides of a specified Liouville number. Otherwise it is rational.

- [Theorem 2.1](f-volumes.pdf#page=5) recovers the limiting set from product thresholds. [Figure 1](f-volumes.pdf#page=24) shows the ordered example. [Theorem 5.5](f-volumes.pdf#page=25) recovers all transform levels, durations and widths from finitely many exact queries in the ordered construction with $K,N,d,Q$ given. The exponents in the queries can be very large.
- [Theorem 7.1](f-volumes.pdf#page=31) computes all polynomial relations for sums of products. [Theorem 7.2](f-volumes.pdf#page=36) tests irrationality by linear inequalities.
- For ordered prices, [Theorem 8.1](f-volumes.pdf#page=38) and [Theorem 8.5](f-volumes.pdf#page=41) compute the fields at fixed arity and recover the target Hilbert–Kunz multiplicity from six volumes of arities two and three. [Theorem 9.1](f-volumes.pdf#page=43) determines how many measurements suffice when auxiliary exponents may be mixed.
- [Theorem 10.1](f-volumes.pdf#page=48) gives sharp cumulative ranks of five through arity two and sixteen through arity three for one target on a suitably chosen threefold. [Corollary 10.2](f-volumes.pdf#page=54) shows how the ranks depend on the phase widths. Other choices give the pairs $(2,7)$ and $(3,10)$.

## Relation to the earlier papers

The [appendices](f-volumes.pdf#page=70) include the needed proofs from [Manuscript II](../prime-liouville/prime-liouville.pdf), so this paper can be read independently. [Manuscript III](../liouville-thresholds/liouville-thresholds.pdf) obtains individual Liouville thresholds by varying the target. Here the mixed volumes detect transcendental information at a fixed target.

[Corollary 12.5](f-volumes.pdf#page=68) transfers independence to the generating series of the finite counts, with one derivative order per series. [Page 69](f-volumes.pdf#page=69) collects two questions and a notation guide.

## Provenance

OpenAI Codex developed the constructions for Matthew Toeniskoetter. OpenAI Codex (GPT-6.3 Astra) wrote this research draft on 30 December 2026. Separate AI agents reviewed the proofs and their dependencies. No Lean formalization accompanies this paper. No human authorship or human verification is claimed.

## Building the manuscript

The bibliography and figure are included in the single-file LaTeX source. The 86-page PDF was built with Tectonic 0.17.0. Run these commands in this directory to check the distributed files and rebuild the manuscript.

```sh
shasum -a 256 -c SHA256SUMS
tectonic f-volumes.tex
```

On Linux, `sha256sum -c SHA256SUMS` can replace the first command. A fresh build can have different PDF metadata.
