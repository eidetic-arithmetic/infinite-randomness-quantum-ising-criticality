import Mathlib

namespace InfiniteRandomnessIsing

open scoped Matrix

/-!
# Free-Fermion Schur-Complement, Determinant, and McCoy--Wu Transfer Identities

This module formalizes the core matrix-algebraic and analytic inequalities of
Lemma 2.2 (Section 2.1) and the McCoy--Wu hyperbolic transfer identity
`G Gᵀ = I + D Dᵀ` of Section 3.5.
-/

/-- Sherman--Morrison / rank-one Schur-complement identity in `Matrix (Fin n) (Fin n) ℝ`:
for any invertible matrix `F`, scalar `K`, and vector `e` with `1 + K (e ⬝ᵥ F *ᵥ e) ≠ 0`,
`(F⁻¹ + K (e ⊗ e)) * (F - (K / (1 + K (e ⬝ᵥ F *ᵥ e))) (F e ⊗ Fᵀ e)) = 1`. -/
theorem schur_rank_one_inverse {n : ℕ} (F Finv : Matrix (Fin n) (Fin n) ℝ)
    (hF : Finv * F = 1) (K : ℝ) (e : Fin n → ℝ)
    (hden : 1 + K * (e ⬝ᵥ (F *ᵥ e)) ≠ 0) :
    (Finv + K • Matrix.vecMulVec e e) *
      (F - (K / (1 + K * (e ⬝ᵥ (F *ᵥ e)))) •
        Matrix.vecMulVec (F *ᵥ e) (e ᵥ* F)) = 1 := by
  set r : ℝ := e ⬝ᵥ (F *ᵥ e)
  set c : ℝ := K / (1 + K * r)
  ext i j
  simp only [Matrix.mul_apply, Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply,
    Matrix.vecMulVec_apply, smul_eq_mul]
  have hFinvF : ∀ a b, ∑ k : Fin n, Finv a k * F k b = (1 : Matrix (Fin n) (Fin n) ℝ) a b := by
    intro a b
    have := congrFun (congrFun hF a) b
    simpa [Matrix.mul_apply] using this
  have h1 : ∑ k : Fin n, Finv i k * (F k j - c * ((F *ᵥ e) k * (e ᵥ* F) j)) =
      (1 : Matrix (Fin n) (Fin n) ℝ) i j - c * (e i * (e ᵥ* F) j) := by
    simp_rw [mul_sub, Finset.sum_sub_distrib, hFinvF]
    congr 1
    have hmul : ∑ k : Fin n, Finv i k * (c * ((F *ᵥ e) k * (e ᵥ* F) j)) =
        c * (∑ k : Fin n, Finv i k * (F *ᵥ e) k) * (e ᵥ* F) j := by
      rw [Finset.mul_sum, Finset.sum_mul]
      refine Finset.sum_congr rfl fun k _ => ?_
      ring
    rw [hmul]
    have hFe : ∑ k : Fin n, Finv i k * (F *ᵥ e) k = e i := by
      have hvec : Finv *ᵥ (F *ᵥ e) = e := by rw [Matrix.mulVec_mulVec, hF, Matrix.one_mulVec]
      simpa [Matrix.mulVec, dotProduct] using congrFun hvec i
    rw [hFe]
    ring
  have h2 : ∑ k : Fin n, (K * (e i * e k)) * (F k j - c * ((F *ᵥ e) k * (e ᵥ* F) j)) =
      K * (1 - c * r) * (e i * (e ᵥ* F) j) := by
    simp_rw [mul_sub, Finset.sum_sub_distrib]
    have h2a : ∑ k : Fin n, K * (e i * e k) * F k j = K * (e i * (e ᵥ* F) j) := by
      have : (e ᵥ* F) j = ∑ k : Fin n, e k * F k j := rfl
      rw [this, Finset.mul_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun k _ => ?_
      ring
    have h2b : ∑ k : Fin n, K * (e i * e k) * (c * ((F *ᵥ e) k * (e ᵥ* F) j)) =
        K * c * r * (e i * (e ᵥ* F) j) := by
      have hr : r = ∑ k : Fin n, e k * (F *ᵥ e) k := rfl
      rw [hr, Finset.mul_sum, Finset.sum_mul]
      refine Finset.sum_congr rfl fun k _ => ?_
      ring
    rw [h2a, h2b]
    ring
  have hsum : ∑ k : Fin n,
      (Finv i k + K * (e i * e k)) * (F k j - c * ((F *ᵥ e) k * (e ᵥ* F) j)) =
      (∑ k : Fin n, Finv i k * (F k j - c * ((F *ᵥ e) k * (e ᵥ* F) j))) +
      (∑ k : Fin n, (K * (e i * e k)) * (F k j - c * ((F *ᵥ e) k * (e ᵥ* F) j))) := by
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    ring
  rw [hsum, h1, h2]
  have hcancel : -c + K * (1 - c * r) = 0 := by
    simp only [c]
    field_simp [hden]
    ring
  linear_combination (e i * (e ᵥ* F) j) * hcancel

/-- One-mode substitution kernel inequality of Lemma 2.2: if `K` is nondecreasing
and `K(ω)/ω²` is nonincreasing on `(0, ∞)`, then `K(ω) ≥ K(Ω) ω² / (Ω² + ω²)`. -/
theorem one_mode_kernel_lower_bound {ω Ω Kω KΩ : ℝ}
    (hω : 0 < ω) (hΩ : 0 < Ω) (hKΩ : 0 ≤ KΩ)
    (hmono : Ω ≤ ω → KΩ ≤ Kω)
    (hanti : ω ≤ Ω → KΩ / Ω ^ 2 ≤ Kω / ω ^ 2) :
    KΩ * (ω ^ 2 / (Ω ^ 2 + ω ^ 2)) ≤ Kω := by
  have hden : 0 < Ω ^ 2 + ω ^ 2 := by positivity
  by_cases hle : Ω ≤ ω
  · have h1 : KΩ ≤ Kω := hmono hle
    have hfrac : ω ^ 2 / (Ω ^ 2 + ω ^ 2) ≤ 1 := by
      rw [div_le_one hden]
      nlinarith
    have h2 : KΩ * (ω ^ 2 / (Ω ^ 2 + ω ^ 2)) ≤ KΩ * 1 :=
      mul_le_mul_of_nonneg_left hfrac hKΩ
    linarith
  · push_neg at hle
    have h1 : KΩ / Ω ^ 2 ≤ Kω / ω ^ 2 := hanti (le_of_lt hle)
    have h2 : KΩ * (ω ^ 2 / Ω ^ 2) ≤ Kω := by
      have hmul := mul_le_mul_of_nonneg_right h1 (by positivity : 0 ≤ ω ^ 2)
      have hωne : ω ^ 2 ≠ 0 := by positivity
      calc KΩ * (ω ^ 2 / Ω ^ 2) = (KΩ / Ω ^ 2) * ω ^ 2 := by ring
        _ ≤ (Kω / ω ^ 2) * ω ^ 2 := hmul
        _ = Kω := by field_simp [hωne]
    have hfrac : ω ^ 2 / (Ω ^ 2 + ω ^ 2) ≤ ω ^ 2 / Ω ^ 2 := by
      apply div_le_div_of_nonneg_left (by positivity) (by positivity)
      nlinarith
    have h3 : KΩ * (ω ^ 2 / (Ω ^ 2 + ω ^ 2)) ≤ KΩ * (ω ^ 2 / Ω ^ 2) :=
      mul_le_mul_of_nonneg_left hfrac hKΩ
    linarith

/-- Spectral trace inequality `√λ / (λ + ω²)² ≤ 1 / (2 ω (λ + ω²))` used in Lemma 2.2. -/
theorem resolvent_trace_bound {lam ω : ℝ} (hlam : 0 < lam) (hω : 0 < ω) :
    Real.sqrt lam / (lam + ω ^ 2) ^ 2 ≤ 1 / (2 * ω * (lam + ω ^ 2)) := by
  have hsum : 0 < lam + ω ^ 2 := by positivity
  have hsq : Real.sqrt lam ^ 2 = lam := Real.sq_sqrt (le_of_lt hlam)
  have h_amgm : 2 * ω * Real.sqrt lam ≤ lam + ω ^ 2 := by
    have hnonneg : 0 ≤ (Real.sqrt lam - ω) ^ 2 := sq_nonneg _
    nlinarith
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith

/-- Chord bound for `-log u` on `[(1 + R)⁻¹, 1]` (Lemma 2.2):
`-log u ≤ (1 + log(1 + R)) * (1 - u)`. -/
theorem neg_log_chord_bound {R u : ℝ} (hR : 0 ≤ R)
    (hlo : (1 + R)⁻¹ ≤ u) (hhi : u ≤ 1) :
    -Real.log u ≤ (1 + Real.log (1 + R)) * (1 - u) := by
  have h1R : 0 < 1 + R := by linarith
  have hu : 0 < u := lt_of_lt_of_le (inv_pos.mpr h1R) hlo
  by_cases hR0 : R = 0
  · subst hR0
    have hu1 : u = 1 := by
      have : (1 + (0 : ℝ))⁻¹ = 1 := by norm_num
      linarith
    subst hu1
    simp
  · have hRpos : 0 < R := lt_of_le_of_ne hR (Ne.symm hR0)
    -- By concavity of log on [(1+R)⁻¹, 1], log u ≥ t * log(1+R)⁻¹ + (1-t) * log 1
    -- where t = (1 - u) / (1 - (1+R)⁻¹) = (1 + R) / R * (1 - u).
    set t : ℝ := (1 - u) * (1 + R) / R
    have ht0 : 0 ≤ t := by positivity
    have ht1 : t ≤ 1 := by
      simp only [t]
      rw [div_le_one hRpos]
      have hmul : (1 + R) * (1 + R)⁻¹ ≤ (1 + R) * u :=
        mul_le_mul_of_nonneg_left hlo (le_of_lt h1R)
      rw [mul_inv_cancel₀ (ne_of_gt h1R)] at hmul
      linarith
    have hconv : u = t * (1 + R)⁻¹ + (1 - t) * 1 := by
      simp only [t]
      field_simp [ne_of_gt hRpos, ne_of_gt h1R]
      ring
    have hlog_conc : t * Real.log (1 + R)⁻¹ + (1 - t) * Real.log 1 ≤ Real.log u := by
      have hconc := strictConcaveOn_log_Ioi.concaveOn
      have hmem1 : (1 + R)⁻¹ ∈ Set.Ioi (0 : ℝ) := Set.mem_Ioi.mpr (inv_pos.mpr h1R)
      have hmem2 : (1 : ℝ) ∈ Set.Ioi (0 : ℝ) := Set.mem_Ioi.mpr zero_lt_one
      have hconv' : t * (1 + R)⁻¹ + (1 - t) = u := by linarith
      have := hconc.2 hmem1 hmem2 ht0 (sub_nonneg.mpr ht1) (by ring : t + (1 - t) = 1)
      simpa [smul_eq_mul, hconv'] using this
    rw [Real.log_inv, Real.log_one, mul_zero, add_zero] at hlog_conc
    have hneg : -Real.log u ≤ t * Real.log (1 + R) := by linarith
    have hlog_le : Real.log (1 + R) ≤ R := by
      have := Real.log_le_sub_one_of_pos h1R
      linarith
    have hcoeff : (1 + R) / R * Real.log (1 + R) ≤ 1 + Real.log (1 + R) := by
      have hsplit : (1 + R) / R * Real.log (1 + R) =
          Real.log (1 + R) / R + Real.log (1 + R) := by
        field_simp [ne_of_gt hRpos]
      rw [hsplit]
      have hdiv : Real.log (1 + R) / R ≤ 1 := (div_le_one hRpos).mpr hlog_le
      linarith
    have hprod : t * Real.log (1 + R) = ((1 + R) / R * Real.log (1 + R)) * (1 - u) := by
      simp only [t]
      ring
    rw [hprod] at hneg
    have hfinal : ((1 + R) / R * Real.log (1 + R)) * (1 - u) ≤
        (1 + Real.log (1 + R)) * (1 - u) :=
      mul_le_mul_of_nonneg_right hcoeff (by linarith)
    linarith

/-- Exact `2 × 2` McCoy--Wu hyperbolic transfer identity `G Gᵀ = I + D Dᵀ` (Section 3.5). -/
theorem mccoy_wu_two_column_identity (a₁ a₂ b₁ : ℝ) :
    let D : Matrix (Fin 2) (Fin 2) ℝ :=
      !![Real.sinh a₁, -(Real.cosh a₁ * Real.sinh b₁);
         0, Real.sinh a₂ * Real.cosh b₁]
    let G : Matrix (Fin 2) (Fin 2) ℝ :=
      !![Real.cosh a₁ * Real.cosh b₁, 0;
         -(Real.sinh a₂ * Real.sinh b₁), Real.cosh a₂]
    G * Gᵀ = 1 + D * Dᵀ := by
  intro D G
  ext i j
  have ha1 : Real.cosh a₁ ^ 2 = 1 + Real.sinh a₁ ^ 2 := by
    have := Real.cosh_sq_sub_sinh_sq a₁; linarith
  have ha2 : Real.cosh a₂ ^ 2 = 1 + Real.sinh a₂ ^ 2 := by
    have := Real.cosh_sq_sub_sinh_sq a₂; linarith
  have hb1 : Real.cosh b₁ ^ 2 = 1 + Real.sinh b₁ ^ 2 := by
    have := Real.cosh_sq_sub_sinh_sq b₁; linarith
  fin_cases i <;> fin_cases j <;>
    (simp only [Matrix.add_apply, Matrix.mul_apply, Matrix.transpose_apply, Matrix.one_apply,
      Fin.sum_univ_two];
     simp [D, G];
     try ring_nf;
     try simp only [ha1, ha2, hb1];
     try ring)

end InfiniteRandomnessIsing
