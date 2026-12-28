# Picard groups of atomic Prüfer domains

[Manuscript](picard.pdf) · [LaTeX](picard.tex) · [Lean sources](lean-picard.tar.gz) · [Worked examples](PicardExamples.lean) · [Checksums](SHA256SUMS)

Let $D$ be an atomic Prüfer domain that is not a field. If its Picard group has bounded exponent, every maximal localization is a discrete valuation ring. If the subgroup of doubles $2\mathrm{Pic}(D)$ is finite, then $D$ is Dedekind. Both statements hold without a countability hypothesis.

For a **countable abelian group** $G$, [Theorem 1.1](picard.pdf#page=2) gives four equivalent conditions.

1. The subgroup $2G = \lbrace 2g : g \in G \rbrace$ is infinite.
2. $G$ is the Picard group of an atomic Prüfer domain that is neither a field nor Dedekind.
3. $G$ is the Picard group of an atomic Prüfer domain failing the ascending chain condition on principal ideals (ACCP).
4. $G$ is the Picard group of a hereditarily atomic Prüfer domain failing ACCP.

These are existence statements. For arbitrary abelian groups, condition 4 holds exactly when $G$ is countable and $2G$ is infinite.

For example, a direct sum of countably many copies of $\mathbb Z/3\mathbb Z$ occurs. A direct sum of countably many copies of $\mathbb Z/2\mathbb Z$ with one additional summand of order three does not. This second group is infinite, but it has only three doubles.

## Discovery and authorship

OpenAI Codex obtained the local valuation bound and the Dedekind criterion on 17 November 2026, then the realization and classification on 24 November 2026 during Matthew Toeniskoetter’s investigation of hereditary atomicity. Codex completed the Lean proofs of the principal theorems on 1 December 2026. OpenAI Codex (GPT-6.3 Astra) wrote this research draft on 28 December 2026. Separate AI agents reviewed the mathematical arguments. No human authorship or human verification is claimed.

## Reading guide

- [Theorems 1.1 and 1.2](picard.pdf#page=2) give the classification and a realization inside $\mathbb Q(t)$ that works simultaneously for the Picard group and all unital subrings.
- [Sections 2 and 3](picard.pdf#page=4) give the positive results for atomic Prüfer domains. Bounded Picard exponent forces discrete valuation localizations at every maximal ideal of a nonfield. Finiteness of the subgroup of doubles forces Dedekindness.
- [Section 4](picard.pdf#page=7) explains why the fraction field is countable whenever a hereditarily atomic domain fails ACCP.
- [Sections 5 and 6](picard.pdf#page=8) construct the relations and realize them by rational functions. The two cases are bounded and unbounded group exponent.
- [Sections 7 and 8](picard.pdf#page=15) calculate the Picard group and show how a subring with unbounded decomposition lengths recovers the rational functions and an integer multiple of the whole domain.
- [Section 9](picard.pdf#page=20) proves the factorization properties and constructs a strict chain at every positive finite additive index. The [final examples](picard.pdf#page=22) show that the order bound is sharp for every exponent at least three.

The prescribed examples extend the construction of [*A Hereditarily Atomic Domain without ACCP*, Proposition 8.4](https://arxiv.org/pdf/2611.31549#page=18). In each example there is exactly one noninvertible maximal ideal, the only units are $1$ and $-1$, and the subrings failing ACCP are precisely $\mathbb Z+mD$ for positive integers $m$. Every subring has weak ACCP.

## Guide from Lean to the manuscript

The [five worked examples](PicardExamples.lean) apply the classification, realization and structural theorems. The file is also included under `lean/examples/`. The formalization uses mathlib’s Picard group `CommRing.Pic R`. Squaring in its multiplicative notation is doubling in the paper. The classification uses `Additive (CommRing.Pic R)` for comparison with an arbitrary additive group.

Paths in the first column are relative to the extracted `lean/` directory. The additional modules in the second table are under `lean/UnconditionalCounterexample/`.

| Lean declaration | Manuscript result |
| --- | --- |
| `PicardClassification/Classification.lean` · `classification_countable` | [Theorem 1.1(i) ⇔ (ii)](picard.pdf#page=2). For countable groups it also proves the variant with hereditary atomicity in (ii). |
| `PicardClassification/Classification.lean` · `classification` | [Theorem 1.1(i) ⇔ (iv)](picard.pdf#page=2) for countable groups and the [unrestricted criterion for (iv)](picard.pdf#page=3). It also gives realization by a hereditarily weak-ACCP almost Dedekind SP-overring of the integer-valued polynomials in $\mathbb Q(t)$ failing ACCP. |
| `PicardClassification/Necessity.lean` · `necessity` | [Sections 3 and 4](picard.pdf#page=5). The finite-doubles criterion and countability give the two necessary conditions. |
| `HereditaryAtomicity/AffinePerfection/RatioCountability.lean` · `countable_fractionRing_of_hereditarilyAtomic_not_wfDvdMonoid` and `countable_picard_of_countable_fractionRing` | [Proposition 4.1](picard.pdf#page=7), the countability conclusions. |

| Lean module and declaration | Manuscript result |
| --- | --- |
| `PruferAtomStalks.lean` · `pow_le_atPrime` and `dvr_and_atom_orders` | [Lemma 2.1 and Theorem 2.2](picard.pdf#page=4). The exponent may depend on the atom. The normalized bound includes the equality case. |
| `AtomHighSupport.lean` · `finite_isolated_of_atomic_prufer` | [Lemma 3.2](picard.pdf#page=6). Each atom has order at least two at only finitely many maximal ideals, all isolated in its support. |
| `PruferFiniteDoubles.lean` · `dedekind_of_atomic_prufer_finite_doubles` | [Theorem 3.3](picard.pdf#page=7). The paper states the result for nonfields. Mathlib’s Dedekind convention also includes fields. |
| `PrescribedGroupBasis.lean` · `exists_profiles_and_basis` | [Lemmas 5.1 and 5.2](picard.pdf#page=8). A presentation with bounds on positive sums, distinguished profiles and an ordered basis. |
| `PrescribedSchedule/Main.lean` · `exists_schedule` | [Proposition 6.1](picard.pdf#page=12). A common sequence of rational functions realizes the basis and the simultaneous arithmetic requirements. |
| `PrescribedRing/Main.lean` · `exists_ring` | [Proposition 7.1](picard.pdf#page=15). The ring, its Picard group, units, SP property and exceptional maximal ideal. |
| `PrescribedSubrings/Main.lean` · `index`, `unique_index` and `infinite_quotient_hereditarilyBF` | [Proposition 8.1](picard.pdf#page=18) and [§9.1](picard.pdf#page=20). The same positive integer that brings $t$ into the subring brings in all of $D$. |
| `PrescribedRealization/Main.lean` · `exists_realization` | [Theorem 1.2](picard.pdf#page=3) and [§9](picard.pdf#page=20). All the ring and subring conclusions hold for a single witness, starting only from countability and infinitely many doubles. |

**How condition (iii) follows.** The [proof of Theorem 1.1](picard.pdf#page=22) inserts (iii) between (iv) and (ii). A hereditarily atomic domain is atomic, and neither a field nor a Dedekind domain can fail ACCP. The Lean package proves the two equivalences above. The four-way formulation is a deduction from them.

The correspondence records the formal conclusions and their proof components. Individual choices of polynomials and intermediate presentations may differ. No separate formalization is claimed here for the finite-transcendence-degree refinement in Proposition 4.1, the calculation of the conductor of $\mathbb Z+mD$ in §9.1, or the sharpness argument in Corollary 9.3.

## Reproducing the files

Run `tectonic picard.tex` to compile the single-file manuscript. The 23-page PDF was built with Tectonic 0.17.0.

The standalone archive includes the four project libraries, checks, examples, dependency manifest, source inventory and attribution notes. No sibling checkout is required. Start in a clean copy of this folder with Git, Bash, Python 3.9 or later and [elan](https://lean-lang.org/install/).

```sh
shasum -a 256 -c SHA256SUMS
tar -xzf lean-picard.tar.gz
cd lean
shasum -a 256 -c SHA256SUMS
python3 scripts/check_imports.py
export LEAN_NUM_THREADS=4
lake exe cache get
bash scripts/check.sh
```

On Linux, `sha256sum -c SHA256SUMS` can replace each checksum command. Lake obtains the external dependencies at revisions in `lean/lake-manifest.json`. Their sources and licenses are listed in `lean/THIRD_PARTY.md`.

**Verification on 28 December 2026.** The extracted archive built with Lean 4.34.1 from a clean project build directory using cached external dependencies at the nine pinned revisions. The 311 library modules, structural checks, classification tests and worked examples passed. The transitive axiom audit covered 5,467 project and client declarations. Both classification theorems, necessity, realization, the discrete valuation theorem and the Dedekind criterion reported only `propext`, `Classical.choice` and `Quot.sound`.
