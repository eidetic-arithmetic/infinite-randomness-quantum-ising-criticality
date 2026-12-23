# Infinite-Randomness Quantum Ising Criticality: Golden-Ratio Bulk Exponents, Thermal Robin Spectra, Refael–Moore Entanglement, Brownian Surviving Measures, and Kibble–Zurek Scaling

A 47-page mathematical-physics monograph and companion Lean 4.36.0 + Mathlib v4.36.0 library establishing a unified, **unconditional** theory of infinite-randomness criticality for the one-dimensional random transverse-field Ising chain and the two-dimensional layered McCoy–Wu Ising plane with bounded i.i.d. disorder—directly from exact finite-volume Jordan–Wigner free-fermion representations, ferromagnetic correlation inequalities, Lieb–Robinson locality, Komlós–Major–Tusnády strong approximation, and Brownian excursion and renewal theory, without assuming any strong-disorder renormalization-group flow.

Jason Gray. Assisted by OpenAI Astra and Anthropic Claude.

[Read the paper (PDF, 47 pp.)](papers/infinite-randomness-quantum-ising-criticality/Infinite-Randomness-Quantum-Ising-Criticality.pdf) · [LaTeX source](papers/infinite-randomness-quantum-ising-criticality/Infinite-Randomness-Quantum-Ising-Criticality.tex) · [Proof audit](papers/infinite-randomness-quantum-ising-criticality/PROOF-AUDIT.md) · [Lean 4.36.0 library](Lean/InfiniteRandomnessIsing.lean) · [Axiom audit](Lean/AXIOM-AUDIT.txt)

## Research draft companion

- [Critical correlation amplitudes](research-drafts/critical-correlation-amplitudes/README.md) develops the stronger pointwise leading equivalent at every positive disorder moment, with the precise microscopic and Brownian normalizations. It includes the original manuscript and its proof dependencies, as a research draft separate from the formalization below.

## The results

All five main theorems are unconditional:

- **Theorem A (Golden-ratio bulk exponents, off-critical decay, and the McCoy–Wu plane; Theorems 2.1, 3.1, 3.3, 3.5, and 3.6).** Proves Fisher's golden-ratio bulk scaling dimension $x = (3-\sqrt{5})/4$, equal-time $k$-spin exponent $kx$, logarithmic-time autocorrelation exponent $\nu = 2x = (3-\sqrt{5})/2$, spontaneous bulk magnetization exponent $\nu$, disordered-phase quenched and moment decay rates $\Lambda(\min(p,\theta))$ together with the stretched-exponential correction $-\frac{3}{2}(\pi^2\Lambda''(\theta)\theta^2 r)^{1/3}$, and complete transfer of all results to the classical McCoy–Wu plane at finite lattice spacing.
- **Theorem B (Thermal correlation lengths, Robin spectrum, and large deviations; Theorems 4.1 and 4.2).** Establishes thermal spatial decay rates across the entire disorder-moment crossover via a doubly reflected Brownian motion and a Sturm–Liouville Robin eigenvalue $\lambda(q)$ interpolating from the typical rate $\sigma^2/(2\log\beta)$ to the fixed-moment saturation rate $\pi^2\sigma^2/(8\log^2\beta)$, together with a joint-limit large-deviation principle of speed $r/(\log\beta)^2$.
- **Theorem C (Refael–Moore entanglement entropy and Gaussian CLT; Theorems 5.1 and 5.2).** Proves Refael–Moore Rényi entanglement entropy scaling $\mathbb{E} S_\alpha(I) = \frac{\log 2}{12}\log n + O(1)$ at a boundary cut and $\mathbb{E} S_\alpha(I) = \frac{\log 2}{6}\log n + O(1)$ for a bulk interval across all orders $\frac{1}{2} \le \alpha < \infty$, uniform $L^1$ Rényi coupling, and Gaussian central limit theorems with explicit renewal variances $(\log 2)^2\frac{7}{216}\log n$ and $(\log 2)^2\frac{7}{108}\log n$.
- **Theorem D (Brownian surviving measure, fragmentation, and golden-ratio dimension; Theorems 6.3, 6.5, and 6.7; Corollary 6.6; Lemma 6.8).** Constructs the intrinsic continuum surviving measure $\mu_h$ on the fractal set $E_h$ of Brownian positive $h$-slopes via an exact backward fragmentation branching process and golden-ratio additive martingale $e^{-\phi t}(N(t) + \phi Z(t))$, proving exact Hausdorff dimension $\phi/2 = (1+\sqrt{5})/4$, almost-sure vague recovery from surviving Lebesgue length, and quantitative $L^2$ exponential averaging of arbitrary small-scale marks.
- **Theorem E (Activated Kibble–Zurek defect scaling; Theorem 7.1, Corollary 7.2, and Theorem 8.1).** Proves activated defect scaling $\rho(\tau) \asymp \sigma^2/(\log\tau)^2$ for slow linear quantum sweeps, both on finite activated boxes (including exact $\operatorname{Bin}(m-1, \tfrac{1}{2})$ final measurement statistics when $d = b = 0$) and in the thermodynamic-volume-first infinite chain with universal explicit positive lower and upper constants $\frac{R_*}{2} - \frac{\sin(2\pi R_*)}{4\pi} > 0$ and $\frac{1}{2} + 2I_*$ built from the Brownian flux integral $I_* = \pi^2/36 - 1/6$ and $R_* = \frac{1}{2} - 4I_*$.

## Formalization and numerical verification status

The Lean 4.36.0 + Mathlib v4.36.0 library (`Lean/InfiniteRandomnessIsing/`) verifies **45 audited declarations** using only standard Lean axioms (`propext`, `Classical.choice`, and `Quot.sound`; see [AXIOM-AUDIT.txt](Lean/AXIOM-AUDIT.txt)):
- **40 unconditional theorems** covering the golden-ratio characteristic equations, killed-Markov persistence generator eigenfunctions (`fPos`, `fZero`, `fNeg`), and AM–GM stretched-exponential infimum (`GoldenRatioPersistence.lean`); the rank-one Schur-complement inverse, frequency-kernel lower bound, resolvent trace inequality, $-\log u$ concavity chord bound, and $2\times 2$ McCoy–Wu hyperbolic transfer identity (`FreeFermionSchur.lean`); thermal typical-rate positivity and critical limit $\sigma^2/2$, cosine Robin eigenfunction, $\pi^2\sigma^2/8$ saturation bounds, and doubly reflected walk step and quadratic energy identities (`ThermalRobin.lean`); the Refael–Moore renewal denominator factorization, cumulant moments $\mathbb{E}[T] = 3$ and $\operatorname{Var}(T) = 7$, entropy and CLT variance constants, fragmentation martingale drift identities, Hausdorff dimension $\phi/2$, and surviving-length constants (`EntanglementRenewal.lean`); and the universal Kibble–Zurek flux constants $I_*$, $R_*$, strict positivity $0 < c_{\mathrm{lo}} < c_{\mathrm{hi}}$, and dimerization overlap Gram spectrum (`KibbleZurekFlux.lean`).
- **5 headline interface theorems** (`theorem_A`–`theorem_E` in `Paper.lean`), one for each of Theorems A–E. These are not formalizations of the headline theorems: each statement pairs Lean-proved algebraic/spectral facts with `Prop` fields of `InfiniteRandomnessIsingModel` (`Hypotheses.lean`), and each proof returns those `Prop` fields passed as assumptions rather than proving the full probabilistic, KMT-coupling, free-fermion, or thermodynamic arguments in Lean. There are no `sorry`s and no custom axioms.

The full probabilistic, operator-theoretic, and thermodynamic proofs remain on paper (`[W]`). In addition, `scripts/check_bulk.py` and `scripts/verify_constants.py` (output recorded in [VERIFICATION-LOG.txt](scripts/VERIFICATION-LOG.txt)) numerically verify finite-volume spin determinants, McCoy–Wu Schur complements, slow-state overlaps, eigenfunction equations, the Brownian flux integral $I_*$, and dimerization singular values. See [PROOF-AUDIT.md](papers/infinite-randomness-quantum-ising-criticality/PROOF-AUDIT.md) for the claim-by-claim audit and complete 45-declaration Paper-to-Lean map across all 47 pages.

## Build and verify

Verify checksums, Lean 4.36.0 build, and axiom audit from a clean standalone clone:

```sh
bash scripts/verify.sh
```

Inside the monorepo with the shared Mathlib cache:

```sh
bash scripts/verify.sh --shared-packages ../../tools/lean/.lake/packages
```

Run the independent numerical verification scripts:

```sh
python3 scripts/check_bulk.py
python3 scripts/verify_constants.py
```

Rebuild the 47-page PDF (three passes):

```sh
cd papers/infinite-randomness-quantum-ising-criticality
pdflatex -interaction=nonstopmode -halt-on-error Infinite-Randomness-Quantum-Ising-Criticality.tex
pdflatex -interaction=nonstopmode -halt-on-error Infinite-Randomness-Quantum-Ising-Criticality.tex
pdflatex -interaction=nonstopmode -halt-on-error Infinite-Randomness-Quantum-Ising-Criticality.tex
```

## License

Code and Lean formalization are distributed under the [MIT License](LICENSE). The manuscript (PDF and LaTeX source) is distributed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

Part of the Eidetic Arithmetic release program.
