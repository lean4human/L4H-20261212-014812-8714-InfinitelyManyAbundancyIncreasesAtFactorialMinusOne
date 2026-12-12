import Mathlib

def wishpool_target_prop : Prop :=
  let h : ℕ → ℝ := fun m =>
    Finset.sum (Nat.divisors m) (fun d => (d : ℝ)) / (m : ℝ)
  ∀ N : ℕ, ∃ n : ℕ, N ≤ n ∧ 2 ≤ n ∧
    h (Nat.factorial n - 1) < h (Nat.factorial (n + 1) - 1)
