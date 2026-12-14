import Mathlib

open scoped BigOperators

def erdos261FiniteSplit (n : ℕ) : Prop :=
  ∃ t : ℕ, 2 ≤ t ∧ ∃ a : Fin t → ℕ,
    Function.Injective a ∧ (∀ k, 1 ≤ a k) ∧
      (n : ℚ) / (2 : ℚ)^n = ∑ k : Fin t, (a k : ℚ) / (2 : ℚ)^(a k)

def wishpool_target_prop : Prop :=
  {n : ℕ | 0 < n ∧ erdos261FiniteSplit n}.Infinite
