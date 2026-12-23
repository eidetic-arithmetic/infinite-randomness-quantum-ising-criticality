# Critical Ising correlation amplitudes

**Research draft — 23 December 2026.** From the Jason Gray mathematics programme. The original 13 December 2026 research manuscripts are preserved without editorial alterations.

**Start with [Pointwise bulk correlations in the random Ising systems](pointwise.pdf) ([LaTeX](pointwise.tex)), Theorems 1.1 and 6.1.** The paper presents a written argument for an exact leading equivalent, beyond the logarithmic exponent in the published 47-page monograph. For i.i.d. coupling pairs in a compact positive rectangle in the full-line transverse-field chain or McCoy–Wu plane, set $W_i=\log(j_i/h_i)$ or $W_i=2J_i+\log\tanh b_i$ respectively. At criticality $\mathbb E W_i=0$ and $\operatorname{Var}W_i=\sigma^2>0$. In the ground state or infinite plane, at equal times and for each fixed $p>0$, the manuscript derives

$$\mathbb E\langle Z_0 Z_n\rangle^p \sim c_p^2\,\sigma^{2\phi}\,\mathcal C\,n^{-(2-\phi)},\qquad \phi=(1+\sqrt5)/2,\quad 0<\mathcal C<\infty.$$

The constant $c_p$ is the positive microscopic one-pin constant, normalized by $\lim_{H\to\infty}H^{2-\phi}\mathbb E M_0^0(H)^p=\frac{\sigma^2(1+\phi)}2c_p$, with the first-range one-pin test defined in the paper. The universal $\mathcal C$ comes from the Brownian pair-separation measure at slope deletions. The more general result concerns distinct scaled positions and products of conditional Euclidean correlations in overlapping replicas of the **same** disorder: the local factor occurs once per distinct site with the sum of its incident powers. Atom laws and dependence within each coupling pair are allowed; the pairs are independent and identically distributed across sites/columns. The statement is not a claim for arbitrary unbounded or correlated disorder or real-time correlations.

## Proof dependencies

The following companion manuscripts are the exact upstream versions, included because the pointwise argument imports their estimates and normalizations:

| Manuscript | Role |
|---|---|
| [Bulk exponent](bulk.pdf) · [source](bulk.tex) | Finite spin formulas, random-walk range and persistence estimates; compare the original public exponent theorem. |
| [Surviving Brownian slopes](support.pdf) · [source](support.tex) | Intrinsic mass and slope refinement, measure construction. |
| [Continuum surviving Ising field](field.pdf) · [source](field.tex) | Spin localization and positive microscopic one-pin constants. |
| [Signed Brownian clusters](signed.pdf) · [source](signed.tex) | Conditional spin moments and parity of retained/deleted cluster labels. |
| [Near-critical crossover](crossover.pdf) · [source](crossover.tex) | Drifted measures and one-pin normalization. |
| [Logarithmic space-time field](spacetime.pdf) · [source](spacetime.tex) | Log-time and thermal sign comparisons. |
| [Entanglement](entropy.pdf) · [source](entropy.tex) | Spatial localization input used in the continuum field. |
| [Thermal formulas](thermal.pdf) · [source](thermal.tex) | Finite-temperature endpoint and thermal comparisons in the space-time argument. |

This is a written research proof package, **not** a new Lean certificate or peer-reviewed proof. The existing public Lean monograph has finite transfer and numerical ingredients; its free-line critical assertion is an assumed interface, not a verification of this new leading amplitude. The [finite bulk checker](check_bulk.py) concerns supporting finite formula identities only. No fresh computational or formal replay is claimed by this draft release. The companion PDFs and LaTeX are exact archival snapshots and can be built independently with three passes of pdfLaTeX. [Checksums](SHA256SUMS) cover the draft package files.

[Related public work-in-progress Ising notes](https://github.com/eidetic-arithmetic/born-rule/tree/main/work-in-progress/golden-ratio-ising-exponent).
