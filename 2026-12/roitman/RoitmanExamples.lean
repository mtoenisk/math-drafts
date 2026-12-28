import Roitman

/-! # Two counterexamples to the polynomial conjectures

The first example uses one local domain to witness both failures.
The final examples give the normal strengthening of the first failure.
-/

open Factorization Polynomial

example (p : ℕ) (hp : p = 0 ∨ Nat.Prime p) :
    ∃ (D : Type) (_ : CommRing D) (_ : IsDomain D),
      CharP D p ∧ Countable D ∧ IsLocalRing D ∧
      IsAtomicDomain D[X] ∧ ¬ IsAtomicDomain (Polynomial (Polynomial D)) ∧
      ∃ I : Ideal D, I ≠ ⊥ ∧ I.FG ∧
        ∀ f : D[X], f.contentIdeal = I →
          ∃ g k : D[X], f = g * k ∧ 0 < g.natDegree ∧ 0 < k.natDegree := by
  obtain ⟨D, K, _, _, _, _, _, hc, hcount, hlocal, _, _, x, y, t, tx, ty, s, h⟩ :=
    Roitman.roitman_full p hp
  refine ⟨D, _, inferInstance, hc, hcount, hlocal, h.atomic, h.not_atomic,
    Ideal.span {t, tx, ty}, ?_, ?_, ?_⟩
  · exact fun hz => h.t_ne (Ideal.span_eq_bot.mp hz t (by simp))
  · exact Submodule.fg_span (((Set.finite_singleton ty).insert tx).insert t)
  · exact (h.scalar_quotient 1 (Ideal.span {t, tx, ty}) one_ne_zero (by simp)).1

example : Roitman.Normal.Goal := Roitman.Normal.roitman_counterexample

example : Roitman.Normal.Counterexample 0 :=
  Roitman.Normal.roitman_counterexample 0 (Or.inl rfl)

example (p : ℕ) (hp : p.Prime) : Roitman.Normal.Counterexample p :=
  Roitman.Normal.roitman_counterexample p (Or.inr hp)
