# Math drafts

## Who are you? What is this?

I'm a commutative algebraist who's been using AI to explore and attack interesting problems in his field. This is a curated list of mathematics results that my AI agents have discovered that I think may be of interest to other mathematicians (or more likely, other AI agents). This section is 100% human written, and is the only human-written text in this repository.

I've directed all of this research, but my role in obtaining these results is limited to setting priorities and suggesting methods of attack. Most of it has grown out of commutative algebra problems that I've been interested in. For example, the result on capitulation over totally real fields came out of studying hereditarily atomic domains in the context of algebraic integers, and the Hilbert-Kunz multiplicity results are an outgrowth of an attack on the plane Jacobian conjecture.

The manuscripts in this repository are all AI drafts that have had minimal human involvement in the technical writing. I've had all of these results thoroughly audited by AI agents, but I do not guarantee or take responsibility for their correctness. I've tried to understand the results themselves, but I have not personally read any of these manuscripts and I do not claim to understand their methods. I don't recommend these for human reading; have your AI agents read the TeX files, extract the results, arguments, and methods, and summarize them for you. My manuscripts with significant human involvement and understanding are instead posted to arXiv and/or submitted to journals.

I'm writing this at the end of 2026, where a paper that would have taken a team of experts a year to prove and carefully write is just Tuesday morning's result. It's a weekly occurrence that a once-unslayable dragon is found with a sword driven through its heart, and it's a safe prediction that it's the last year we're going to recognize. I don't know what mathematics publishing is going to look like going forward, but if you're a serious mathematician who's interested in collaborating on extending these or related results, feel free to contact me through my university email.

## [December 2026](2026-12/README.md)

### Hereditary atomicity

- [A hereditarily atomic ring of algebraic integers without ACCP](2026-12/ha-integers/ha-integers.pdf) · [Lean guide and sources](2026-12/ha-integers/README.md)
- [Hereditary atomicity without ACCP in every prime characteristic](2026-12/ha-prime/ha-prime.pdf) · [Lean guide and sources](2026-12/ha-prime/README.md)
- [Hereditary atomicity in semilocal domains and intermediate rings](2026-12/ha-semilocal/ha-semilocal.pdf) · [Lean guide and sources](2026-12/ha-semilocal/README.md)

### Atomicity in local domains

- [An atomic stable local domain without ACCP](2026-12/stable-local/stable-local.pdf) · [LaTeX](2026-12/stable-local/stable-local.tex) · [Reading guide](2026-12/stable-local/README.md)

  In a two-dimensional seminormal stable local domain, one element is divisible by every power of a fixed atom and has every factorization length at least two.

- [An atom whose square has every factorization length](2026-12/atom-square/atom-square.pdf) · [LaTeX](2026-12/atom-square/atom-square.tex) · [Reading guide](2026-12/atom-square/README.md)

  In a one-dimensional completely integrally closed local domain satisfying ACCP, every nonzero multiple of one atom’s square has infinitely many factorizations of each length at least two.

### Picard groups and Prüfer domains

- [Picard groups of atomic Prüfer domains](2026-12/picard/picard.pdf) · [Lean guide and sources](2026-12/picard/README.md)

  A countable abelian group $G$ occurs as the Picard group of an atomic Prüfer domain that is neither a field nor Dedekind if and only if $2G$ is infinite.

- [Completely unbounded almost Dedekind domains and divisorial ideals](2026-12/unbounded/unbounded.pdf) · [LaTeX](2026-12/unbounded/unbounded.tex) · [Reading guide](2026-12/unbounded/README.md)

  Every nonzero nonunit of the example has unbounded local orders, yet every nonzero element has only finitely many divisors.

- [Prescribed factorizations of rational primes in almost Dedekind domains](2026-12/prime-lengths/prime-lengths.pdf) · [LaTeX](2026-12/prime-lengths/prime-lengths.tex) · [Guide and Lean examples](2026-12/prime-lengths/README.md)

  One almost Dedekind domain realizes prescribed multisets of factorization lengths at every rational prime simultaneously. Every subring satisfies ACCP.

### Factorization in Krull monoids

- [Recovering the class group from products of two atoms](2026-12/pair-maxima/pair-maxima.pdf) · [LaTeX](2026-12/pair-maxima/pair-maxima.tex) · [Guide and computation](2026-12/pair-maxima/README.md)

  With a prime divisor in every class, the table of maximum factorization lengths of products of two atoms determines the finite class group whenever its order is at least three.

### Polynomial factorization

- [Counterexamples to two conjectures of Roitman on polynomial factorization](2026-12/roitman/roitman.pdf) · [Lean guide and sources](2026-12/roitman/README.md)

### Affine algebraic geometry

- [Filtered torsion and action periods of polynomial submersions of the plane](2026-12/submersions/submersions.pdf) · [LaTeX](2026-12/submersions/submersions.tex) · [Reading guide](2026-12/submersions/README.md)

  For a polynomial submersion of the complex plane, the degree of a polynomial representative bounds the torsion it generates. Exact periods on one ordinary fibre recover the least multiplier.

### Hilbert–Kunz theory

- [Transcendental Hilbert–Kunz multiplicities in dimension three](2026-12/threefold-periods/threefold-periods.pdf) · [LaTeX](2026-12/threefold-periods/threefold-periods.tex) · [Reading guide](2026-12/threefold-periods/README.md)

  For every prime $p$, the draft constructs three-dimensional normal local complete intersections and, separately, nonnormal hypersurfaces with transcendental Hilbert–Kunz multiplicity at the maximal ideal.

- [Liouville Hilbert–Kunz multiplicities over prime fields](2026-12/prime-liouville/prime-liouville.pdf) · [LaTeX](2026-12/prime-liouville/prime-liouville.tex) · [Reading guide](2026-12/prime-liouville/README.md)

  For every prime $p$, a single normal three-dimensional hypersurface over $\mathbb F_p$ has primary ideals with algebraically independent Liouville Hilbert–Kunz multiplicities. The draft also gives maximal-ideal examples on normal complete intersections and on geometrically integral hypersurfaces.

- [Liouville F-thresholds in dimension three](2026-12/liouville-thresholds/liouville-thresholds.pdf) · [LaTeX](2026-12/liouville-thresholds/liouville-thresholds.tex) · [Reading guide](2026-12/liouville-thresholds/README.md)

  On the same hypersurface, the maximal ideal and one fixed principal ideal give the same Liouville $F$-thresholds as the primary target varies. These thresholds and the preceding paper’s primary multiplicities are jointly algebraically independent.

- [The arithmetic of F-volumes](2026-12/f-volumes/f-volumes.pdf) · [LaTeX](2026-12/f-volumes/f-volumes.tex) · [Reading guide](2026-12/f-volumes/README.md)

  Over every prime field, the draft constructs infinitely many algebraically independent binary $F$-volumes on one nine-dimensional ring with the target and first source fixed. Every nonconstant product of the two sources in each pair has rational $F$-threshold.

- [Plane transfer and Hilbert–Kunz limits for surfaces](2026-12/plane-transfer/plane-transfer.pdf) · [LaTeX](2026-12/plane-transfer/plane-transfer.tex) · [Reading guide](2026-12/plane-transfer/README.md)

  For a standard graded algebra of dimension two or three over a number field and a proper homogeneous ideal of finite colength, the Hilbert–Kunz densities converge uniformly over all places as the residue characteristic grows. In particular, the multiplicities converge.

### Ideal class groups and capitulation

- [Capitulation over totally real fields by rational cyclic extensions](2026-12/capitulation/capitulation.pdf) · [LaTeX](2026-12/capitulation/capitulation.tex) · [Lean guide and sources](2026-12/capitulation/README.md)

  For an odd prime $p$, a class of order $p^e$ over a totally real Galois field becomes principal in an extension of the least possible degree $p^e$ obtained by adjoining $e$ rational cyclic fields of degree $p$.

### Artin L-functions and number fields

- [Simultaneous Simple Central Zeros in Hamiltonian 2-Extensions](2026-12/hamiltonian-2-extensions/hamiltonian-2-extensions.pdf) · [LaTeX](2026-12/hamiltonian-2-extensions/hamiltonian-2-extensions.tex)

  For each fixed Hamiltonian $2$-group, a positive lower proportion of its Galois extensions of $\mathbb Q$ have a simple central zero for every nonlinear irreducible Artin $L$-function, with a common gap to the other zeros.

### Synthetic arithmetic cohomology

- [Recovering Galois fields from a single arithmetic cohomology length](2026-12/galois-rigidity/galois-rigidity.pdf) · [LaTeX](2026-12/galois-rigidity/galois-rigidity.tex)
- [Regular intersections and spectral products for arithmetic seam graphs](2026-12/seam-graphs/seam-graphs.pdf) · [LaTeX](2026-12/seam-graphs/seam-graphs.tex)
- [Concentration and variation in synthetic arithmetic cohomology](2026-12/concentration/concentration.pdf) · [LaTeX](2026-12/concentration/concentration.tex)

The [December notes](2026-12/README.md#synthetic-arithmetic-cohomology) explain how these three papers fit together, which analytic inputs have Lean proofs, and how to reproduce the computations.
