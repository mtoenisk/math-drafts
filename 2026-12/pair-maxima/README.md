# Recovering the class group from products of two atoms

[Manuscript](pair-maxima.pdf) · [LaTeX](pair-maxima.tex) · [Python verifier](verify.py) · [Expected output](output.txt) · [Checksums](SHA256SUMS)

Take two atoms $u,v$ and record the largest number of atoms into which $uv$ can be factored. What does this tell us about the divisor class group?

For a Krull monoid with finite class group $G$ of order at least three and a prime divisor in every class, the table of these maxima determines $G$ up to isomorphism. This includes Krull domains with a height-one prime in every divisor class.

## What a sample remembers

Choose two ordered lists of $k$ atoms, independently and with repetitions allowed. For a row atom $u_i$ from the first list and a column atom $v_j$ from the second, the entry in position $(i,j)$ is the maximum factorization length of $u_i v_j$. The family $\mathcal M_k$ contains every numerical matrix obtainable this way, counted once. Atom labels are forgotten between matrices.

[Theorem 1.1](pair-maxima.pdf#page=2) gives an explicit sufficient sample size in terms of the Davenport constant $D$. The input is the **whole family** of matrices of that size. Its largest entry recovers $D$.

[Theorem 1.2](pair-maxima.pdf#page=3) gives a smaller test for cyclicity. The group is cyclic exactly when some two-by-two sample has both diagonal entries equal to $D$ and both off-diagonal entries equal to two.

## What the small examples show

- For $C_3$ and $C_2^2$, the ordinary systems of sets of lengths agree, but the cyclicity test separates their two-by-two families.
- For $C_3^2$ and $C_2^4$, the two-by-two families agree on all 182 matrices. The ordinary length set $\lbrace 2,5 \rbrace$ occurs only for $C_2^4$. [Equation (7.1)](pair-maxima.pdf#page=8) gives a three-by-three matrix that also separates these groups.

Thus the two invariants do not determine one another. Three is the least uniform sample size for groups in the stated class with $D\le 5$. The [closing questions](pair-maxima.pdf#page=11) ask whether three suffices in general and whether any absolute sample size suffices.

## Reading guide

- [Sections 2–3](pair-maxima.pdf#page=3) pass to minimal zero-sum sequences. [Example 3.2](pair-maxima.pdf#page=5) follows all four mergers of two letters in the sequence $[1,1,2,4]$ over $C_8$.
- [Section 4](pair-maxima.pdf#page=5) recovers the element orders. The number of zero-sum triples reduces the possible group orders to three consecutive integers. [Example 4.3](pair-maxima.pdf#page=7) reconstructs $C_2\oplus C_4$.
- [Section 5](pair-maxima.pdf#page=7) recovers the reduced table from finite samples, even if the row and column labels cannot be matched.
- [Sections 6–7](pair-maxima.pdf#page=8) prove the cyclicity criterion and compare all eight groups through Davenport constant five.
- [Section 8](pair-maxima.pdf#page=10) proves both directions of the comparison with ordinary sets of lengths.

## Reproducing the finite calculation

Run these commands from this directory with Python 3.9 or later. Only the standard library is required. Keep assertions enabled.

```sh
shasum -a 256 -c SHA256SUMS
python3 verify.py > observed.txt
diff -u output.txt observed.txt
```

A successful run exits normally and the comparison prints nothing. On Linux, `sha256sum -c SHA256SUMS` can replace the first command.

The verifier checks [Proposition 7.1](pair-maxima.pdf#page=8). It enumerates all block atoms, excludes longer ones and computes each maximum by partitioning the product into zero-sum parts. It compares the full sets of two-by-two matrices, checks the stated binary witness and exhausts the eligible triples of rows in the other group. The general reconstruction and cyclicity arguments are proved in the manuscript independently of this calculation.

To rebuild the manuscript, run `tectonic pair-maxima.tex`. The 11-page PDF was built with Tectonic 0.17.0.

## Discovery and authorship

OpenAI Codex obtained the reconstruction theorem on 26 December 2026 during Matthew Toeniskoetter’s investigation of factorization in integral domains. The shorter argument for the missing element orders, the cyclicity criterion, the comparison through Davenport constant five and the incomparability result were obtained on 28 December. OpenAI Codex (GPT-6.3 Astra) wrote the draft and verifier on 28 December 2026. Separate AI agents reviewed the proofs and reproduced the computation. No human authorship or human verification is claimed.
