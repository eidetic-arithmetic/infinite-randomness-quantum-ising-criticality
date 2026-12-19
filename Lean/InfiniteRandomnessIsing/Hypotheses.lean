import Mathlib

namespace InfiniteRandomnessIsing

/-!
# Typed Headline Interface for Theorems A--E

This module defines the purely unconditional typed interface structure
`InfiniteRandomnessIsingModel`, recording the analytic, probabilistic, and
operator-theoretic statements proved on paper in Sections 2--8 of the monograph
with zero external conjecture hypotheses and zero custom axioms.
-/

/-- Typed container bundling the five unconditional analytic/probabilistic
headline claims proved on paper in Theorems A--E. -/
structure InfiniteRandomnessIsingModel where
  /-- Theorem A(1): Fixed-end bulk magnetization exponent `x = (3 - √5)/4`. -/
  fixedEndBulkExponent : Prop
  /-- Theorem A(2): Free-line `k`-spin exponent `kx` and log-time autocorrelation exponent `ν = 2x`. -/
  freeLineBulkAndAutocorr : Prop
  /-- Theorem A(3): Spontaneous bulk magnetization exponent `ν = (3 - √5)/2`. -/
  spontaneousMagnetization : Prop
  /-- Theorem A(4): Disordered-phase quenched rate, moment rate `Λ(min(p, θ))`, and `r^{1/3}` correction. -/
  disorderedPhaseDecay : Prop
  /-- Theorem A (Section 3.5): Complete transfer to the classical McCoy--Wu plane. -/
  mccoyWuTransfer : Prop
  /-- Theorem B(1): Thermal typical rate and Robin eigenvalue disorder-moment crossover. -/
  thermalRobinCrossover : Prop
  /-- Theorem B(2): Joint-limit large-deviation principle with speed `r / H²` and rate `I(z)`. -/
  thermalLDP : Prop
  /-- Theorem C(1): Boundary-cut Refael--Moore entropy `(log 2)/12 log n + O(1)` and CLT. -/
  boundaryCutEntanglement : Prop
  /-- Theorem C(2)--(3): Bulk-interval Refael--Moore entropy `(log 2)/6 log n + O(1)`, CLT, and `L¹` Rényi coupling. -/
  bulkIntervalEntanglement : Prop
  /-- Theorem D(1)--(2): Exact Neveu--Pitman backward fragmentation and atomless surviving measure `μ_h` of dimension `φ/2`. -/
  brownianSurvivingMeasure : Prop
  /-- Theorem D(3): Quantitative `L²` exponential averaging of small-scale marks. -/
  quantitativeMarkAveraging : Prop
  /-- Theorem E(1): Finite-box Kibble--Zurek dimerization bounds and exact binomial law at `d = b = 0`. -/
  finiteBoxKibbleZurek : Prop
  /-- Theorem E(2): Thermodynamic-limit-first Kibble--Zurek two-sided universal bounds. -/
  thermodynamicKibbleZurek : Prop

end InfiniteRandomnessIsing
