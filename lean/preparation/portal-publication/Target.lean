import Mathlib

open scoped Matrix

/-- The matrix of the letter `T^x S` in (3.18) and (6.1). -/
def Pascadi.returnStep {c : ℕ} (x : ZMod c) : Matrix.SpecialLinearGroup (Fin 2) (ZMod c) :=
  ⟨!![x, -1; 1, 0], by simp [Matrix.det_fin_two]⟩

/-- Zero-based positions alternate the two coefficients beginning with `a₁`. -/
def Pascadi.eightReturnWord {c : ℕ} (a₁ a₂ : (ZMod c)ˣ) (h : Fin 8 → ℤ) :
    Matrix.SpecialLinearGroup (Fin 2) (ZMod c) :=
  (List.ofFn fun i : Fin 8 =>
    Pascadi.returnStep ((if i.val % 2 = 0 then (a₁ : ZMod c) else (a₂ : ZMod c)) *
      (h i : ZMod c))).prod

/-- Count ordered integer tuples in the two inclusive signed intervals, using
the quotient of `SL₂(ZMod c)` by its full center as in (3.15). -/
noncomputable def Pascadi.eightReturnCount {c : ℕ} (a₁ a₂ : (ZMod c)ˣ)
    (H₁ H₂ : ℝ) : ℕ := by
  classical
  let box := Fintype.piFinset fun i : Fin 8 =>
    let height := if i.val % 2 = 0 then H₁ else H₂
    Finset.Icc (-⌊height⌋ : ℤ) ⌊height⌋
  let project := QuotientGroup.mk' (Subgroup.center (Matrix.SpecialLinearGroup (Fin 2) (ZMod c)))
  exact (box.filter fun h => project (Pascadi.eightReturnWord a₁ a₂ h) = 1).card

/-- Conjecture 6.1 with eight letters. The bound is uniform after fixing the
positive exponent loss `ε` and the fixed upper ratio `B`. -/
def wishpool_target_prop : Prop :=
  ∀ (B ε : ℝ), 1 ≤ B → 0 < ε →
    ∃ C : ℝ, 0 < C ∧
      ∀ (c : ℕ), 0 < c → ∀ (a₁ a₂ : (ZMod c)ˣ) (H₁ H₂ : ℝ),
        1 ≤ H₁ → H₁ ≤ H₂ → H₂ ≤ B * (c : ℝ) →
        (Pascadi.eightReturnCount a₁ a₂ H₁ H₂ : ℝ) ≤
          C * (c : ℝ) ^ ε * (H₂ ^ (3 : ℕ) +
            (H₁ * H₂) ^ (4 : ℕ) / (c : ℝ) ^ (3 : ℕ))

/-- The prime-modulus, equal-height case associated with the balanced Type II
application in §2.5 and the unit coefficients in (7.1). -/
def Pascadi.primeBalancedEightReturnBound : Prop :=
  ∀ (B ε : ℝ), 1 ≤ B → 0 < ε →
    ∃ C : ℝ, 0 < C ∧
      ∀ (p : ℕ), p.Prime → ∀ (a₁ a₂ : (ZMod p)ˣ) (H : ℝ),
        1 ≤ H → H ≤ B * (p : ℝ) →
        (Pascadi.eightReturnCount a₁ a₂ H H : ℝ) ≤
          C * (p : ℝ) ^ ε * (H ^ (3 : ℕ) + H ^ (8 : ℕ) / (p : ℝ) ^ (3 : ℕ))
