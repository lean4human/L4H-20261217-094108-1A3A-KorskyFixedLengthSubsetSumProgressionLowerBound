import Mathlib

/-- The ordinary subset sums of `A`, including the sum of the empty subset. -/
def erdosSarkozySubsetSums (A : Finset ℕ) : Set ℕ :=
  {s | ∃ B : Finset ℕ, B ⊆ A ∧ B.sum id = s}

/-- No increasing arithmetic progression of `k` terms lies in the subset sums. -/
def erdosSarkozySubsetSumsAPFree (k : ℕ) (A : Finset ℕ) : Prop :=
  ∀ x d : ℕ, 0 < d →
    ¬ (∀ i : ℕ, i < k → x + i * d ∈ erdosSarkozySubsetSums A)

/-- The least upper endpoint allowing `n` distinct positive generators. -/
noncomputable def erdosSarkozyAPThreshold (k n : ℕ) : ℕ :=
  sInf {N : ℕ | ∃ A : Finset ℕ,
    A.card = n ∧ A ⊆ Finset.Icc 1 N ∧ erdosSarkozySubsetSumsAPFree k A}

/-- Samuel Korsky, arXiv:2606.24139v1, Theorem 1.2, inequality (1.6). -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 4 ≤ k →
    let d : ℝ := ((k : ℝ) - 1) / ((k : ℝ) - 2)
    let exponent : ℝ := Real.log d / Real.log 2
    ∃ c : ℝ, 0 < c ∧ ∃ n₀ : ℕ, 0 < n₀ ∧
      ∀ n : ℕ, n₀ ≤ n →
        c * d ^ n * Real.rpow (n : ℝ) (-exponent) ≤ (erdosSarkozyAPThreshold k n : ℝ)
