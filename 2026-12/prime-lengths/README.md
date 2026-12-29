# Prescribed factorizations of rational primes in almost Dedekind domains

[Manuscript](prime-lengths.pdf) · [LaTeX](prime-lengths.tex) · [Lean examples](PrimeLengths.lean) · [Shared Lean sources](https://github.com/mtoenisk/math-drafts/blob/2514871c0c97208a139c2e8f2bc615bda5e29cb5/2026-12/ha-prime/lean-v1.1.0.tar.gz) · [Checksums](SHA256SUMS)

In one ring, $2$ can have exactly one factorization of each length $2,3,4,\ldots$, while $3$ has countably infinitely many factorizations all of length two, and $5$ stays irreducible. Every unital subring satisfies the ascending chain condition on principal ideals (ACCP).

[Theorem 1.1](prime-lengths.pdf#page=2) allows independent prescriptions at **every rational prime at once**. Give each prime a nonempty finite or countably infinite multiset of integers at least two, or leave it irreducible. A single countable almost Dedekind overring of the integer-valued polynomials in $\mathbb Q(t)$ realizes the specified lists exactly. Factorizations are counted up to order and associates. The ring depends on the prescriptions.

## What happens to powers?

In the constructed ring every factorization of $p^r$ comes from an unordered choice of $r$ factorizations of $p$, allowing repetition. Distinct choices of indices give distinct factorizations even if their lengths agree. Choices for different rational primes combine independently.

For example, the list $2,3,5,5,5$ gives five factorizations of $p$ and fifteen of $p^2$. The six factorizations of length ten come from choosing two of the three length-five factorizations with repetition. [Examples 5.2 and 5.3](prime-lengths.pdf#page=9) give the counts and a partition formula for an infinite list.

## Ring properties

[Theorem 1.2 and Corollary 1.3](prime-lengths.pdf#page=3) give the following criteria for this family.

| Condition on the lists | Consequence |
| --- | --- |
| No further condition | Every subring satisfies ACCP. Every nonzero proper ideal of the constructed ring is a product of radical ideals. |
| Each list is bounded, with the bound allowed to depend on the prime | Exactly the case of bounded factorization. Every subring then has bounded factorization. |
| Each list is finite | Exactly the Dedekind case, also equivalent to finite factorization. Every subring then has finite factorization. |
| Each list has exactly one entry | Exactly the principal ideal domain case. |

In particular, one Dedekind overring realizes every nonempty finite multiset of integers at least two by varying the rational prime.

## Reading guide

- [Section 2](prime-lengths.pdf#page=4) explains why one factorization of $p$ must use every slice of a single coordinate.
- [Sections 3 and 4](prime-lengths.pdf#page=5) construct the evaluation sets and polynomials in stages and identify all maximal localizations.
- [Section 5](prime-lengths.pdf#page=8) proves that the lists are exhaustive and describes the factorizations of all nonzero integers.
- [Sections 6 and 7](prime-lengths.pdf#page=10) prove the chain conditions and factorization criteria, factor arbitrary nonzero ideals into radical ideals and compute the Picard group.
- [Section 8](prime-lengths.pdf#page=13) shows that an element of unbounded lengths must lie in infinitely many noninvertible maximal ideals in any almost Dedekind domain satisfying ACCP.

## Discovery and authorship

OpenAI Codex obtained the construction for one prime and its bounded and finite factorization criteria on 22 November 2026. The Lean results described below were completed on that date. On 28 December 2026 OpenAI Codex (GPT-6.3 Astra) developed the simultaneous construction, the counts for arbitrary integers and the Picard group formula, and wrote this research draft and the accompanying Lean examples for Matthew Toeniskoetter. Separate AI agents reviewed the mathematical arguments. No human authorship or human verification is claimed.

## Guide from Lean to the manuscript

**Coverage is partial.** The one-prime formalization gives an injection of the requested indices into the set of factorization classes. The paper proves surjectivity as well. The simultaneous prescription, exact counts for powers, hereditary conclusions, radical factorization and Picard group calculation are outside the scope of these Lean examples.

[PrimeLengths.lean](PrimeLengths.lean) collects three statements from the [published library](https://github.com/mtoenisk/hereditary-atomicity-and-accp/releases/tag/lean-v1.1.0). The theorem names below are in the `PrimeLengths` namespace.

| Statement | What Lean establishes | Manuscript |
| --- | --- | --- |
| `onePrime` | For any rational prime $p$ and sequence $m$ of natural numbers, one almost Dedekind overring satisfying ACCP has distinct factorizations of $p$ of lengths $m(i)+2$. It fails finite factorization. | [Theorem 1.1(i)](prime-lengths.pdf#page=2), existence and distinctness for one infinite list |
| `binaryAtTwo` | An almost Dedekind overring is a BFD and has infinitely many length-two factorizations of $2$. | [Theorem 1.2(ii)–(iii)](prime-lengths.pdf#page=3), the bounded infinite example |
| `allLengthsAtTwo` | Another such overring satisfies ACCP and has a factorization of $2$ of every length at least two. | [Theorem 1.2(i)–(ii)](prime-lengths.pdf#page=3), the unbounded example |

The underlying sources give the [construction](https://github.com/mtoenisk/hereditary-atomicity-and-accp/blob/93c28f6c79dc87192672ca9ed2de9384aec44571/lean/UnconditionalCounterexample/Hierarchy/PrescribedRealization.lean), [factorization classes](https://github.com/mtoenisk/hereditary-atomicity-and-accp/blob/93c28f6c79dc87192672ca9ed2de9384aec44571/lean/UnconditionalCounterexample/Hierarchy/PrescribedFactorizations.lean#L196-L229), [chain and length bounds](https://github.com/mtoenisk/hereditary-atomicity-and-accp/blob/93c28f6c79dc87192672ca9ed2de9384aec44571/lean/UnconditionalCounterexample/Hierarchy/PrescribedFactorizationBounds.lean#L93-L104) and [two examples at 2](https://github.com/mtoenisk/hereditary-atomicity-and-accp/blob/93c28f6c79dc87192672ca9ed2de9384aec44571/lean/UnconditionalCounterexample/Hierarchy/PrescribedWitnesses.lean).

## Reproducing the files

Run `tectonic prime-lengths.tex` to compile the single-file manuscript. The 14-page PDF was built with Tectonic 0.17.0.

The [shared source archive](https://github.com/mtoenisk/math-drafts/blob/2514871c0c97208a139c2e8f2bc615bda5e29cb5/2026-12/ha-prime/lean-v1.1.0.tar.gz) is already included in this repository. It has SHA-256 `46583d8c6fb4c4d4944198a72fd679a668ec36ad3b87a0a8f100125b62a1f12a`. Start with Git, Python 3.9 or later and [elan](https://lean-lang.org/install/). Run the commands below from this paper’s directory in the repository. For a standalone copy, download the archive from the link above and place it in the sibling directory `../ha-prime/` first.

```sh
shasum -a 256 -c SHA256SUMS
tar -xzf ../ha-prime/lean-v1.1.0.tar.gz
cd lean
python3 scripts/check_source.py .
lake exe cache get
lake build UnconditionalCounterexample.Hierarchy.PrescribedWitnesses
lake env lean -DwarningAsError=true ../PrimeLengths.lean
```

The examples were checked with Lean 4.34.1 using cached modules. All 108 local source modules in the import closure matched the shared release. The three axiom checks reported only `propext`, `Classical.choice` and `Quot.sound`. The full library was not rebuilt for this draft.
