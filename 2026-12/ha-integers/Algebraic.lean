import AlgebraicCounterexample
import Mathlib.RingTheory.AlgebraicIndependent.Transcendental

/-! # A full ring of integers that is hereditarily atomic and fails ACCP -/

open AlgebraicCounterexample

example : Existence := existence
example : Goal := goal
example : FullExistence := fullExistence

/-- The algebraic extension is the fraction field, so the domain has
absolute transcendence degree zero. -/
example :
    ∃ (K : Type) (_ : Field K) (_ : CharZero K) (_ : Algebra ℚ K),
      Algebra.trdeg ℚ K = 0 ∧ IsFractionRing (integralClosure ℤ K) K ∧
      AtomicAlmostDedekind.IsAlmostDedekindDomain (integralClosure ℤ K) ∧
      Factorization.IsHereditarilyAtomic (integralClosure ℤ K) ∧
      ¬ WfDvdMonoid (integralClosure ℤ K) := by
  obtain ⟨K, k, hc, a, ha, hf, hD, hA, hfail⟩ := existence
  exact ⟨K, k, hc, a, trdeg_eq_zero_iff.mpr ha, hf, hD, hA, hfail⟩

/-- The strengthened statement prescribes the first generator of the chain. -/
example :
    ∃ (K : Type) (_ : Field K) (_ : CharZero K) (_ : Algebra ℚ K),
      Algebra.IsAlgebraic ℚ K ∧
      AtomicAlmostDedekind.IsAlmostDedekindDomain (integralClosure ℤ K) ∧
      Factorization.IsHereditarilyAtomic (integralClosure ℤ K) ∧
      ¬ WfDvdMonoid (integralClosure ℤ K) ∧
      ∃ f : ℕ → integralClosure ℤ K, f 0 = 49 ∧ (∀ n, f n ≠ 0) ∧
        StrictMono (fun n => Ideal.span ({f n} : Set (integralClosure ℤ K))) :=
  goal

open AtomicAlmostDedekind in
open scoped nonZeroDivisors in
/-- Both chains and the exceptional maximal ideal belong to one ring.
The irreducible factors and the unit relating their product to the given
element all lie in the chosen subring. Ideal invertibility is
computed in the fractional ideals of the full ring. -/
example :
    ∃ (K : Type) (_ : Field K) (_ : CharZero K) (_ : Algebra ℚ K),
      Algebra.IsAlgebraic ℚ K ∧
      IsFractionRing (integralClosure ℤ K) K ∧
      ∃ h : ∀ (M : Ideal (integralClosure ℤ K)) [M.IsMaximal],
          IsDiscreteValuationRing (Localization.AtPrime M),
        (∀ S : Subring (integralClosure ℤ K), ∀ x : S, x ≠ 0 →
          ∃ s : Multiset S, (∀ a ∈ s, Irreducible a) ∧ Associated s.prod x) ∧
        ¬ WfDvdMonoid (integralClosure ℤ K) ∧
        (∃ f : ℕ → integralClosure ℤ K, f 0 = 343 ∧ (∀ n, f n ≠ 0) ∧
          StrictMono (fun n => Ideal.span ({f n} : Set (integralClosure ℤ K)))) ∧
        (∃ g : ℕ → integralClosure ℤ K, g 0 = 49 ∧ (∀ n, g n ≠ 0) ∧
          StrictMono (fun n => Ideal.span ({g n} : Set (integralClosure ℤ K)))) ∧
        ∃ E : MaximalSpectrum (integralClosure ℤ K),
          (∀ M : MaximalSpectrum (integralClosure ℤ K),
            ¬ IsUnit (M.asIdeal : FractionalIdeal (integralClosure ℤ K)⁰
              (FractionRing (integralClosure ℤ K))) ↔ M = E) ∧
          Nonempty (((integralClosure ℤ K) ⧸ E.asIdeal) ≃+* ZMod 7) ∧
          maximalOrder h E 7 = 1 :=
  algebraic_counterexample
