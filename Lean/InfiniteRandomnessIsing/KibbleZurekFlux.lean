import Mathlib

namespace InfiniteRandomnessIsing

/-!
# Kibble--Zurek Brownian Flux Constants and Opposite Majorana Dimerizations

This module formalizes the exact universal Kibble--Zurek constants
`I_* = π²/36 - 1/6`, `R_* = 1/2 - 4 I_* > 0`, and the positive lower bound
`R_*/2 - sin(2π R_*)/(4π) > 0` of Theorem E (Sections 7 and 8), together with
the exact sine-eigenvector spectrum `sin²(π j / (2m))` of the dimerization
overlap Gram matrix `Mᵀ M`.
-/

/-- Universal Brownian birth/death flux integral `I_* = π²/36 - 1/6`. -/
noncomputable def IStar : ℝ := Real.pi ^ 2 / 36 - 1 / 6

/-- Universal surviving dimerization fraction `R_* = 1/2 - 4 I_*`. -/
noncomputable def RStar : ℝ := 1 / 2 - 4 * IStar

/-- Universal thermodynamic Kibble--Zurek lower constant `R_*/2 - sin(2π R_*)/(4π)`. -/
noncomputable def kzLowerConst : ℝ := RStar / 2 - Real.sin (2 * Real.pi * RStar) / (4 * Real.pi)

/-- Universal thermodynamic Kibble--Zurek upper constant `1/2 + 2 I_*`. -/
noncomputable def kzUpperConst : ℝ := 1 / 2 + 2 * IStar

theorem RStar_closed_form : RStar = 7 / 6 - Real.pi ^ 2 / 9 := by
  unfold RStar IStar
  ring

theorem IStar_pos : 0 < IStar := by
  unfold IStar
  have hpi : (3 : ℝ) < Real.pi := Real.pi_gt_three
  nlinarith

theorem RStar_pos : 0 < RStar := by
  rw [RStar_closed_form]
  have hpi : Real.pi < 3.15 := Real.pi_lt_d2
  have hpi0 : 0 < Real.pi := Real.pi_pos
  nlinarith

theorem RStar_lt_half : RStar < 1 / 2 := by
  unfold RStar
  have := IStar_pos
  linarith

/-- Strict positivity of the thermodynamic Kibble--Zurek lower bound
`R_*/2 - sin(2π R_*)/(4π) > 0` (Theorem 8.1). -/
theorem kzLowerConst_pos : 0 < kzLowerConst := by
  unfold kzLowerConst
  have hR : 0 < RStar := RStar_pos
  have hpi : 0 < Real.pi := Real.pi_pos
  have hx : 0 < 2 * Real.pi * RStar := by positivity
  have hsin : Real.sin (2 * Real.pi * RStar) < 2 * Real.pi * RStar := Real.sin_lt hx
  have hdiv : Real.sin (2 * Real.pi * RStar) / (4 * Real.pi) <
      (2 * Real.pi * RStar) / (4 * Real.pi) :=
    div_lt_div_of_pos_right hsin (by positivity)
  have hsimp : (2 * Real.pi * RStar) / (4 * Real.pi) = RStar / 2 := by
    field_simp [ne_of_gt hpi]
    ring
  linarith

theorem kzLowerConst_lt_kzUpperConst : kzLowerConst < kzUpperConst := by
  unfold kzLowerConst kzUpperConst
  have hR : 0 < RStar := RStar_pos
  have hRhalf : RStar < 1 / 2 := RStar_lt_half
  have hI : 0 < IStar := IStar_pos
  have hpi : 0 < Real.pi := Real.pi_pos
  have hx0 : 0 < 2 * Real.pi * RStar := by positivity
  have hxpi : 2 * Real.pi * RStar < Real.pi := by nlinarith
  have hsin_pos : 0 < Real.sin (2 * Real.pi * RStar) := Real.sin_pos_of_pos_of_lt_pi hx0 hxpi
  have hterm : 0 < Real.sin (2 * Real.pi * RStar) / (4 * Real.pi) := by positivity
  linarith

/-- Exact Kibble--Zurek activated scaling ratio positivity: for `σ > 0` and `τ > 1`,
`σ² / (log τ)² > 0`. -/
theorem kz_activated_scale_pos {σ τ : ℝ} (hσ : 0 < σ) (hτ : 1 < τ) :
    0 < σ ^ 2 / (Real.log τ) ^ 2 := by
  have hlog : 0 < Real.log τ := Real.log_pos hτ
  positivity

/-- Exact sine-eigenvector eigenvalue equation for the dimerization overlap Gram matrix
`G_{a,b} = (1/2) δ_{a,b} + (1/4) δ_{|a-b|,1}` on `1, ..., m - 1` (Section 7.3):
for `θ = π k / m`, the sine sequence `v_j = sin(j θ)` satisfies
`(1/4) v_{j-1} + (1/2) v_j + (1/4) v_{j+1} = cos²(θ / 2) v_j = sin²(π(m - k)/(2m)) v_j`. -/
theorem dimerization_gram_eigenvalue (m k j : ℕ) (hm : 0 < m) :
    let θ : ℝ := Real.pi * (k : ℝ) / (m : ℝ)
    (1 / 4 : ℝ) * Real.sin (((j : ℝ) - 1) * θ) +
      (1 / 2 : ℝ) * Real.sin ((j : ℝ) * θ) +
      (1 / 4 : ℝ) * Real.sin (((j : ℝ) + 1) * θ) =
      Real.sin (Real.pi * ((m : ℝ) - (k : ℝ)) / (2 * (m : ℝ))) ^ 2 *
        Real.sin ((j : ℝ) * θ) := by
  intro θ
  have hsum : Real.sin (((j : ℝ) - 1) * θ) + Real.sin (((j : ℝ) + 1) * θ) =
      2 * Real.sin ((j : ℝ) * θ) * Real.cos θ := by
    have h1 : ((j : ℝ) - 1) * θ = (j : ℝ) * θ - θ := by ring
    have h2 : ((j : ℝ) + 1) * θ = (j : ℝ) * θ + θ := by ring
    rw [h1, h2, Real.sin_sub, Real.sin_add]
    ring
  have hlhs : (1 / 4 : ℝ) * Real.sin (((j : ℝ) - 1) * θ) +
      (1 / 2 : ℝ) * Real.sin ((j : ℝ) * θ) +
      (1 / 4 : ℝ) * Real.sin (((j : ℝ) + 1) * θ) =
      ((1 + Real.cos θ) / 2) * Real.sin ((j : ℝ) * θ) := by
    linear_combination (1 / 4 : ℝ) * hsum
  rw [hlhs]
  congr 1
  have hmne : (m : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (ne_of_gt hm)
  have hshift : Real.pi * ((m : ℝ) - (k : ℝ)) / (2 * (m : ℝ)) = Real.pi / 2 - θ / 2 := by
    simp only [θ]
    field_simp [hmne]
  rw [hshift, Real.sin_pi_div_two_sub, Real.cos_sq]
  have h2 : 2 * (θ / 2) = θ := by ring
  rw [h2]
  ring

/-- Boundary vanishing of the sine eigenvector at `j = 0` and `j = m`. -/
theorem dimerization_sine_boundary (m k : ℕ) (hm : 0 < m) :
    let θ : ℝ := Real.pi * (k : ℝ) / (m : ℝ)
    Real.sin ((0 : ℝ) * θ) = 0 ∧ Real.sin ((m : ℝ) * θ) = 0 := by
  intro θ
  have hmne : (m : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (ne_of_gt hm)
  constructor
  · simp
  · have h : (m : ℝ) * θ = (k : ℝ) * Real.pi := by
      simp only [θ]
      field_simp [hmne]
    rw [h]
    exact Real.sin_nat_mul_pi k

end InfiniteRandomnessIsing
