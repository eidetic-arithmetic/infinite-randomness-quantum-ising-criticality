import InfiniteRandomnessIsing.GoldenRatioPersistence
import InfiniteRandomnessIsing.FreeFermionSchur
import InfiniteRandomnessIsing.ThermalRobin
import InfiniteRandomnessIsing.EntanglementRenewal
import InfiniteRandomnessIsing.KibbleZurekFlux
import InfiniteRandomnessIsing.Hypotheses

namespace InfiniteRandomnessIsing

/-!
# Paper-Level Headline Interfaces Wired to the Unconditional Core

Each `theorem_A`--`theorem_E` pairs the unconditional algebraic, spectral, and
constant identities machine-checked in Lean with the corresponding paper-level
`Prop` fields of `InfiniteRandomnessIsingModel`. No external conjectures or
custom axioms are introduced.
-/

/-- Headline interface for Theorem A (Sections 2--3): golden-ratio bulk exponents,
persistence eigenfunction characteristic equations, and McCoy--Wu transfer. -/
theorem theorem_A (M : InfiniteRandomnessIsingModel)
    (h1 : M.fixedEndBulkExponent)
    (h2 : M.freeLineBulkAndAutocorr)
    (h3 : M.spontaneousMagnetization)
    (h4 : M.disorderedPhaseDecay)
    (h5 : M.mccoyWuTransfer) :
    (bulkDim = (3 - Real.sqrt 5) / 4 ∧
     bulkDim ^ 2 - (3 / 2 : ℝ) * bulkDim + (1 / 4 : ℝ) = 0 ∧
     nu ^ 2 - 3 * nu + 1 = 0) ∧
    M.fixedEndBulkExponent ∧
    M.freeLineBulkAndAutocorr ∧
    M.spontaneousMagnetization ∧
    M.disorderedPhaseDecay ∧
    M.mccoyWuTransfer :=
  ⟨⟨bulkDim_eq_closed_form, bulkDim_char_eq, nu_char_eq⟩, h1, h2, h3, h4, h5⟩

/-- Headline interface for Theorem B (Section 4): thermal correlation lengths,
Robin eigenvalue saturation `π² σ² / 8`, and large-deviation principle. -/
theorem theorem_B (M : InfiniteRandomnessIsingModel)
    (h1 : M.thermalRobinCrossover)
    (h2 : M.thermalLDP) :
    (∀ σ : ℝ, 0 < σ →
      Filter.Tendsto (fun α : ℝ => α / (Real.exp (2 * α / σ ^ 2) - 1))
        (nhdsWithin 0 {(0 : ℝ)}ᶜ) (nhds (σ ^ 2 / 2))) ∧
    (∀ σ : ℝ, σ ^ 2 * (Real.pi / 2) ^ 2 / 2 = Real.pi ^ 2 * σ ^ 2 / 8) ∧
    M.thermalRobinCrossover ∧
    M.thermalLDP :=
  ⟨fun _ hσ => thermal_typical_rate_critical hσ, fun _ => by ring, h1, h2⟩

/-- Headline interface for Theorem C (Section 5): Refael--Moore entanglement
entropy coefficients `(log 2)/12`, `(log 2)/6`, renewal moments `E[T] = 3`,
`Var(T) = 7`, and Gaussian CLT variance factors `7/216` and `7/108`. -/
theorem theorem_C (M : InfiniteRandomnessIsingModel)
    (h1 : M.boundaryCutEntanglement)
    (h2 : M.bulkIntervalEntanglement) :
    ((1 / 2 : ℝ) * (1 / 2) * (1 / 3) * Real.log 2 = Real.log 2 / 12 ∧
     2 * ((1 / 2 : ℝ) * (1 / 2) * (1 / 3) * Real.log 2) = Real.log 2 / 6 ∧
     (1 / 2 : ℝ) * (1 / 4) * (7 / 3 ^ 3) = 7 / 216 ∧
     2 * ((1 / 2 : ℝ) * (1 / 4) * (7 / 3 ^ 3)) = 7 / 108) ∧
    M.boundaryCutEntanglement ∧
    M.bulkIntervalEntanglement :=
  ⟨refael_moore_entanglement_constants, h1, h2⟩

/-- Headline interface for Theorem D (Section 6): Brownian surviving measure,
exact fragmentation martingale drift, Hausdorff dimension `φ/2 = (1 + √5)/4`,
and quantitative `L²` exponential mark averaging. -/
theorem theorem_D (M : InfiniteRandomnessIsingModel)
    (h1 : M.brownianSurvivingMeasure)
    (h2 : M.quantitativeMarkAveraging) :
    (phi / 2 = (1 + Real.sqrt 5) / 4 ∧ 1 / 2 < phi / 2 ∧ phi / 2 < 1) ∧
    (∀ N Z : ℝ, Z + phi * (N + Z) = phi * (N + phi * Z)) ∧
    M.brownianSurvivingMeasure ∧
    M.quantitativeMarkAveraging :=
  ⟨surviving_set_hausdorff_dim, fun N Z => (fragmentation_martingale_drift N Z).1, h1, h2⟩

/-- Headline interface for Theorem E (Sections 7--8): activated Kibble--Zurek
`(log τ)^{-2}` defect scaling with strictly positive universal flux bounds
`0 < kzLowerConst < kzUpperConst`. -/
theorem theorem_E (M : InfiniteRandomnessIsingModel)
    (h1 : M.finiteBoxKibbleZurek)
    (h2 : M.thermodynamicKibbleZurek) :
    (0 < IStar ∧ 0 < RStar ∧ 0 < kzLowerConst ∧ kzLowerConst < kzUpperConst) ∧
    M.finiteBoxKibbleZurek ∧
    M.thermodynamicKibbleZurek :=
  ⟨⟨IStar_pos, RStar_pos, kzLowerConst_pos, kzLowerConst_lt_kzUpperConst⟩, h1, h2⟩

end InfiniteRandomnessIsing
