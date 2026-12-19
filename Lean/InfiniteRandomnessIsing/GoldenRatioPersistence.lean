import Mathlib

namespace InfiniteRandomnessIsing

/-!
# Golden-Ratio Scaling Exponents and Killed-Markov Persistence Eigenfunctions

This module formalizes the exact golden-ratio algebra, the killed-Markov
generator eigenvalue equations of Lemma 2.4 (Section 2.3), and the
AM--GM stretched-exponential infimum of Theorem 3.5 (Section 3.4).
-/

/-- The golden ratio `φ = (1 + √5) / 2`. -/
noncomputable def phi : ℝ := (1 + Real.sqrt 5) / 2

/-- The persistence and log-time exponent `ν = 2 - φ = (3 - √5) / 2`. -/
noncomputable def nu : ℝ := 2 - phi

/-- Fisher's bulk scaling dimension `x = ν / 2 = (3 - √5) / 4`. -/
noncomputable def bulkDim : ℝ := nu / 2

/-- The contracting fragmentation eigenvalue `ψ = 1 - φ = (1 - √5) / 2`. -/
noncomputable def psi : ℝ := 1 - phi

theorem phi_sq : phi ^ 2 = phi + 1 := by
  unfold phi
  have h5 : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  nlinarith

theorem phi_pos : 0 < phi := by
  unfold phi
  have h : 0 < Real.sqrt 5 := Real.sqrt_pos.mpr (by norm_num)
  linarith

theorem nu_eq_closed_form : nu = (3 - Real.sqrt 5) / 2 := by
  unfold nu phi
  ring

theorem bulkDim_eq_closed_form : bulkDim = (3 - Real.sqrt 5) / 4 := by
  unfold bulkDim
  rw [nu_eq_closed_form]
  ring

theorem nu_char_eq : nu ^ 2 - 3 * nu + 1 = 0 := by
  unfold nu
  have h := phi_sq
  nlinarith

theorem bulkDim_char_eq : bulkDim ^ 2 - (3 / 2 : ℝ) * bulkDim + (1 / 4 : ℝ) = 0 := by
  unfold bulkDim
  have h := nu_char_eq
  nlinarith

theorem nu_bounds : 0 < nu ∧ nu < 1 := by
  rw [nu_eq_closed_form]
  have hlo : (2 : ℝ) < Real.sqrt 5 := by
    rw [show (2 : ℝ) = Real.sqrt 4 by norm_num]
    exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
  have hhi : Real.sqrt 5 < 3 := by
    rw [show (3 : ℝ) = Real.sqrt 9 by norm_num]
    exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
  constructor <;> linarith

theorem bulkDim_bounds : 0 < bulkDim ∧ bulkDim < 1 / 2 := by
  unfold bulkDim
  rcases nu_bounds with ⟨h1, h2⟩
  constructor <;> linarith

theorem psi_eq_neg_inv_phi : psi = -phi⁻¹ := by
  unfold psi
  have hpos : phi ≠ 0 := ne_of_gt phi_pos
  have hsq : phi ^ 2 = phi + 1 := phi_sq
  field_simp [hpos]
  nlinarith

/-- Positive-state persistence eigenfunction `f_+(z) = (1 + z)^ν`. -/
noncomputable def fPos (z : ℝ) : ℝ := (1 + z) ^ nu

/-- Zero-state persistence eigenfunction `f_0(z) = (1 + z)^{ν - 1} (1 - ν + z)`. -/
noncomputable def fZero (z : ℝ) : ℝ := (1 + z) ^ (nu - 1) * (1 - nu + z)

/-- Negative-state persistence eigenfunction `f_-(z) = (1 + z)^{ν - 2} (2(1 - ν)z + z^2)`. -/
noncomputable def fNeg (z : ℝ) : ℝ := (1 + z) ^ (nu - 2) * (2 * (1 - nu) * z + z ^ 2)

theorem fNeg_zero : fNeg 0 = 0 := by
  unfold fNeg
  simp

theorem hasDerivAt_fPos {z : ℝ} (hz : -1 < z) :
    HasDerivAt fPos (nu * (1 + z) ^ (nu - 1)) z := by
  have hpos : 0 < 1 + z := by linarith
  have h1 : HasDerivAt (fun t : ℝ => 1 + t) 1 z := (hasDerivAt_id z).const_add 1
  have h2 := (Real.hasDerivAt_rpow_const (p := nu) (Or.inl (ne_of_gt hpos))).comp z h1
  change HasDerivAt (fun t : ℝ => (1 + t) ^ nu) _ z
  simpa [Function.comp_def, mul_one] using h2

theorem hasDerivAt_fZero {z : ℝ} (hz : -1 < z) :
    HasDerivAt fZero
      ((nu - 1) * (1 + z) ^ (nu - 2) * (1 - nu + z) + (1 + z) ^ (nu - 1)) z := by
  have hpos : 0 < 1 + z := by linarith
  have h1 : HasDerivAt (fun t : ℝ => 1 + t) 1 z := (hasDerivAt_id z).const_add 1
  have hpow : HasDerivAt (fun t : ℝ => (1 + t) ^ (nu - 1))
      ((nu - 1) * (1 + z) ^ (nu - 1 - 1) * 1) z := by
    simpa [Function.comp_def] using
      (Real.hasDerivAt_rpow_const (p := nu - 1) (Or.inl (ne_of_gt hpos))).comp z h1
  have hlin : HasDerivAt (fun t : ℝ => 1 - nu + t) 1 z := (hasDerivAt_id z).const_add (1 - nu)
  have hprod := hpow.mul hlin
  have hexp : nu - 1 - 1 = nu - 2 := by ring
  change HasDerivAt (fun t : ℝ => (1 + t) ^ (nu - 1) * (1 - nu + t)) _ z
  have hprod' : HasDerivAt (fun t : ℝ => (1 + t) ^ (nu - 1) * (1 - nu + t)) _ z := hprod
  simpa [hexp, mul_one] using hprod'

theorem hasDerivAt_fNeg {z : ℝ} (hz : -1 < z) :
    HasDerivAt fNeg
      ((nu - 2) * (1 + z) ^ (nu - 3) * (2 * (1 - nu) * z + z ^ 2) +
        (1 + z) ^ (nu - 2) * (2 * (1 - nu) + 2 * z)) z := by
  have hpos : 0 < 1 + z := by linarith
  have h1 : HasDerivAt (fun t : ℝ => 1 + t) 1 z := (hasDerivAt_id z).const_add 1
  have hpow : HasDerivAt (fun t : ℝ => (1 + t) ^ (nu - 2))
      ((nu - 2) * (1 + z) ^ (nu - 2 - 1) * 1) z := by
    simpa [Function.comp_def] using
      (Real.hasDerivAt_rpow_const (p := nu - 2) (Or.inl (ne_of_gt hpos))).comp z h1
  have hq : HasDerivAt (fun t : ℝ => 2 * (1 - nu) * t + t ^ 2)
      (2 * (1 - nu) + 2 * z) z := by
    have ha : HasDerivAt (fun t : ℝ => 2 * (1 - nu) * t) (2 * (1 - nu)) z := by
      simpa using (hasDerivAt_id z).const_mul (2 * (1 - nu))
    have hb : HasDerivAt (fun t : ℝ => t ^ 2) (2 * z) z := by
      simpa using hasDerivAt_pow 2 z
    exact ha.add hb
  have hprod := hpow.mul hq
  have hexp : nu - 2 - 1 = nu - 3 := by ring
  change HasDerivAt (fun t : ℝ => (1 + t) ^ (nu - 2) * (2 * (1 - nu) * t + t ^ 2)) _ z
  have hprod' : HasDerivAt (fun t : ℝ => (1 + t) ^ (nu - 2) * (2 * (1 - nu) * t + t ^ 2)) _ z := hprod
  simpa [hexp, mul_one] using hprod'

/-- Exact killed-Markov generator eigenvalue equation at state `+` (Lemma 2.4). -/
theorem persistence_eigen_pos {z : ℝ} (hz : -1 < z) :
    (1 - z) * deriv fPos z + 2 * (fZero z - fPos z) = -nu * fPos z := by
  rw [(hasDerivAt_fPos hz).deriv]
  have hpos : 0 < 1 + z := by linarith
  have hsplit : (1 + z) ^ nu = (1 + z) ^ (nu - 1) * (1 + z) := by
    rw [← Real.rpow_add_one (ne_of_gt hpos)]
    ring_nf
  unfold fPos fZero
  rw [hsplit]
  ring

/-- Exact killed-Markov generator eigenvalue equation at state `0` (Lemma 2.4). -/
theorem persistence_eigen_zero {z : ℝ} (hz : -1 < z) :
    (-z) * deriv fZero z + (fPos z - fZero z) + (fNeg z - fZero z) = -nu * fZero z := by
  rw [(hasDerivAt_fZero hz).deriv]
  have hpos : 0 < 1 + z := by linarith
  have h1 : (1 + z) ^ (nu - 1) = (1 + z) ^ (nu - 2) * (1 + z) := by
    rw [← Real.rpow_add_one (ne_of_gt hpos)]
    ring_nf
  have h2 : (1 + z) ^ nu = (1 + z) ^ (nu - 2) * (1 + z) ^ 2 := by
    rw [show (1 + z) ^ 2 = (1 + z) ^ (2 : ℝ) by norm_cast, ← Real.rpow_add hpos]
    ring_nf
  unfold fPos fZero fNeg
  rw [h2, h1]
  have hchar := nu_char_eq
  linear_combination -((1 + z) ^ (nu - 2)) * hchar

/-- Exact killed-Markov generator eigenvalue equation at state `-` (Lemma 2.4). -/
theorem persistence_eigen_neg {z : ℝ} (hz : -1 < z) :
    (-1 - z) * deriv fNeg z + 2 * (fZero z - fNeg z) = -nu * fNeg z := by
  rw [(hasDerivAt_fNeg hz).deriv]
  have hpos : 0 < 1 + z := by linarith
  have h1 : (1 + z) ^ (nu - 1) = (1 + z) ^ (nu - 2) * (1 + z) := by
    rw [← Real.rpow_add_one (ne_of_gt hpos)]
    ring_nf
  have h3 : (1 + z) ^ (nu - 2) = (1 + z) ^ (nu - 3) * (1 + z) := by
    rw [← Real.rpow_add_one (ne_of_gt hpos)]
    ring_nf
  unfold fZero fNeg
  rw [h1, h3]
  ring

/-- AM--GM lower bound giving the exact disordered-phase stretched-exponential
constant `3/2 * (2 κ θ^2)^{1/3}` (Theorem 3.5, with `κ = π^2 v / 2`). -/
theorem stretched_exp_infimum {θ κ w : ℝ} (hθ : 0 < θ) (hκ : 0 < κ) (hw : 0 < w) :
    (3 / 2 : ℝ) * (2 * κ * θ ^ 2) ^ ((1 : ℝ) / 3) ≤ θ * w + κ / w ^ 2 := by
  set a : ℝ := θ * w / 2
  set b : ℝ := κ / w ^ 2
  have ha : 0 < a := by positivity
  have hb : 0 < b := by positivity
  have h_amgm : a ^ 2 * b ≤ ((2 * a + b) / 3) ^ 3 := by
    have hdiff : ((2 * a + b) / 3) ^ 3 - a ^ 2 * b =
        (a - b) ^ 2 * (8 * a + b) / 27 := by ring
    have hnn : 0 ≤ (a - b) ^ 2 * (8 * a + b) / 27 := by positivity
    linarith
  have hprod : a ^ 2 * b = (2 * κ * θ ^ 2) / 8 := by
    simp only [a, b]
    field_simp [ne_of_gt hw]
    ring
  have hsum : 2 * a + b = θ * w + κ / w ^ 2 := by
    simp only [a, b]
    ring
  rw [hprod, hsum] at h_amgm
  have hbase_pos : 0 < 2 * κ * θ ^ 2 := by positivity
  have hrhs_pos : 0 < (θ * w + κ / w ^ 2) / 3 := by positivity
  have hcube : ((2 * κ * θ ^ 2) ^ ((1 : ℝ) / 3) / 2) ^ 3 ≤ ((θ * w + κ / w ^ 2) / 3) ^ 3 := by
    have hc : ((2 * κ * θ ^ 2) ^ ((1 : ℝ) / 3) / 2) ^ 3 = (2 * κ * θ ^ 2) / 8 := by
      rw [div_pow, show (2 : ℝ) ^ 3 = 8 by norm_num]
      congr 1
      rw [← Real.rpow_natCast, ← Real.rpow_mul (le_of_lt hbase_pos)]
      norm_num
    rw [hc]
    exact h_amgm
  have hmono : (2 * κ * θ ^ 2) ^ ((1 : ℝ) / 3) / 2 ≤ (θ * w + κ / w ^ 2) / 3 := by
    by_contra hlt
    push_neg at hlt
    have hstrict : ((θ * w + κ / w ^ 2) / 3) ^ 3 < ((2 * κ * θ ^ 2) ^ ((1 : ℝ) / 3) / 2) ^ 3 :=
      pow_lt_pow_left₀ hlt (le_of_lt hrhs_pos) (by norm_num)
    linarith
  linarith

end InfiniteRandomnessIsing
