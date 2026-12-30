# Liouville F-thresholds in dimension three

[Research draft v1.0](liouville-thresholds.pdf) · [LaTeX source](liouville-thresholds.tex) · [Checksums](SHA256SUMS)

For each prime $p$, [Theorem 1.1](liouville-thresholds.pdf#page=2) fixes one three-dimensional normal local hypersurface at a rational point over $\mathbb F_p$. Varying the primary target $J_m$ gives a countably infinite algebraically independent family of Liouville ordinary $F$-thresholds. The maximal ideal and one fixed principal ideal have the same threshold against each target.

$$
c^{J_m}(\mathfrak m)=c^{J_m}((t))=2A_m-B_m,\qquad
\alpha_{\mathfrak m,J_m}=A_m+D,\qquad \alpha_{(t),J_m}=A_m.
$$

Here $B_m$ is the total time of the elementary transforms in the [companion paper](../prime-liouville/prime-liouville.pdf), $D$ is fixed and $A_m$ is any integer greater than $B_m+D$. Both mixed length functions stabilize strictly before the ordinary threshold. Adjoining one fixed form to the targets preserves the two limiting functions and lowers the thresholds to their respective stabilization points.

## Relation to the companion paper

This paper uses *Liouville Hilbert–Kunz multiplicities over prime fields*, v1.0, cited as II. [Section 2](liouville-thresholds.pdf#page=3) describes the plane curve and the sequence of transforms. The thresholds recover the zeroth moment. The primary ideals in [II, Theorem 7.2](../prime-liouville/prime-liouville.pdf#page=22) recover the second moment on the same local ring. [Section 8](liouville-thresholds.pdf#page=13) proves joint algebraic independence of these two families using II's arithmetic theorem. Every irrational element of the field they generate over the rationals is Liouville.

The two families use different primary ideals. Count the common threshold for the two sources once per index. The parameter $t$ has degree zero and the targets mix degrees. The construction leaves the diagonal threshold $c^{\mathfrak m}(\mathfrak m)$ undetermined.

## Reading guide

- [Lemma 3.1](liouville-thresholds.pdf#page=7) follows a generator of invariant cohomology through every horizontal step and vertical correction. The twist uses the same eight marked branches as II.
- [Proposition 4.1](liouville-thresholds.pdf#page=8) computes the exact annihilation exponent on sufficiently thick neighborhoods, including the effect of torsion.
- [Lemma 5.1](liouville-thresholds.pdf#page=9) turns the obstruction to lifting a section into a single column over the prime field.
- [Theorem 6.1](liouville-thresholds.pdf#page=11) gives the last surviving power of $t$ at every $q=p^e$. The exponent for the maximal ideal differs by at most $d-3$, where $d$ is the plane degree.
- [Theorem 7.1](liouville-thresholds.pdf#page=12) compares the two targets. Their full Frobenius colengths differ by order $q$, and the normalized mixed lengths differ by $O(q^{-2})$ uniformly in the cutoff.
- [Theorem 1.2](liouville-thresholds.pdf#page=2) and [Section 9](liouville-thresholds.pdf#page=13) give the two sharp logarithmic limits. For either source the normalized exponent eventually exceeds its limit. The error is $o((\log e)^{-2})$ and fails every bound $O(e^{-\epsilon})$ with $\epsilon>0$.

## Provenance

OpenAI Codex developed the constructions for Matthew Toeniskoetter. OpenAI Codex (GPT-6.3 Astra) wrote this research draft on 30 December 2026. Separate AI agents reviewed the arguments and the use of the companion paper. No Lean formalization accompanies this paper. No human authorship or human verification is claimed.

## Building the manuscript

The bibliography is included in the single-file LaTeX source. The 15-page PDF was built with Tectonic 0.17.0. Run these commands in this directory to check the distributed files and rebuild the manuscript.

```sh
shasum -a 256 -c SHA256SUMS
tectonic liouville-thresholds.tex
```

On Linux, `sha256sum -c SHA256SUMS` can replace the first command. A fresh build can have different PDF metadata.
