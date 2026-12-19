# Proof Audit: Infinite-Randomness Quantum Ising Criticality

All section, theorem, lemma, corollary, and equation numbers below refer to the compiled standalone manuscript `Infinite-Randomness-Quantum-Ising-Criticality.pdf` (47 pages). Every main theorem in the monograph is **unconditional**; no strong-disorder renormalization-group flow or external unproven conjecture is assumed anywhere.

- **[C]** Cited classical result from the published literature (`[1]`–`[15]`: Griffiths and GHS ferromagnetic inequalities, Lieb–Robinson locality, Komlós–Major–Tusnády strong approximation, Neveu–Pitman Brownian extrema renewal, and Dembo–Zeitouni large deviations).
- **[W]** Complete written proof in the paper.
- **[L] Companion Lean 4.36.0 library (`Lean/InfiniteRandomnessIsing/`):** Verified **45-declaration** Lean 4.36.0 + Mathlib v4.36.0 library (**40 unconditional algebraic, spectral, differential, and constant theorems** across `GoldenRatioPersistence.lean`, `FreeFermionSchur.lean`, `ThermalRobin.lean`, `EntanglementRenewal.lean`, and `KibbleZurekFlux.lean`, plus **5 headline interface theorems** `theorem_A`–`theorem_E` in `Paper.lean`, one for each of Theorems A–E, each pairing Lean-proved algebraic/spectral facts with `Prop` fields of `InfiniteRandomnessIsingModel` in `Hypotheses.lean` passed as assumptions rather than formalizing the full probabilistic or operator-theoretic proofs; zero `sorry`, zero custom axioms, standard axioms `propext`, `Classical.choice`, and `Quot.sound` only, verified by `Lean/Audit.lean` and recorded in `Lean/AXIOM-AUDIT.txt`). The full probabilistic, KMT-coupling, free-fermion, and thermodynamic proofs remain on paper (`[W]`).
- **[N] Independent numerical checks (`scripts/`):** `scripts/check_bulk.py` and `scripts/verify_constants.py` (logged in `scripts/VERIFICATION-LOG.txt`) numerically cross-check finite-chain spin determinants, McCoy–Wu transfer Schur complements, projected slow-state overlaps, persistence and fragmentation eigenfunctions, the thermal Robin dispersion, the Refael–Moore renewal moments, the Brownian flux integral $I_*$, and the dimerization overlap singular values.

## Headline Main Theorems (Section 1)

| Claim | Status | Dependencies / Notes on fidelity |
| --- | --- | --- |
| Theorem A (Golden-ratio bulk exponents, off-critical decay, and the McCoy–Wu plane, p. 4) | [W] | **Unconditional**; summarizes Theorems 2.1, 3.1, 3.3, 3.5, and 3.6; algebraic/spectral core formalized in `GoldenRatioPersistence.lean` and `FreeFermionSchur.lean`; headline interface `theorem_A` in `Paper.lean`. |
| Theorem B (Thermal correlation lengths, Robin spectrum, and large deviations, p. 5) | [W] | **Unconditional**; summarizes Theorems 4.1 and 4.2; typical-rate limit, Robin cosine eigenfunction, $\pi^2\sigma^2/8$ saturation, and reflected-walk discrete identities formalized in `ThermalRobin.lean`; headline interface `theorem_B` in `Paper.lean`. |
| Theorem C (Refael–Moore entanglement entropy and Gaussian CLT, p. 5) | [W] | **Unconditional**; summarizes Theorems 5.1 and 5.2; renewal denominator factorization, cumulants $\mathbb{E}[T]=3$ and $\operatorname{Var}(T)=7$, and entropy/CLT constants $\frac{\log 2}{12}$, $\frac{\log 2}{6}$, $\frac{7}{216}$, and $\frac{7}{108}$ formalized in `EntanglementRenewal.lean`; headline interface `theorem_C` in `Paper.lean`. |
| Theorem D (Brownian surviving measure, fragmentation, and golden-ratio dimension, p. 6) | [W] | **Unconditional**; summarizes Theorems 6.3, 6.5, and 6.7 and Corollary 6.6 (plus Lemma 6.8 for Sections 7–8); fragmentation drift identities, Hausdorff dimension $\phi/2$, and surviving-length constants formalized in `EntanglementRenewal.lean`; headline interface `theorem_D` in `Paper.lean`. |
| Theorem E (Activated Kibble–Zurek defect scaling, p. 7) | [W] | **Unconditional**; summarizes Theorem 7.1, Corollary 7.2, and Theorem 8.1; universal flux constants $I_*$, $R_*$, strict positivity $0 < c_{\mathrm{lo}} < c_{\mathrm{hi}}$, and dimerization Gram spectrum formalized in `KibbleZurekFlux.lean`; headline interface `theorem_E` in `Paper.lean`. |

## Section 2: Free-Fermion Spin Determinants and Two-Walk Persistence

| Claim | Status | Dependencies / Notes on fidelity |
| --- | --- | --- |
| Theorem 2.1 (Fixed-end bulk magnetization exponent $x = (3-\sqrt{5})/4$, p. 9) | [W] | Unconditional; combines Lemmas 2.2–2.4, KMT coupling (`[11]`), and Griffiths/GHS inequalities (`[7]`, `[8]`); golden-ratio algebra formalized in `GoldenRatioPersistence.lean`. |
| Lemma 2.2 (Frequency-by-frequency spin-determinant comparison, eqs. (2.5)–(2.7), p. 11) | [W] | Unconditional; Schur complement, monotone/antitone frequency kernel substitution, trace bound, and $-\log u$ chord bound; matrix and scalar cores formalized in `FreeFermionSchur.lean` (`schur_rank_one_inverse`, `one_mode_kernel_lower_bound`, `resolvent_trace_bound`, `neg_log_chord_bound`). |
| Lemma 2.3 (Outward random-walk ranges and Green-function bounds, p. 12) | [W] | Unconditional; exact bidiagonal Green-function expansion and two-sided range-barrier estimates. |
| Lemma 2.4 (Exact killed-Markov persistence eigenfunction and survival asymptotics, eq. (2.9), p. 13) | [W] | Unconditional; exact three-state generator eigenvalue identities formalized in `GoldenRatioPersistence.lean` (`fNeg_zero`, `persistence_eigen_pos`, `persistence_eigen_zero`, `persistence_eigen_neg`); stochastic survival bounds via KMT coupling (`[11]`) and optional stopping. |

## Section 3: Free Chains, Spontaneous Order, Disordered-Phase Decay, and the McCoy–Wu Plane

| Claim | Status | Dependencies / Notes on fidelity |
| --- | --- | --- |
| Theorem 3.1 (Free-line $k$-spin correlations and log-time autocorrelations, p. 16) | [W] | Unconditional; combines Lemma 3.2, Theorem 2.1, GHS inequality (`[8]`), and common-mode transmission. |
| Lemma 3.2 (Projected slow-state overlap determinant bound, p. 16) | [W] | Unconditional; reduces overlap $|\langle\psi, Z_i\xi_i\rangle|$ to Lemma 2.2; cross-checked numerically in `scripts/check_bulk.py`. |
| Theorem 3.3 (Spontaneous bulk magnetization transition and exponent $\nu$, p. 18) | [W] | Unconditional; shifted critical law with drift $\mu > 0$, Griffiths monotonicity (`[7]`), and Lemma 2.4 persistence tails. |
| Lemma 3.4 (Disordered-phase excursion-cost correlation sandwich, p. 19) | [W] | Unconditional; free-fermion determinant bounds controlled by total increment $T_r$ and maximum reverse drop $D_r$. |
| Theorem 3.5 (Disordered-phase quenched rate, moment rate, and $r^{1/3}$ correction, p. 20) | [W] | Unconditional; Lemma 3.4, tilted random-walk Mogulskii/small-ball bounds, and optimal excursion-width balance; AM–GM $r^{1/3}$ infimum constant formalized in `GoldenRatioPersistence.lean` (`stretched_exp_infimum`). |
| Theorem 3.6 (Transfer to the classical McCoy–Wu plane, p. 21) | [W] | Unconditional; exact hyperbolic transfer identity $G_R G_R^T = I + D_R D_R^T$ reduces finite-spacing McCoy–Wu correlations to the same free-fermion comparison as Sections 2–3; $2\times 2$ hyperbolic identity formalized in `FreeFermionSchur.lean` (`mccoy_wu_two_column_identity`). |

## Section 4: Thermal Correlation Lengths, Robin Spectra, and Large Deviations

| Claim | Status | Dependencies / Notes on fidelity |
| --- | --- | --- |
| Theorem 4.1 (Thermal typical rate and Robin-eigenvalue crossover, p. 22) | [W] | Unconditional; combines Lemmas 4.3 and 4.4 with invariance-principle convergence to doubly reflected Brownian motion and Sturm–Liouville Robin principal eigenvalues; typical-rate positivity/critical limit, cosine Robin eigenfunction, and $\pi^2\sigma^2/8$ saturation formalized in `ThermalRobin.lean` (`thermal_typical_rate_pos`, `thermal_typical_rate_critical`, `robin_cosine_eigenfunction`, `robin_critical_eigenvalue_bounds`). |
| Theorem 4.2 (Joint-limit thermal large-deviation principle, p. 23) | [W] | Unconditional; Gärtner–Ellis theorem (`[2]`) applied to the scaled cumulant generating function $-\lambda(q)$ from Theorem 4.1. |
| Lemma 4.3 (Constant-endpoint thermal spin-product reduction, p. 23) | [W] | Unconditional; Griffiths monotonicity (`[7]`) and Matsubara/transfer-matrix exterior-power representation $P_\beta(M)$. |
| Lemma 4.4 (Exterior-power optimization and doubly reflected walk sandwich, p. 24) | [W] | Unconditional; Cauchy–Binet optimal upward truncated variation and exact reduction to the doubly reflected walk regulator; discrete dynamic-programming step and quadratic energy bound formalized in `ThermalRobin.lean` (`doubly_reflected_step_identity`, `doubly_reflected_energy_step`). |

## Section 5: Ground-State Entanglement Entropy and Brownian Range Crossings

| Claim | Status | Dependencies / Notes on fidelity |
| --- | --- | --- |
| Theorem 5.1 (Boundary-cut Refael–Moore entanglement entropy and CLT, p. 27) | [W] | Unconditional; reduces $S_\alpha(I)$ to trace and Hilbert–Schmidt norms of the cut correlation matrix, applies Lemma 5.3, and evaluates the renewal clock Laplace transform; renewal denominator factorization, cumulants, and constants formalized in `EntanglementRenewal.lean` (`renewal_laplace_denom_factor`, `renewal_cumulant_moments`, `refael_moore_entanglement_constants`). |
| Theorem 5.2 (Bulk-interval Refael–Moore entanglement entropy and CLT, p. 27) | [W] | Unconditional; asymptotic independence of the two interval endpoints via Neveu–Pitman excursion decoupling (`[14]`) and Theorem 5.1; bulk constants formalized in `EntanglementRenewal.lean` (`refael_moore_entanglement_constants`). |
| Lemma 5.3 (Opposite-path band localization and crossing-count $L^1$ coupling, p. 29) | [W] | Unconditional; integral rank-one representation, KMT coupling (`[11]`), and band-localized Gram matrix error bounds. |

## Section 6: Brownian Surviving Measures, Exact Fragmentation, and Drifted Renewals

| Claim | Status | Dependencies / Notes on fidelity |
| --- | --- | --- |
| Lemma 6.1 (Geometric characterization of $h$-slope interiors via $Y_x(h)$, p. 32) | [W] | Unconditional; direct excursion decomposition of Neveu–Pitman $h$-extrema (`[14]`). |
| Lemma 6.2 (Palm renewal of Neveu–Pitman $h$-slopes, p. 33) | [W] | Unconditional; Palm inversion and exponential excess law $z \sim \operatorname{Exp}(1)$ from `[14]`. |
| Theorem 6.3 (Exact backward fragmentation branching process, p. 33) | [W] | Unconditional; exact split rate $z$ and $\mathrm{Unif}[0,1]$ child split distribution as $t = \log(h/a)$ increases. |
| Lemma 6.4 (Golden-ratio additive martingale convergence and $L^p$ bounds, p. 34) | [W] | Unconditional; branching-process martingale $e^{-\phi t}(N(t) + \phi Z(t))$, $L^p$ integrability, and almost-sure strict positivity; exact drift identities for $\phi$ and $\psi$ formalized in `EntanglementRenewal.lean` (`fragmentation_martingale_drift`). |
| Theorem 6.5 (Intrinsic surviving measure $\mu_h$, Hausdorff dimension $\phi/2$, and vague recovery, p. 34) | [W] | Unconditional; combines Theorem 6.3, Lemma 6.4, Frostman energy bounds, and dyadic vague convergence; Hausdorff dimension bounds and recovery constant positivity formalized in `EntanglementRenewal.lean` (`surviving_set_hausdorff_dim`, `surviving_length_constants`). |
| Corollary 6.6 (Spatial intensity and critical survival probability limit, p. 35) | [W] | Unconditional; Palm-intensity evaluation of Theorem 6.5; exact rationalized evaluation $(15+7\sqrt{5})/60$ formalized in `EntanglementRenewal.lean` (`surviving_length_constants`). |
| Theorem 6.7 (Quantitative $L^2$ exponential averaging of small-scale marks, p. 35) | [W] | Unconditional; Duhamel expansion and spectral gap of the fragmentation semigroup with left eigenfunction $b(z) = z(z+2\phi-2)(1+z)^{-\phi}$; $b(z)$ eigenfunction relation cross-checked in `scripts/verify_constants.py`. |
| Lemma 6.8 (Drifted Palm slope renewal for $a \ge 0$, p. 36) | [W] | Unconditional; Girsanov tilting of Neveu–Pitman slopes for Brownian motion with drift $a \ge 0$; verified numerically in `scripts/verify_constants.py`. |

## Section 7: Finite-Volume Quantum Sweeps and Opposite Majorana Dimerizations

| Claim | Status | Dependencies / Notes on fidelity |
| --- | --- | --- |
| Theorem 7.1 (Finite-box Kibble–Zurek dimerization bounds and exact binomial law, p. 38) | [W] | Unconditional; combines tilted-extrema contact analysis, Lemma 7.3 adiabatic tracking, and opposite Majorana dimerization overlap Gram matrix; Gram spectrum and sine boundary vanishing formalized in `KibbleZurekFlux.lean` (`dimerization_gram_eigenvalue`, `dimerization_sine_boundary`). |
| Corollary 7.2 (Linear-in-$L$ finite-box wall density bounds, p. 38) | [W] | Unconditional; follows from Theorem 7.1, the Brownian flux integral $I_* = \pi^2/36 - 1/6$, and $R_* = 1/2 - 4I_* > 0$; flux constant bounds formalized in `KibbleZurekFlux.lean` (`RStar_closed_form`, `IStar_pos`, `RStar_pos`, `RStar_lt_half`, `kzLowerConst_pos`, `kzLowerConst_lt_kzUpperConst`). |
| Lemma 7.3 (Anticommutator adiabaticity and smooth spectral-cutoff residual, p. 40) | [W] | Unconditional; resolvent-integral commutator equation and trace-norm remainder control on compact subintervals $[s_0, 1-s_0]$. |

## Section 8: Thermodynamic Kibble–Zurek Scaling in the Infinite Chain

| Claim | Status | Dependencies / Notes on fidelity |
| --- | --- | --- |
| Theorem 8.1 (Thermodynamic-volume-first Kibble–Zurek universal bounds, p. 42) | [W] | Unconditional; combines Lieb–Robinson reduction (`[12]`), Lemmas 8.2 and 8.3, separated contact charts, and macroscopic rank tracking with Lemma 6.8; universal lower and upper constants and activated scaling positivity formalized in `KibbleZurekFlux.lean` (`kzLowerConst_pos`, `kzLowerConst_lt_kzUpperConst`, `kz_activated_scale_pos`). |
| Lemma 8.2 (Exponential resolvent barrier decay, p. 43) | [W] | Unconditional; Combes–Thomas / bidiagonal transfer barrier decay across segments containing a barrier with two-site margins. |
| Lemma 8.3 (Local-window stability of the adiabatic remainder $\mathcal{R}_t$, p. 43) | [W] | Unconditional; iterates Lemma 8.2 across $40$ disjoint barrier buffers to localize $\mathcal{R}_t$ to exponentially accurate local patches. |

## Paper-to-Lean Map (All 45 Audited Declarations)

Every declaration below is audited by `Lean/Audit.lean` and recorded in `Lean/AXIOM-AUDIT.txt` using only standard Lean axioms (`propext`, `Classical.choice`, and `Quot.sound`).

| # | Lean declaration (`InfiniteRandomnessIsing.*`) | Module | Paper reference | Scope / Fidelity |
| --- | --- | --- | --- | --- |
| 1 | `phi_sq` | `GoldenRatioPersistence.lean` | Section 1.1 (p. 3), Theorem A (p. 4) | Unconditional exact identity $\phi^2 = \phi + 1$. |
| 2 | `phi_pos` | `GoldenRatioPersistence.lean` | Section 1.1 (p. 3) | Unconditional exact positivity $\phi > 0$. |
| 3 | `nu_eq_closed_form` | `GoldenRatioPersistence.lean` | Section 1.1 (p. 3), Theorem A (p. 4) | Unconditional exact identity $\nu = (3-\sqrt{5})/2$. |
| 4 | `bulkDim_eq_closed_form` | `GoldenRatioPersistence.lean` | Section 1.1 (p. 3), Theorem A (p. 4) | Unconditional exact identity $x = (3-\sqrt{5})/4$. |
| 5 | `nu_char_eq` | `GoldenRatioPersistence.lean` | Section 2.3 (p. 13), Lemma 2.4 | Unconditional exact characteristic equation $\nu^2 - 3\nu + 1 = 0$. |
| 6 | `bulkDim_char_eq` | `GoldenRatioPersistence.lean` | Section 1.1 (p. 3), Appendix A (p. 46) | Unconditional exact characteristic equation $x^2 - \frac{3}{2}x + \frac{1}{4} = 0$. |
| 7 | `nu_bounds` | `GoldenRatioPersistence.lean` | Section 2.3 (p. 13) | Unconditional exact bounds $0 < \nu < 1$. |
| 8 | `bulkDim_bounds` | `GoldenRatioPersistence.lean` | Section 1.1 (p. 3) | Unconditional exact bounds $0 < x < 1/2$. |
| 9 | `psi_eq_neg_inv_phi` | `GoldenRatioPersistence.lean` | Section 6.2 (p. 33) | Unconditional exact identity $\psi = 1 - \phi = -\phi^{-1}$. |
| 10 | `fNeg_zero` | `GoldenRatioPersistence.lean` | Lemma 2.4, eq. (2.9) (p. 14) | Unconditional exact killing boundary condition $f_-(0) = 0$. |
| 11 | `persistence_eigen_pos` | `GoldenRatioPersistence.lean` | Lemma 2.4, eq. (2.9) (p. 14) | Unconditional exact killed-Markov generator identity at state $+$. |
| 12 | `persistence_eigen_zero` | `GoldenRatioPersistence.lean` | Lemma 2.4, eq. (2.9) (p. 14) | Unconditional exact killed-Markov generator identity at state $0$. |
| 13 | `persistence_eigen_neg` | `GoldenRatioPersistence.lean` | Lemma 2.4, eq. (2.9) (p. 14) | Unconditional exact killed-Markov generator identity at state $-$. |
| 14 | `stretched_exp_infimum` | `GoldenRatioPersistence.lean` | Theorem 3.5 (p. 20) | Unconditional exact AM–GM lower bound $\frac{3}{2}(2\kappa\theta^2)^{1/3} \le \theta w + \kappa/w^2$. |
| 15 | `schur_rank_one_inverse` | `FreeFermionSchur.lean` | Lemma 2.2 (p. 11) | Unconditional exact Sherman–Morrison rank-one Schur-complement inverse in `Matrix (Fin n) (Fin n) ℝ`. |
| 16 | `one_mode_kernel_lower_bound` | `FreeFermionSchur.lean` | Lemma 2.2 (p. 11) | Unconditional exact monotone/antitone frequency-kernel lower bound $K(\omega) \ge K(\Omega)\omega^2/(\Omega^2+\omega^2)$. |
| 17 | `resolvent_trace_bound` | `FreeFermionSchur.lean` | Lemma 2.2, eq. (2.6) (p. 11) | Unconditional exact spectral trace bound $\sqrt{\lambda}/(\lambda+\omega^2)^2 \le 1/(2\omega(\lambda+\omega^2))$. |
| 18 | `neg_log_chord_bound` | `FreeFermionSchur.lean` | Lemma 2.2, eq. (2.7) (p. 11) | Unconditional exact concavity chord bound $-\log u \le (1 + \log(1+R))(1 - u)$ on $[(1+R)^{-1}, 1]$. |
| 19 | `mccoy_wu_two_column_identity` | `FreeFermionSchur.lean` | Section 3.5, Theorem 3.6 (p. 21) | Unconditional exact $2\times 2$ McCoy–Wu hyperbolic transfer identity $G G^T = I + D D^T$. |
| 20 | `thermal_typical_rate_pos` | `ThermalRobin.lean` | Theorem 4.1 (p. 22) | Unconditional exact positivity of $\alpha/(e^{2\alpha/\sigma^2} - 1)$ for $\alpha \ne 0$, $\sigma > 0$. |
| 21 | `thermal_typical_rate_critical` | `ThermalRobin.lean` | Theorem 4.1 (p. 22) | Unconditional exact limit $\lim_{\alpha \to 0} \alpha/(e^{2\alpha/\sigma^2} - 1) = \sigma^2/2$. |
| 22 | `robin_cosine_eigenfunction` | `ThermalRobin.lean` | Section 4.3, eq. (4.4) (p. 26) | Unconditional exact Neumann, Robin, and Sturm–Liouville ODE verification for $\cos(kx)$. |
| 23 | `robin_critical_eigenvalue_bounds` | `ThermalRobin.lean` | Theorem 4.1 (p. 22), Section 4.3 (p. 26) | Unconditional exact bounds $0 < \sigma^2 k^2/2 < \pi^2\sigma^2/8$ and Dirichlet saturation at $k = \pi/2$. |
| 24 | `doubly_reflected_step_identity` | `ThermalRobin.lean` | Section 4.2, Lemma 4.4 (p. 24) | Unconditional exact dynamic-programming to doubly-reflected-walk step identity. |
| 25 | `doubly_reflected_energy_step` | `ThermalRobin.lean` | Section 4.3 (p. 25) | Unconditional exact quadratic energy inequality $2b\Delta U \le 2Y\Delta S + \Delta S^2 + Y^2 - Y'^2$. |
| 26 | `renewal_laplace_denom_factor` | `EntanglementRenewal.lean` | Section 5.3, eq. (5.9) (p. 31) | Unconditional exact factorization $q^2 + 3q + 1 = (q + \frac{3-\sqrt{5}}{2})(q + \frac{3+\sqrt{5}}{2})$. |
| 27 | `renewal_cumulant_moments` | `EntanglementRenewal.lean` | Section 5.3, eq. (5.9) (p. 31) | Unconditional exact first and second cumulant derivatives $\mathbb{E}[T] = 3$ and $\operatorname{Var}(T) = 7$. |
| 28 | `refael_moore_entanglement_constants` | `EntanglementRenewal.lean` | Theorems 5.1 & 5.2 (p. 27) | Unconditional exact evaluation of $\frac{\log 2}{12}$, $\frac{\log 2}{6}$, $\frac{7}{216}$, and $\frac{7}{108}$. |
| 29 | `fragmentation_martingale_drift` | `EntanglementRenewal.lean` | Section 6.2, Lemma 6.4 (p. 34) | Unconditional exact backward-fragmentation drift identities for $\phi$ and $\psi$. |
| 30 | `surviving_set_hausdorff_dim` | `EntanglementRenewal.lean` | Theorem 6.5 (p. 34) | Unconditional exact Hausdorff dimension identity $\phi/2 = (1+\sqrt{5})/4 \in (1/2, 1)$. |
| 31 | `surviving_length_constants` | `EntanglementRenewal.lean` | Theorem 6.5 (p. 34) & Corollary 6.6 (p. 35) | Unconditional exact positivity and rationalized identity $\frac{(1+2\phi)(1+\phi)}{6(1+\phi^2)} = \frac{15+7\sqrt{5}}{60}$. |
| 32 | `RStar_closed_form` | `KibbleZurekFlux.lean` | Theorem E (p. 7), Section 7.1 (p. 39) | Unconditional exact identity $R_* = \frac{7}{6} - \frac{\pi^2}{9}$. |
| 33 | `IStar_pos` | `KibbleZurekFlux.lean` | Section 7.1, eq. (7.4) (p. 38) | Unconditional exact positivity $I_* = \pi^2/36 - 1/6 > 0$. |
| 34 | `RStar_pos` | `KibbleZurekFlux.lean` | Theorem E (p. 7), Section 7.1 (p. 39) | Unconditional exact positivity $R_* > 0$. |
| 35 | `RStar_lt_half` | `KibbleZurekFlux.lean` | Section 7.1, eq. (7.5) (p. 39) | Unconditional exact bound $R_* < 1/2$. |
| 36 | `kzLowerConst_pos` | `KibbleZurekFlux.lean` | Theorem 8.1, eq. (8.1) (p. 42) | Unconditional exact strict positivity $\frac{R_*}{2} - \frac{\sin(2\pi R_*)}{4\pi} > 0$. |
| 37 | `kzLowerConst_lt_kzUpperConst` | `KibbleZurekFlux.lean` | Theorem 8.1, eq. (8.1) (p. 42) | Unconditional exact ordering $c_{\mathrm{lo}} < \frac{1}{2} + 2I_*$. |
| 38 | `kz_activated_scale_pos` | `KibbleZurekFlux.lean` | Theorem E (p. 7), Theorem 8.1 (p. 42) | Unconditional exact positivity $\sigma^2/(\log \tau)^2 > 0$ for $\sigma > 0$, $\tau > 1$. |
| 39 | `dimerization_gram_eigenvalue` | `KibbleZurekFlux.lean` | Section 7.3, Theorem 7.1 (pp. 38, 41) | Unconditional exact sine-eigenvector eigenvalue equation $\sin^2(\pi(m-k)/(2m))$ for the dimerization overlap Gram matrix. |
| 40 | `dimerization_sine_boundary` | `KibbleZurekFlux.lean` | Section 7.3 (p. 41) | Unconditional exact Dirichlet boundary vanishing of the sine eigenvector at $j = 0$ and $j = m$. |
| 41 | `theorem_A` | `Paper.lean` | Theorem A (p. 4) | Headline interface pairing Lean-proved golden-ratio identities (#4, #5, #6) with `Prop` fields of `InfiniteRandomnessIsingModel` passed as assumptions. |
| 42 | `theorem_B` | `Paper.lean` | Theorem B (p. 5) | Headline interface pairing Lean-proved thermal critical limit and $\pi^2\sigma^2/8$ saturation (#21, #23) with `Prop` fields of `InfiniteRandomnessIsingModel` passed as assumptions. |
| 43 | `theorem_C` | `Paper.lean` | Theorem C (p. 5) | Headline interface pairing Lean-proved Refael–Moore entropy and CLT constants (#28) with `Prop` fields of `InfiniteRandomnessIsingModel` passed as assumptions. |
| 44 | `theorem_D` | `Paper.lean` | Theorem D (p. 6) | Headline interface pairing Lean-proved Hausdorff dimension and fragmentation drift (#29, #30) with `Prop` fields of `InfiniteRandomnessIsingModel` passed as assumptions. |
| 45 | `theorem_E` | `Paper.lean` | Theorem E (p. 7) | Headline interface pairing Lean-proved Kibble–Zurek universal flux bounds (#33, #34, #36, #37) with `Prop` fields of `InfiniteRandomnessIsingModel` passed as assumptions. |
