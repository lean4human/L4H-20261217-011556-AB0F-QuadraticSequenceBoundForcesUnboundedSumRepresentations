import Mathlib

def wishpool_target_prop : Prop :=
  ∀ a : ℕ → ℕ,
    StrictMono a →
    (∀ k : ℕ, 0 < a k) →
    (∃ C : ℝ, 0 < C ∧
      ∀ k : ℕ, (a k : ℝ) < C * ((k : ℝ) + 1) ^ 2) →
    let A := Set.range a
    ∀ B L : ℕ, ∃ n : ℕ, L ≤ n ∧
      B < Set.ncard {p : ℕ × ℕ | p.1 ∈ A ∧ p.2 ∈ A ∧ p.1 + p.2 = n}
