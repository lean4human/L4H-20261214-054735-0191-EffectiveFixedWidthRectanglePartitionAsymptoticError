import Mathlib

def wishpool_target_prop : Prop :=
  let tileCount : ℕ → ℕ → ℕ := fun m n =>
    Set.ncard {pieces : Multiset (ℕ × ℕ) |
      ∃ (k : ℕ) (sides : Fin k → ℕ × ℕ) (origin : Fin k → ℝ × ℝ),
        let contains := fun (i : Fin k) (x y : ℝ) =>
          (origin i).1 ≤ x ∧ x < (origin i).1 + ((sides i).1 : ℝ) ∧
          (origin i).2 ≤ y ∧ y < (origin i).2 + ((sides i).2 : ℝ)
        (↑(List.ofFn fun i =>
          (min (sides i).1 (sides i).2, max (sides i).1 (sides i).2)) :
          Multiset (ℕ × ℕ)) = pieces ∧
        (∀ i : Fin k,
          0 < (sides i).1 ∧ 0 < (sides i).2 ∧
          0 ≤ (origin i).1 ∧ 0 ≤ (origin i).2 ∧
          (origin i).1 + ((sides i).1 : ℝ) ≤ (m : ℝ) ∧
          (origin i).2 + ((sides i).2 : ℝ) ≤ (n : ℝ)) ∧
        (∀ x y : ℝ, 0 ≤ x → x < (m : ℝ) → 0 ≤ y → y < (n : ℝ) →
          ∃! i : Fin k, contains i x y) }
  ∀ m : ℕ, 1 ≤ m →
    let cutoff : ℕ := 2 ^ (1024 * (m + 1) ^ 4)
    ∀ n : ℕ, cutoff ≤ n →
      let harmonic : ℝ := (Finset.range m).sum fun a => 1 / ((a : ℝ) + 1)
      let area : ℝ := (m : ℝ) * (n : ℝ)
      let A : ℝ := Real.pi ^ 2 * harmonic / 6
      let B : ℝ := (m : ℝ) ^ 2 / 2
      let C : ℝ := Real.rpow (Nat.factorial m : ℝ) ((m : ℝ) - 1 / 2) /
        Real.rpow (2 * Real.pi) ((m : ℝ) / 2)
      let t : ℝ := Real.sqrt (A / area)
      let leading : ℝ := C / (2 * Real.sqrt (Real.pi * A)) *
        Real.rpow t (B + 3 / 2) * Real.exp (2 * A / t)
      let D : ℝ := -((m : ℝ) * ((m : ℝ) + 1) *
        (3 * (m : ℝ) ^ 2 - (m : ℝ) - 1)) / 48
      let c₁ : ℝ := D - (2 * B + 1) * (2 * B + 3) / (16 * A)
      |(tileCount m n : ℝ) / leading - 1 - c₁ * t| ≤ (cutoff : ℝ) * t ^ 2
