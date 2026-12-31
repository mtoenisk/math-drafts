import HereditaryAtomicity.Semilocal

/-!
# Hereditary atomicity in semilocal domains and intermediate rings

These statements use the sources in lean-semilocal.tar.gz.
WfDvdMonoid expresses ACCP, with divisibility computed in the indicated ring.
Theorem D has not been formalized.
-/

open Factorization HereditaryAtomicity.Semilocal
open HereditaryAtomicity.DVRBase (sourceMaximalStalk)

section Semilocal

variable {R : Type*} [CommRing R] [IsDomain R] [Finite (MaximalSpectrum R)]

-- Theorem A. The hereditary properties quantify over all unital subrings.
example : IsHereditarilyAtomic R ↔ IsHereditarilyACCP R :=
  hereditary_iff

example (hR : IsHereditarilyAtomic R) (M : MaximalSpectrum R) :
    WfDvdMonoid (Localization.AtPrime M.asIdeal) :=
  localization_accp hR M

example (M : MaximalSpectrum R) (h : ¬ WfDvdMonoid (Localization.AtPrime M.asIdeal)) :
    ∃ S : Subring R, ¬ IsAtomicDomain S :=
  witness_of_localization_failure M h

end Semilocal

section Relative

attribute [local instance] FractionRing.liftAlgebra
variable {D : Type*} [CommRing D] [IsDomain D]

-- Theorem B. Only the base A is assumed semilocal and Noetherian.
example (A : Subring D) [IsNoetherianRing A] [Finite (MaximalSpectrum A)]
    [Ring.KrullDimLE 1 A] (halg : Algebra.IsAlgebraic (FractionRing A) (FractionRing D)) :
    ((∀ B : Subring D, A ≤ B → IsAtomicDomain B) ↔
      (∀ B : Subring D, A ≤ B → WfDvdMonoid B)) ∧
    ((∀ B : Subring D, A ≤ B → IsAtomicDomain B) →
      ∀ B : Subring D, A ≤ B → ∀ M : MaximalSpectrum B,
        WfDvdMonoid (Localization.AtPrime M.asIdeal)) :=
  intermediate_rings A halg

-- The prescribed DVR consequence applies even when D is nonlocal.
example (O : Subring D) [IsDiscreteValuationRing O]
    (halg : Algebra.IsAlgebraic (FractionRing O) (FractionRing D))
    (h : ¬ WfDvdMonoid D) :
    ∃ S : Subring D, O ≤ S ∧ ¬ IsAtomicDomain S :=
  containing_dvr O halg h

end Relative

-- Theorem C. The common support U may be infinite. The witness contains D ∩ O.
example {K : Type*} [Field K] (D O : Subring K) [IsFractionRing D K]
    [IsDiscreteValuationRing O] [Algebra.IsAlgebraic O K]
    (U : Set (MaximalSpectrum D)) (hU : U.Nonempty)
    (hO : ∀ M ∈ U, O ≤ sourceMaximalStalk D M)
    (π : O) (hπ : Irreducible π) (hD : (π : K) ∈ D)
    (hUπ : ∀ M ∈ U, (⟨π, hD⟩ : D) ∈ M.asIdeal)
    (x t : ℕ → D) (hx : ∀ n, x n ≠ 0)
    (hstep : ∀ n, x n = x (n + 1) * t n)
    (hsupp : ∀ n (M : MaximalSpectrum D), t n ∈ M.asIdeal ↔ M ∈ U) :
    ∃ S : Subring K, S ≤ D ∧ D ⊓ O ≤ S ∧ ¬ IsAtomicDomain S :=
  common_support D O U hU hO π hπ hD hUπ x t hx hstep hsupp

-- Corollary 3.2. The first conclusion only needs the support of the first generator.
example {R : Type*} [CommRing R] [IsDomain R] (p : ℕ) [Fact p.Prime] [CharP R p]
    (htr : letI := ZMod.algebra (FractionRing R) p
           Algebra.trdeg (ZMod p) (FractionRing R) = 1)
    (hHA : IsHereditarilyAtomic R) :
    (∀ x t : ℕ → R, (∀ i, x i ≠ 0) → (∀ i, ¬ IsUnit (t i)) →
      (∀ i, x i = x (i+1) * t i) →
        Set.Infinite {M : MaximalSpectrum R | x 0 ∈ M.asIdeal}) ∧
    ((∀ a : R, a ≠ 0 → Set.Finite {M : MaximalSpectrum R | a ∈ M.asIdeal}) →
      WfDvdMonoid R) :=
  finite_character p htr hHA

section PolynomialExample

open Polynomial HereditaryAtomicity.Semilocal.Example
attribute [local instance] FractionRing.liftAlgebra FractionRing.isScalarTower_liftAlgebra
variable {A : Type*} [CommRing A] [IsDomain A]

-- Example 9.1. For h = aX - 1, D a is A + hA[X] and M a p is p + hA[X].
example [IsNoetherianRing A] [Ring.KrullDimLE 1 A]
    {p : Ideal A} [p.IsMaximal] {a : A} (ha : a ≠ 0) (hap : a ∈ p) :
    (∀ B : Subalgebra A (Polynomial A), IsBFDomain B ∧
      ∀ f : B, IsUnit f ↔ ∃ b : A, IsUnit b ∧ C b = f.val) ∧
    (M a p).IsMaximal ∧ ¬ IsAtomicDomain (Localization.AtPrime (M a p)) ∧
    Algebra.trdeg (FractionRing A) (FractionRing (D a)) = 1 :=
  polynomial_example ha hap

example [IsDiscreteValuationRing A] {a : A} (ha : Irreducible a) :
    IsIntegrallyClosed (D a) ∧
    ValuationRing (Localization.AtPrime (M a (IsLocalRing.maximalIdeal A))) ∧
    ringKrullDim (Localization.AtPrime (M a (IsLocalRing.maximalIdeal A))) = 2 :=
  polynomial_example_dvr ha

end PolynomialExample

-- Remark 9.2. A transcendental fraction field extension gives unit reflection.
attribute [local instance] FractionRing.liftAlgebra in
example {D : Type*} [CommRing D] [IsDomain D] (A : Subring D) (hA : ¬ IsField A)
    (ha : ∀ S : Subring D, A ≤ S → IsAtomicDomain S)
    (ht : Algebra.Transcendental (FractionRing A) (FractionRing D))
    (B : Subring D) (hAB : A ≤ B) (x : B) : IsUnit (x : D) ↔ IsUnit x :=
  relative_isUnit_iff A hA ha ht B hAB x
