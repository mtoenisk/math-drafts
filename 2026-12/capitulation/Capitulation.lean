import CIE.Complete

/-!
# Capitulation over totally real fields by rational cyclic extensions

The public theorems of the paper, applied without construction hypotheses.
Use the copy at examples/Capitulation.lean in the extracted Lean package.
The class groups here use multiplicative notation.
-/

open CIE NumberField

-- Theorem 1.1. The line is fixed before the subfield varies.
example (p : ℕ) (hp : p.Prime) (ho : Odd p)
    (K : FieldInClosure) [NumberField K] [IsTotallyReal K] [IsGalois ℚ K]
    (D : Finset ℕ) (hD : Admissible p K D) (x : ClassGroup (𝓞 K)) (hx : x ^ p = 1) :
    ∃ L, EligibleLine p K D L ∧ ∀ (k : FieldInClosure) [NumberField k] (h : k ≤ K),
      ∀ y : ClassGroup (𝓞 k), j k L y = 1 ↔
        ∃ z ∈ cyclicSpan K x, classNormAlong h z = y :=
  CIE.sharp p hp ho K D hD x hx

-- Theorem 1.2. The lower bound applies throughout the rational tower.
example (p : ℕ) (hp : p.Prime) (ho : Odd p)
    (K : FieldInClosure) [NumberField K] [IsTotallyReal K] [IsGalois ℚ K]
    (x : ClassGroup (𝓞 K)) (e : ℕ) (hx : orderOf x = p ^ e) :
    IsLeast (killingDegrees p K x) (p ^ e) :=
  CIE.minimumDegree p hp ho K x e hx

-- The minimum is attained with exactly e lines and disjoint supports.
example (p : ℕ) (hp : p.Prime) (ho : Odd p)
    (K : FieldInClosure) [NumberField K] [IsTotallyReal K] [IsGalois ℚ K]
    (D : Finset ℕ) (hD : Admissible p K D) (x : ClassGroup (𝓞 K)) (e : ℕ)
    (hx : orderOf x = p ^ e) :
    ∃ s : Finset FieldInClosure, EligibleFamily p K D s ∧ s.card = e ∧
      j K (sSup ↑s) x = 1 ∧ IntermediateField.relfinrank K (K ⊔ sSup ↑s) = p ^ e :=
  CIE.optimalDegree hp ho K D hD x e hx

-- Theorem 1.3. One finite compositum for all classes at the chosen stage.
example (p : ℕ) (hp : p.Prime) (ho : Odd p)
    (B : FieldInClosure) [NumberField B] [IsTotallyReal B]
    (B' : FieldInClosure) [NumberField B'] (h : B ≤ B') (ht : B' ≤ B ⊔ tower p) :
    ∃ s : Finset FieldInClosure, (∀ L ∈ s, Line p L) ∧
      ∀ x : ClassGroup (𝓞 B'), j B' (sSup ↑s) x = 1 ↔ primary p x :=
  CIE.everyStage p hp ho B B' h ht

-- Theorem 1.3. The infinite field uses the Picard group.
example (p : ℕ) (hp : p.Prime) (ho : Odd p)
    (B : FieldInClosure) [NumberField B] [IsTotallyReal B]
    (x : CommRing.Pic (𝓞 ↥(B ⊔ tower p))) (hx : primary p x) : x = 1 :=
  CIE.vanishing p hp ho B x hx

#print axioms CIE.goal
