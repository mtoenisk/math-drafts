import PicardClassification

/-! # Picard groups of atomic Prüfer domains

The examples use the Picard group of the ring itself. We write its operation
additively for the classification and multiplicatively for the ideal criteria.
-/

open PicardClassification UnconditionalCounterexample
open scoped nonZeroDivisors

universe u v

/-- Countability and infinitely many doubles characterize the possible groups. -/
example (G : Type u) [AddCommGroup G] :
    (Countable G ∧ (Set.range fun g : G => (2 : ℕ) • g).Infinite) ↔
      HasHereditarilyAtomicPruferRealization.{u,v} G :=
  (classification.{u,v} G).1

/-- A prescribed group can already be realized over the integer-valued polynomials. -/
example (G : Type u) [AddCommGroup G] [Countable G]
    (h : (Set.range fun g : G => (2 : ℕ) • g).Infinite) :
    HasSPOverringRealization G :=
  (classification.{u,0} G).2.mp ⟨inferInstance, h⟩

/-- The countable variant assumes atomicity and failure of Dedekindness. -/
example (G : Type u) [AddCommGroup G] [Countable G] :
    (Set.range fun g : G => (2 : ℕ) • g).Infinite ↔
      HasAtomicNonDedekindRealization.{u,v} G :=
  (classification_countable.{u,v} G).2

variable {R : Type*} [CommRing R] [IsDomain R]

/-- Bounded Picard exponent forces discrete valuation localizations. -/
example (hP : ExponentTwo.IsPruferDomain R) (hat : Factorization.IsAtomicDomain R)
    (hnf : ¬ IsField R) (h : ℕ) (hh : 0 < h)
    (hexp : ∀ c : CommRing.Pic R, c ^ h = 1) :
    IsAlmostDedekindDomain R := by
  obtain ⟨hD, _⟩ := PruferAtomStalks.dvr_and_atom_orders hP hnf hat
    (fun _ _ => ⟨h, hh, fun c _ => hexp c⟩)
  exact hD

/-- Finiteness of the image of doubling suffices for Dedekindness. -/
example (hP : ∀ I : Ideal R, I.FG → I ≠ ⊥ →
      IsUnit (I : FractionalIdeal R⁰ (FractionRing R)))
    (hat : Factorization.IsAtomicDomain R)
    (hfin : (Set.range (fun c : CommRing.Pic R => c ^ 2)).Finite) :
    IsDedekindDomain R :=
  PruferFiniteDoubles.dedekind_of_atomic_prufer_finite_doubles hP hat hfin
