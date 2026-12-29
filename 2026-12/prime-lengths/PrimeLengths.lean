import UnconditionalCounterexample.Hierarchy.PrescribedWitnesses

/-!
# Prescribed factorizations of rational primes in almost Dedekind domains

This client applies the one-prime construction in the published Lean library.
Row i requests length m i + 2, so the same length may occur repeatedly.
The embedding gives distinct factorizations. Surjectivity, simultaneous
prescriptions at all primes and the assertions about powers are outside its scope.
-/

namespace PrimeLengths

open UnconditionalCounterexample Factorization
open UnconditionalCounterexample.Hierarchy
open UnconditionalCounterexample.Hierarchy.Prescribed

/-- One prime and a countably infinite list of lengths. Each factorization is
a multiset of associate classes of atoms. The ring satisfies ACCP. -/
theorem onePrime (p : ℕ) (hp : p.Prime) (m : ℕ → ℕ) :
    ∃ R : Subring (RatFunc ℚ), intZInK ≤ R ∧ IsFractionRing R (RatFunc ℚ) ∧
      IsAlmostDedekindDomain R ∧ WfDvdMonoid R ∧ ¬ IsFFDomain R ∧
      ∃ z : ℕ ↪ ↥(atomicFactorizationClasses (p : R)), ∀ i, (z i).val.card = m i + 2 := by
  let G := generators m ⟨p, hp⟩
  refine ⟨G.domain, intZ_le_ring _ _ G.poles, ring_fractionRing _ _ G.poles,
    ring_isAlmostDedekind _ _ G.poles, G.domain_accp, G.not_isFFDomain, ?_⟩
  refine ⟨⟨fun i => ⟨G.rowClasses i, G.rowClasses_mem i⟩, ?_⟩, G.rowClasses_card⟩
  exact fun _ _ h => G.rowClasses_injective (congrArg Subtype.val h)

/-- In the binary example, 2 has infinitely many length-two factorizations. -/
theorem binaryAtTwo :
    intZInK ≤ binaryRing ∧ IsAlmostDedekindDomain binaryRing ∧
    IsBFDomain binaryRing ∧ ¬ IsFFDomain binaryRing ∧
    {z ∈ atomicFactorizationClasses (2 : binaryRing) | z.card = 2}.Infinite :=
  ⟨binaryWitness.1.1, binaryWitness.1.2.1, binaryWitness.1.2.2,
    binaryWitness.2, binary_two_factorizations⟩

/-- In the growing example, 2 has a factorization of each length at least two. -/
theorem allLengthsAtTwo :
    intZInK ≤ unboundedRing ∧ IsAlmostDedekindDomain unboundedRing ∧
    WfDvdMonoid unboundedRing ∧ ¬ IsBFDomain unboundedRing ∧
    ∀ n : ℕ, n + 2 ∈ factorizationLengths (2 : unboundedRing) :=
  ⟨unboundedWitness.1.1, unboundedWitness.1.2.1, unboundedWitness.1.2.2,
    unboundedWitness.2, unbounded_two_lengths⟩

#print axioms onePrime
#print axioms binaryAtTwo
#print axioms allLengthsAtTwo

end PrimeLengths
