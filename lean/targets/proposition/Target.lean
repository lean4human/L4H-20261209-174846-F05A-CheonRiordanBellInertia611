import Mathlib

/-- Bell-type Riordan adjacency from Definition 2.2 and equation (2).
The index `i : Fin n` represents the paper's vertex `i.val + 1`. -/
noncomputable def riordanBellAdjacency (n : ℕ) (g : PowerSeries ℤ) : Matrix (Fin n) (Fin n) ℝ :=
  fun i j =>
    if j.val < i.val then
      ((PowerSeries.coeff (i.val - 1) (g * (PowerSeries.X * g) ^ j.val) % 2 : ℤ) : ℝ)
    else if i.val < j.val then
      ((PowerSeries.coeff (j.val - 1) (g * (PowerSeries.X * g) ^ i.val) % 2 : ℤ) : ℝ)
    else 0

theorem riordanBellAdjacency_isHermitian (n : ℕ) (g : PowerSeries ℤ) :
    (riordanBellAdjacency n g).IsHermitian := by
  ext i j
  simp only [Matrix.conjTranspose_apply, star_trivial, riordanBellAdjacency]
  split_ifs <;> first | rfl | omega

/-- Cheon–Jung–Kitaev–Mojallal, arXiv:1801.07021v1, Problem 6.11.
The indexed Hermitian spectrum retains algebraic multiplicity. -/
noncomputable def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 1 ≤ n → ∀ (g : PowerSeries ℤ),
    (Finset.univ.filter fun i =>
      0 < (riordanBellAdjacency_isHermitian n g).eigenvalues i).card ≤
    (Finset.univ.filter fun i =>
      (riordanBellAdjacency_isHermitian n g).eigenvalues i < 0).card
