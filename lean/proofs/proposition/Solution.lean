import Target

private theorem weightedSplitSum (n t : ℕ) :
    (∑ i : Fin t, ((n + i.val + 1 : ℕ) : ℚ) / 2 ^ (n + i.val + 1)) =
      ((n : ℚ) + 2) / 2 ^ n - ((n + t : ℕ) + (2 : ℚ)) / 2 ^ (n + t) := by
  let f (i : ℕ) : ℚ := ((n + i : ℕ) + (2 : ℚ)) / 2 ^ (n + i)
  have step (i : ℕ) : ((n + i + 1 : ℕ) : ℚ) / 2 ^ (n + i + 1) =
      -(f (i + 1) - f i) := by
    unfold f
    rw [← Nat.add_assoc n i 1]
    simp only [Nat.cast_add, Nat.cast_one, pow_succ]
    field_simp
    ring
  let term (i : ℕ) : ℚ := ((n + i + 1 : ℕ) : ℚ) / 2 ^ (n + i + 1)
  change (∑ i : Fin t, term i.val) = _
  rw [Fin.sum_univ_eq_sum_range]
  simp_rw [term, step]
  rw [Finset.sum_neg_distrib, Finset.sum_range_sub, neg_sub]
  simp [f]

theorem wishpool_solution : wishpool_target_prop := by
  apply Set.infinite_of_forall_exists_gt
  intro bound
  let t := bound + 2
  let n := 2 ^ (t + 1) - t - 2
  have growth : t + 1 ≤ 2 ^ t := Nat.lt_two_pow_self
  have hn : n + t + 2 = 2 ^ (t + 1) := by
    rw [pow_succ]
    dsimp [n]
    rw [pow_succ]
    omega
  have beyond : bound < n := by
    rw [pow_succ] at hn
    dsimp [t] at hn ⊢ growth
    omega
  refine ⟨n, ⟨by omega, t, by dsimp [t]; omega, (fun i => n + i.val + 1), ?_, ?_, ?_⟩, beyond⟩
  · intro i j h
    apply Fin.ext
    change n + i.val + 1 = n + j.val + 1 at h
    omega
  · intro i
    exact Nat.succ_le_succ (Nat.zero_le _)
  · rw [weightedSplitSum]
    have endpoint : (↑(n + t) : ℚ) + 2 = (2 : ℚ) ^ (t + 1) := by exact_mod_cast hn
    rw [endpoint, pow_add (2 : ℚ) n t, pow_succ (2 : ℚ) t]
    field_simp
    ring
