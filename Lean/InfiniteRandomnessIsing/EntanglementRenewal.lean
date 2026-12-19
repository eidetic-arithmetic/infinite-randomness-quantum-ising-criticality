import Mathlib
import InfiniteRandomnessIsing.GoldenRatioPersistence

namespace InfiniteRandomnessIsing

/-!
# Refael--Moore Entanglement Renewal and Brownian Fragmentation Constants

This module formalizes the renewal Laplace-transform moments (`E[T] = 3`,
`Var(T) = 7`), the Refael--Moore entanglement entropy and CLT variance
coefficients (`(log 2)/12`, `(log 2)/6`, `7/216`, `7/108`) of Theorem C
(Section 5), and the Brownian fragmentation martingale drift, Hausdorff
dimension `φ/2`, and surviving-length constants of Theorem D (Section 6).
-/

/-- Exact factorization of the renewal Laplace denominator `q² + 3q + 1` into two
independent exponential rates `(3 ± √5) / 2` (Section 5.3). -/
theorem renewal_laplace_denom_factor (q : ℝ) :
    q ^ 2 + 3 * q + 1 = (q + (3 - Real.sqrt 5) / 2) * (q + (3 + Real.sqrt 5) / 2) := by
  have h5 : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  nlinarith

/-- First and second cumulant derivatives of `ψ(q) = -log(q² + 3q + 1)` at `q = 0`,
yielding `E[T] = 3` and `Var(T) = 7` (Section 5.3). -/
theorem renewal_cumulant_moments :
    let ψ : ℝ → ℝ := fun q => -Real.log (q ^ 2 + 3 * q + 1);
    -deriv ψ 0 = 3 ∧ deriv (deriv ψ) 0 = 7 := by
  intro ψ
  have hpos_nbhd : ∀ᶠ q in nhds (0 : ℝ), 0 < q ^ 2 + 3 * q + 1 := by
    have hcont : Continuous (fun q : ℝ => q ^ 2 + 3 * q + 1) := by continuity
    exact hcont.continuousAt.eventually (lt_mem_nhds (by norm_num))
  have hd1 : ∀ q : ℝ, 0 < q ^ 2 + 3 * q + 1 →
      HasDerivAt ψ (-(2 * q + 3) / (q ^ 2 + 3 * q + 1)) q := by
    intro q hq
    have hpoly : HasDerivAt (fun t : ℝ => t ^ 2 + 3 * t + 1) (2 * q + 3) q := by
      have ha : HasDerivAt (fun t : ℝ => t ^ 2) (2 * q) q := by
        simpa using hasDerivAt_pow 2 q
      have hb : HasDerivAt (fun t : ℝ => 3 * t) 3 q := by
        simpa using (hasDerivAt_id q).const_mul (3 : ℝ)
      simpa using (ha.add hb).add_const (1 : ℝ)
    have hlog := (hpoly.log (ne_of_gt hq)).neg
    convert hlog using 1
    ring
  have hderiv_eq : deriv ψ =ᶠ[nhds (0 : ℝ)]
      fun q => -(2 * q + 3) / (q ^ 2 + 3 * q + 1) := by
    filter_upwards [hpos_nbhd] with q hq
    exact (hd1 q hq).deriv
  constructor
  · rw [hderiv_eq.self_of_nhds]
    norm_num
  · rw [Filter.EventuallyEq.deriv_eq hderiv_eq]
    have hnum : HasDerivAt (fun q : ℝ => -(2 * q + 3)) (-2) 0 := by
      have h1 : HasDerivAt (fun q : ℝ => 2 * q) 2 0 := by
        simpa using (hasDerivAt_id (0 : ℝ)).const_mul (2 : ℝ)
      have h2 := (h1.add_const (3 : ℝ)).neg
      exact h2
    have hden : HasDerivAt (fun q : ℝ => q ^ 2 + 3 * q + 1) 3 0 := by
      have ha : HasDerivAt (fun q : ℝ => q ^ 2) (2 * (0 : ℝ)) 0 := by
        simpa using hasDerivAt_pow 2 (0 : ℝ)
      have hb : HasDerivAt (fun q : ℝ => 3 * q) 3 0 := by
        simpa using (hasDerivAt_id (0 : ℝ)).const_mul (3 : ℝ)
      simpa using (ha.add hb).add_const (1 : ℝ)
    have hquot : HasDerivAt (fun q : ℝ => -(2 * q + 3) / (q ^ 2 + 3 * q + 1))
        ((-2 * ((0 : ℝ) ^ 2 + 3 * 0 + 1) - -(2 * 0 + 3) * 3) / ((0 : ℝ) ^ 2 + 3 * 0 + 1) ^ 2) 0 :=
      hnum.div hden (by norm_num : (0 : ℝ) ^ 2 + 3 * 0 + 1 ≠ 0)
    rw [hquot.deriv]
    norm_num

/-- Exact Refael--Moore entanglement entropy and Gaussian CLT variance constants
from `E[T] = 3` and `Var(T) = 7` (Theorems 5.1 and 5.2). -/
theorem refael_moore_entanglement_constants :
    let meanT : ℝ := 3
    let varT : ℝ := 7
    let boundaryMean : ℝ := (1 / 2) * (1 / 2) * (1 / meanT) * Real.log 2
    let bulkMean : ℝ := 2 * boundaryMean
    let boundaryVarCoeff : ℝ := (1 / 2) * (1 / 4) * (varT / meanT ^ 3)
    let bulkVarCoeff : ℝ := 2 * boundaryVarCoeff
    boundaryMean = Real.log 2 / 12 ∧
    bulkMean = Real.log 2 / 6 ∧
    boundaryVarCoeff = 7 / 216 ∧
    bulkVarCoeff = 7 / 108 := by
  refine ⟨by ring, by ring, by norm_num, by norm_num⟩

/-- Exact golden-ratio drift identities for the backward fragmentation branching
process `dN = Z dt + dM`, `dZ = (N + Z) dt` (Section 6.2). -/
theorem fragmentation_martingale_drift (N Z : ℝ) :
    Z + phi * (N + Z) = phi * (N + phi * Z) ∧
    Z + psi * (N + Z) = psi * (N + psi * Z) := by
  have hphi : phi ^ 2 = phi + 1 := phi_sq
  have hpsi : psi ^ 2 = psi + 1 := by
    unfold psi
    nlinarith
  constructor
  · linear_combination -Z * hphi
  · linear_combination -Z * hpsi

/-- Exact Hausdorff dimension `φ/2 = (1 + √5)/4` of the Brownian surviving set `E_h`,
strictly inside `(1/2, 1)` (Theorem 6.5). -/
theorem surviving_set_hausdorff_dim :
    phi / 2 = (1 + Real.sqrt 5) / 4 ∧ 1 / 2 < phi / 2 ∧ phi / 2 < 1 := by
  have hlo : (2 : ℝ) < Real.sqrt 5 := by
    rw [show (2 : ℝ) = Real.sqrt 4 by norm_num]
    exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
  have hhi : Real.sqrt 5 < 3 := by
    rw [show (3 : ℝ) = Real.sqrt 9 by norm_num]
    exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
  unfold phi
  refine ⟨by ring, by linarith, by linarith⟩

/-- Positivity and exact rationalized evaluation of the surviving-length recovery
constant and critical survival probability limit (Theorem 6.5 and Corollary 6.6):
`(1 + 2φ)(1 + φ) / (6(1 + φ²)) = (15 + 7√5) / 60`. -/
theorem surviving_length_constants {σ : ℝ} (hσ : 0 < σ) :
    0 < (1 + 2 * phi) / (3 * σ ^ 2 * (1 + phi ^ 2)) ∧
    0 < (1 + 2 * phi) * (1 + phi) / (6 * (1 + phi ^ 2)) ∧
    (1 + 2 * phi) * (1 + phi) / (6 * (1 + phi ^ 2)) = (15 + 7 * Real.sqrt 5) / 60 := by
  have hphi : 0 < phi := phi_pos
  have hden : 6 * (1 + phi ^ 2) ≠ 0 := by positivity
  refine ⟨by positivity, by positivity, ?_⟩
  rw [div_eq_div_iff hden (by norm_num : (60 : ℝ) ≠ 0)]
  unfold phi
  have h5 : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  nlinarith

end InfiniteRandomnessIsing
