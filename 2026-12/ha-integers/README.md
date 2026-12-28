# A hereditarily atomic ring of algebraic integers without ACCP

[Manuscript](ha-integers.pdf) · [LaTeX](ha-integers.tex) · [Lean sources](lean-algebraic.tar.gz) · [Example using the theorems](Algebraic.lean) · [Checksums](SHA256SUMS)

In the full ring of integers of a suitable infinite algebraic extension of $\mathbb Q$, the number $7$ has at most two nonunit factors in any decomposition. Its square admits an infinite sequence of proper divisions. Every subring is nevertheless atomic. This answers [Question 10.2 of *A Hereditarily Atomic Domain without ACCP*](https://arxiv.org/pdf/2611.31549#page=21) affirmatively.

**Authorship.** OpenAI Codex developed the unconditional construction and formalized it in Lean. OpenAI Codex (GPT-6.3 Astra) wrote this research draft for Matthew Toeniskoetter, dated 28 December 2026. Separate AI agents reviewed the proofs. No human authorship or human verification is claimed.

## Reading guide

[Theorems 1.1 and 1.2](ha-integers.pdf#page=2) state the two main results. The diagram on [p. 4](ha-integers.pdf#page=4) describes the primes over the chosen factor of $7$. [Proposition 2.4](ha-integers.pdf#page=5) explains why the square works. Sections 3 and 4 show how to find factors in arbitrary subrings, even without a common global conductor. Sections 5–8 construct the tower. [Theorem 9.1](ha-integers.pdf#page=18) shows that adjoining any algebraic integer outside the field destroys hereditary atomicity.

## Guide from Lean to the paper

The entry point is `AlgebraicCounterexample.algebraic_counterexample`. The [example file](Algebraic.lean) expands the statement and derives transcendence degree zero. It is also included in the archive under `lean/examples/`. All modules below are in `lean/AlgebraicCounterexample/`.

| Lean module and declaration | Manuscript |
| --- | --- |
| `Counterexample.lean` · `algebraic_counterexample` | [Theorem 1.1](ha-integers.pdf#page=2). One field, its full ring of integers, both chains, the DVR localizations and the unique exceptional maximal ideal. |
| `Height.lean` · `HeightSplit.exists_prod` and `hereditary_of_height_split` | [Theorem 1.2](ha-integers.pdf#page=2) and [its application](ha-integers.pdf#page=8). A decomposition into factors of height one reduces atomicity to bounded lengths. |
| `LeafBound.lean` · `low_height_bounded` and `exists_late_cubic_profiles` | [Lemma 2.3 and §3.1](ha-integers.pdf#page=5). The class obstruction and divisors on arbitrarily late leaves. |
| `SquareChain.lean` · `chain_343` and `chain_49` | [Proposition 2.4](ha-integers.pdf#page=5). The disjoint blocks give powers of the same rational prime. |
| `ScheduledResidues.lean` · `scheduled_residues`, `SevenCapture.lean` · `seven_capture`, `UniformConductor.lean` · `exists_uniform_productOrder_conductor` | [Proposition 3.1](ha-integers.pdf#page=5). Residue recovery, equality at seven and individual local conductors. |
| `UnitCorrection.lean` · `exists_return_unit` and `exists_corrected_factor_pair`, `ScheduleCriterion.lean` · `split_of_schedule` | [§4](ha-integers.pdf#page=7). Correcting a divisor by one global unit. |
| `GuardedExtension.lean` · `guardedConstruction` | [§§5–7](ha-integers.pdf#page=9). Finite steps with prescribed norms, unit restrictions and ideal classes. |
| `RunOrders.lean` · `unit_orders_bounded` and `leaf_orders`, `RunResidues.lean` · `residue_schedule`, `RunReleases.lean` · `release_schedule` | [Theorem 2.1](ha-integers.pdf#page=4) and [§8](ha-integers.pdf#page=16). Maintaining the tests throughout a single tower. |
| `Assembly.lean` · `GuardedConstruction.fullExistence` | [Theorem 1.1](ha-integers.pdf#page=2). Combines the construction with the arithmetic and factorization criteria. |

**Scope.** The Lean proof is unconditional. Some finite polynomial choices differ, and the formal proof of the unit correction works with completions. The table points to the corresponding arguments without identifying every intermediate hypothesis. [Corollary 4.3](ha-integers.pdf#page=8) on lengths and chains and [Theorem 9.1](ha-integers.pdf#page=18) on proper extensions are additional paper deductions. No formal verification of these two results is claimed.

## Reproduction

Compile the paper with `tectonic ha-integers.tex`. The supplied PDF uses Tectonic 0.17.0 and has 19 pages.

The archive contains a standalone Lake package, including the dependency pins, examples, checks, licenses and third-party notices. It contains the proof sources directly and needs no separate checkout of the author's work. Use a clean directory, Git, Bash, Python 3.9 or later and [elan](https://lean-lang.org/install/).

```sh
shasum -a 256 -c SHA256SUMS
tar -xzf lean-algebraic.tar.gz
cd lean
python3 scripts/check_source.py .
export LEAN_NUM_THREADS=1
lake exe cache get
bash scripts/build-sequential.sh
bash scripts/check.sh
```

Run the source check before the first Lake command. Lake selects Lean 4.34.1 and obtains mathlib and the other external dependencies. The serial prebuild limits memory and may take several hours. The package includes Naganori Yamaguchi's class field theory library and the Frobenius theorem from `anthropics/fermats-last-theorem`. See `lean/THIRD_PARTY.md` for the exact sources and adaptations.

The underlying release candidate passed a build and transitive axiom audit in December 2026. The packaged copy preserves every Lean file and adapts two README files for local installation. Packaging checks covered the source inventory, all 3,396 modules, dependency pins, vendor hashes and archive contents. The full build and axiom audit were not repeated for this repack.
