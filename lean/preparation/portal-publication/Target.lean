import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 < n →
    ∃ e : Fin (n + 1) ≃ Fin (n + 1),
      ∀ i : Fin (n + 1),
        ∃ p : ℕ, Nat.Prime p ∧ Nat.Prime (2 * p + 1) ∧
          p + 1 = 6 * ((e i : ℕ) + (e (finRotate (n + 1) i) : ℕ))
