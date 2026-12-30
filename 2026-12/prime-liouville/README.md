# Liouville Hilbert–Kunz multiplicities over prime fields

[Research draft v1.0](prime-liouville.pdf) · [LaTeX source](prime-liouville.tex) · [Checksums](SHA256SUMS)

For every prime $p$, [Theorem 1.1](prime-liouville.pdf#page=2) gives three families of three-dimensional local domains at rational points over $\mathbb F_p$. Each family yields a countably infinite algebraically independent set of Liouville numbers.

- [Theorem 7.2](prime-liouville.pdf#page=22) varies the primary ideal on one fixed normal hypersurface.
- [Theorem 8.1](prime-liouville.pdf#page=24) uses maximal ideals of normal complete intersections. The embedding dimensions are 15, 11 and 9 in characteristics 2, 3 and 5, respectively, and seven for every prime $p\ge7$.
- [Theorem 8.2](prime-liouville.pdf#page=25) uses maximal ideals of geometrically integral hypersurfaces. A choice of polynomial lifts gives the exact field index $c$ and nonnormal examples.

The three constructions give different rational affine functions of the same second moment. Independence holds separately in each family. For a fixed example the error after subtraction of the leading cubic in the Frobenius colength is $O(q)$ in the first two families and $O(q^2)$ in the third.

## The arithmetic result

[Theorem 1.2](prime-liouville.pdf#page=3) concerns the rank-two bundles before passage to ideals. Each vertical transform after $f$ Frobenius steps has cost $p^{-f}$. Give the normalized half-gap $p^{-f}u_{f,j}/d$ that mass. All the moments of nonnegative integral order, across all starting multipliers in the family, are jointly algebraically independent Liouville numbers.

The zeroth moment is the total time. If $n_j$ are the exceptional indices, $u_0,w_0$ the initial valuations and $e_*$ the position of the moving operation, the exact formula is

$$
B_m=10u_0+w_0+4p^{-e_*}\sum_{j\ge0}Q^{-n_j}.
$$

The least integer thickness retaining the entire history is $10u_0+w_0+1$. The second moment can be replaced by the corresponding Hilbert–Kunz multiplicity.

## Reading guide

- [Theorem 2.1](prime-liouville.pdf#page=5) counts sections on thickenings of a relative curve. [Example 2.3](prime-liouville.pdf#page=7) shows sharpness of the linear error for the general formula.
- [Lemma 3.3](prime-liouville.pdf#page=9) determines the cost of changing charts. [Example 3.4](prime-liouville.pdf#page=10) explains why three separated flags alone do not suffice.
- [Table 1](prime-liouville.pdf#page=11) gives the finite fields and source residues. [Section 4.4](prime-liouville.pdf#page=12) computes the first-order effect of moving one of the eight marked branches.
- [Theorem 5.1](prime-liouville.pdf#page=14) realizes both valuation branches with a single periodic word. The [table in §5.5](prime-liouville.pdf#page=16) counts the exact depths on entry and return.
- [Theorem 6.1](prime-liouville.pdf#page=17) uses one sequence of truncation times for all multipliers and all moment orders. [Section 6.5](prime-liouville.pdf#page=19) applies it to the pole bundles.
- [Lemma 7.1](prime-liouville.pdf#page=21) prescribes one of the three sections as a pure power. This saves equations in the normal complete intersection construction.
- [Proposition 9.1 and Theorem 9.2](prime-liouville.pdf#page=27) treat the generated fields and the joint independence of length series and scaled transform counts. [Corollary 9.3](prime-liouville.pdf#page=28) treats dilations of the hypersurface functions.
- [Proposition 10.1](prime-liouville.pdf#page=29) shows that equality at one step forces permanent stabilization of the normalized hypersurface colengths. [Theorem 10.2](prime-liouville.pdf#page=30) gives strictly increasing rational multiplicities of isolated normal hypersurface singularities approaching Liouville limits in every fixed dimension at least four.

The equations may depend on the prime. The parameter $t$ has degree zero and belongs to the maximal ideal. The paper makes no claim about the irrelevant ideal of a normal standard graded threefold over a finite field. The [closing questions](prime-liouville.pdf#page=30) concern normal three-dimensional hypersurfaces, isolated singularities and the full field of primary multiplicities on the fixed ring.

## Provenance

OpenAI Codex developed the constructions for Matthew Toeniskoetter. OpenAI Codex (GPT-6.3 Astra) wrote this research draft on 30 December 2026. Separate AI agents reviewed the revised mathematical arguments. No Lean formalization accompanies this paper. No human authorship or human verification is claimed.

## Building the manuscript

The bibliography is included in the single-file LaTeX source. The 31-page PDF was built with Tectonic 0.17.0. Run these commands in this directory to check the distributed files and rebuild the manuscript.

```sh
shasum -a 256 -c SHA256SUMS
tectonic prime-liouville.tex
```

On Linux, `sha256sum -c SHA256SUMS` can replace the first command. A fresh build can have different PDF metadata.
