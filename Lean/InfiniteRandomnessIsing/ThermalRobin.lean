import Mathlib

namespace InfiniteRandomnessIsing

/-!
# Thermal Correlation Lengths, Robin Eigenvalues, and Reflected-Walk Regulators

This module formalizes the exact algebraic, differential, and discrete-regulator
identities of Theorem B (Section 4).
-/

/-- The typical thermal rate limit `c(α, σ) = α / (exp(2α/σ²) - 1)` is strictly positive
for all nonzero `α` and `σ > 0`. -/
theorem thermal_typical_rate_pos {α σ : ℝ} (hα : α ≠ 0) (hσ : 0 < σ) :
    0 < α / (Real.exp (2 * α / σ ^ 2) - 1) := by
  rcases lt_or_gt_of_ne hα with hneg | hpos
  · have harg : 2 * α / σ ^ 2 < 0 := div_neg_of_neg_of_pos (by linarith) (by positivity)
    have hexp : Real.exp (2 * α / σ ^ 2) < 1 := Real.exp_lt_one_iff.mpr harg
    exact div_pos_of_neg_of_neg hneg (by linarith)
  · have harg : 0 < 2 * α / σ ^ 2 := div_pos (by linarith) (by positivity)
    have hexp : 1 < Real.exp (2 * α / σ ^ 2) := Real.one_lt_exp_iff.mpr harg
    exact div_pos hpos (by linarith)

/-- Exact critical limit `lim_{α → 0} α / (exp(2α/σ²) - 1) = σ² / 2` (Theorem 4.1). -/
theorem thermal_typical_rate_critical {σ : ℝ} (hσ : 0 < σ) :
    Filter.Tendsto (fun α : ℝ => α / (Real.exp (2 * α / σ ^ 2) - 1))
      (nhdsWithin 0 {(0 : ℝ)}ᶜ) (nhds (σ ^ 2 / 2)) := by
  have hderiv : HasDerivAt (fun α : ℝ => Real.exp (2 * α / σ ^ 2)) (2 / σ ^ 2) 0 := by
    have hlin : HasDerivAt (fun α : ℝ => (2 / σ ^ 2) * α) (2 / σ ^ 2) 0 := by
      simpa using (hasDerivAt_id (0 : ℝ)).const_mul (2 / σ ^ 2)
    have hexp := hlin.exp
    have hfun : (fun α : ℝ => Real.exp ((2 / σ ^ 2) * α)) =
        (fun α : ℝ => Real.exp (2 * α / σ ^ 2)) := by
      ext α; congr 1; ring
    simpa [hfun] using hexp
  have hslope : Filter.Tendsto
      (fun α : ℝ => (Real.exp (2 * α / σ ^ 2) - 1) / α)
      (nhdsWithin 0 {(0 : ℝ)}ᶜ) (nhds (2 / σ ^ 2)) := by
    have h := hasDerivAt_iff_tendsto_slope.mp hderiv
    refine h.congr fun α => ?_
    simp [slope_def_field, Real.exp_zero]
  have hinv := hslope.inv₀ (by positivity : (2 / σ ^ 2 : ℝ) ≠ 0)
  have htarget : (2 / σ ^ 2)⁻¹ = σ ^ 2 / 2 := by
    field_simp [ne_of_gt hσ]
  rw [htarget] at hinv
  refine hinv.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with α _
  rw [inv_div]

/-- At criticality (`α = 0`), the cosine eigenfunction `f(x) = cos(k x)` satisfies
`-(σ²/2) f''(x) = (σ² k² / 2) f(x)`, the Neumann condition `f'(0) = 0`, and the
Robin boundary condition `f'(1) + (k tan k) f(1) = 0`. -/
theorem robin_cosine_eigenfunction (σ k x : ℝ) (hcos : Real.cos k ≠ 0) :
    deriv (fun t => Real.cos (k * t)) 0 = 0 ∧
    deriv (fun t => Real.cos (k * t)) 1 + (k * Real.tan k) * Real.cos (k * 1) = 0 ∧
    -(σ ^ 2 / 2) * deriv (deriv (fun t => Real.cos (k * t))) x =
      (σ ^ 2 * k ^ 2 / 2) * Real.cos (k * x) := by
  have hd1 : ∀ t : ℝ, HasDerivAt (fun s => Real.cos (k * s)) (-k * Real.sin (k * t)) t := by
    intro t
    have h1 : HasDerivAt (fun s => k * s) k t := by
      simpa using (hasDerivAt_id t).const_mul k
    have h2 := h1.cos
    convert h2 using 1
    ring
  have hd1_eq : deriv (fun s => Real.cos (k * s)) = fun t => -k * Real.sin (k * t) := by
    ext t
    exact (hd1 t).deriv
  have hd2 : HasDerivAt (fun t => -k * Real.sin (k * t)) (-k ^ 2 * Real.cos (k * x)) x := by
    have h1 : HasDerivAt (fun t => k * t) k x := by
      simpa using (hasDerivAt_id x).const_mul k
    have h2 := (h1.sin).const_mul (-k)
    convert h2 using 1
    ring
  refine ⟨?_, ?_, ?_⟩
  · rw [hd1_eq]; simp
  · rw [hd1_eq, mul_one, Real.tan_eq_sin_div_cos]
    field_simp [hcos]
    ring
  · rw [hd1_eq, hd2.deriv]
    ring

/-- Critical Robin eigenvalue bounds: for `0 < k < π/2`, `0 < σ² k² / 2 < π² σ² / 8`,
and the Dirichlet saturation limit at `k = π/2` equals `π² σ² / 8`. -/
theorem robin_critical_eigenvalue_bounds {σ k : ℝ} (hσ : 0 < σ)
    (hk0 : 0 < k) (hk1 : k < Real.pi / 2) :
    0 < σ ^ 2 * k ^ 2 / 2 ∧
    σ ^ 2 * k ^ 2 / 2 < Real.pi ^ 2 * σ ^ 2 / 8 ∧
    σ ^ 2 * (Real.pi / 2) ^ 2 / 2 = Real.pi ^ 2 * σ ^ 2 / 8 := by
  refine ⟨by positivity, ?_, by ring⟩
  have hsq : k ^ 2 < (Real.pi / 2) ^ 2 := by nlinarith
  have hmul : σ ^ 2 * k ^ 2 < σ ^ 2 * (Real.pi / 2) ^ 2 :=
    mul_lt_mul_of_pos_left hsq (by positivity)
  linarith

/-- Exact discrete step identity linking the dynamic-programming optimal upward
truncated variation `(A_j, B_j)` to the doubly reflected walk `(Y_j, ΔU_j)`
(Section 4.2): if `B - A = Y` and `0 ≤ Y ≤ b`, then
`B' - A' = min b (max 0 (Y + X))` and `A' - A = max (Y + X - b) 0`. -/
theorem doubly_reflected_step_identity {A B Y X b : ℝ}
    (hb : 0 ≤ b) (hY : B - A = Y) :
    let A' := max A (B + X - b)
    let B' := max A' (B + X)
    A' - A = max (Y + X - b) 0 ∧
    B' - A' = min b (max 0 (Y + X)) := by
  intro A' B'
  have hB : B = A + Y := by linarith
  subst hB
  constructor
  · simp only [A']
    rcases le_total (Y + X - b) 0 with h | h
    · rw [max_eq_left (by linarith), max_eq_right h]; ring
    · rw [max_eq_right (by linarith), max_eq_left h]; ring
  · rcases le_total (Y + X) 0 with hneg | hnn
    · have hle : Y + X ≤ b := le_trans hneg hb
      have hA' : A' = A := max_eq_left (by linarith)
      have hB' : B' = A := by simp only [B', hA']; exact max_eq_left (by linarith)
      rw [hA', hB', max_eq_left hneg, min_eq_right hb]
      ring
    · rcases le_total (Y + X) b with hmid | hhi
      · have hA' : A' = A := max_eq_left (by linarith)
        have hB' : B' = A + Y + X := by simp only [B', hA']; exact max_eq_right (by linarith)
        rw [hA', hB', max_eq_right hnn, min_eq_right hmid]
        ring
      · have hA' : A' = A + Y + X - b := max_eq_right (by linarith)
        have hB' : B' = A + Y + X := by simp only [B', hA']; exact max_eq_right (by linarith)
        rw [hA', hB', max_eq_right hnn, min_eq_left hhi]
        ring

/-- Algebraic discrete energy bound used for uniform exponential integrability of
the doubly reflected regulator (Section 4.3):
`2 b ΔU ≤ 2 Y ΔS + ΔS² + Y² - Y'²`. -/
theorem doubly_reflected_energy_step {Y X b : ℝ} (hb : 0 ≤ b) (hY0 : 0 ≤ Y) (hYb : Y ≤ b) :
    let V := Y + X
    let Y' := min b (max 0 V)
    let dU := max (V - b) 0
    2 * b * dU ≤ 2 * Y * X + X ^ 2 + Y ^ 2 - Y' ^ 2 := by
  intro V Y' dU
  rcases le_total V 0 with hneg | hnn
  · have hY' : Y' = 0 := by simp [Y', max_eq_left hneg, min_eq_right hb]
    have hdU : dU = 0 := by simp [dU, max_eq_right (by linarith : V - b ≤ 0)]
    rw [hY', hdU]
    have hsq : 0 ≤ (Y + X) ^ 2 := sq_nonneg _
    nlinarith
  · rcases le_total V b with hmid | hhi
    · have hY' : Y' = V := by simp [Y', max_eq_right hnn, min_eq_right hmid]
      have hdU : dU = 0 := by simp [dU, max_eq_right (by linarith : V - b ≤ 0)]
      rw [hY', hdU]
      simp only [V]
      linarith
    · have hY' : Y' = b := by simp [Y', max_eq_right hnn, min_eq_left hhi]
      have hdU : dU = V - b := by simp [dU, max_eq_left (by linarith : 0 ≤ V - b)]
      rw [hY', hdU]
      have hsq : 0 ≤ (V - b) ^ 2 := sq_nonneg _
      simp only [V] at hsq ⊢
      nlinarith

end InfiniteRandomnessIsing
