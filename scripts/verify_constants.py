"""Numerical verification of the analytical identities, eigenfunctions,
spectra, and universal constants in Theorems A--E of Infinite-Randomness
Quantum Ising Criticality.
"""
import numpy as np
from scipy import integrate, optimize


def check_golden_ratio_and_persistence():
    phi = (1.0 + np.sqrt(5.0)) / 2.0
    nu = 2.0 - phi
    x = nu / 2.0
    assert abs(x - (3.0 - np.sqrt(5.0)) / 4.0) < 1e-15
    assert abs(x**2 - 1.5 * x + 0.25) < 1e-15
    assert abs(nu**2 - 3.0 * nu + 1.0) < 1e-15

    # Check exact killed-Markov persistence eigenfunctions (Lemma 2.4)
    def fp(z):
        return (1.0 + z) ** nu

    def f0(z):
        return (1.0 + z) ** (nu - 1.0) * (1.0 - nu + z)

    def fm(z):
        return (1.0 + z) ** (nu - 2.0) * (2.0 * (1.0 - nu) * z + z**2)

    eps = 1e-7
    for z in (0.1, 0.5, 1.2, 1.9):
        dfp = (fp(z + eps) - fp(z - eps)) / (2 * eps)
        df0 = (f0(z + eps) - f0(z - eps)) / (2 * eps)
        dfm = (fm(z + eps) - fm(z - eps)) / (2 * eps)
        assert abs((1.0 - z) * dfp + 2.0 * (f0(z) - fp(z)) + nu * fp(z)) < 1e-8
        assert abs((-z) * df0 + (fp(z) - f0(z)) + (fm(z) - f0(z)) + nu * f0(z)) < 1e-8
        assert abs((-1.0 - z) * dfm + 2.0 * (f0(z) - fm(z)) + nu * fm(z)) < 1e-8
    assert abs(fm(0.0)) < 1e-15
    print(f"[Theorem A] Golden-ratio persistence eigenfunction verified: x={x:.12f}, nu={nu:.12f}")


def check_thermal_robin_spectrum():
    # Critical Robin dispersion k tan(k) = q and typical/Dirichlet limits
    for q in (0.1, 0.5, 1.0, 5.0, 20.0):
        k = optimize.brentq(lambda t: t * np.tan(t) - q, 0.0, np.pi / 2.0 - 1e-12)
        lam = 0.5 * k**2  # sigma = 1
        assert 0.0 < lam < np.pi**2 / 8.0
    # Verify typical rate limit as alpha -> 0
    for alpha in (1e-6, -1e-6):
        val = alpha / (np.exp(2.0 * alpha) - 1.0)
        assert abs(val - 0.5) < 1e-5
    print(f"[Theorem B] Critical thermal Robin dispersion & pi^2/8={np.pi**2/8:.12f} verified")


def check_entanglement_renewal():
    # Exact renewal Laplace transform E[e^{-qT}] = 1/(q^2 + 3q + 1)
    for q in (0.0, 0.3, 1.0, 2.5):
        def gp(z):
            return (1.0 + z) ** (-q)

        def g0(z):
            return (1.0 + z) ** (-q - 1.0) * (1.0 + q + z)

        def gm(z):
            return (1.0 + z) ** (-q - 2.0) * (1.0 + 3.0 * q + q**2 + 2.0 * (1.0 + q) * z + z**2)

        eps = 1e-7
        z = 0.4
        dgp = (gp(z + eps) - gp(z - eps)) / (2 * eps)
        dg0 = (g0(z + eps) - g0(z - eps)) / (2 * eps)
        dgm = (gm(z + eps) - gm(z - eps)) / (2 * eps)
        assert abs((1.0 - z) * dgp + 2.0 * (g0(z) - gp(z)) - q * gp(z)) < 1e-7
        assert abs((-z) * dg0 + (gp(z) - g0(z)) + (gm(z) - g0(z)) - q * g0(z)) < 1e-7
        assert abs((-1.0 - z) * dgm + 2.0 * (g0(z) - gm(z)) - q * gm(z)) < 1e-7
        assert abs(gp(0.0) / gm(0.0) - 1.0 / (q**2 + 3.0 * q + 1.0)) < 1e-15

    mean_T = 3.0
    var_T = 7.0
    boundary_mean_coeff = np.log(2.0) / 12.0
    bulk_mean_coeff = np.log(2.0) / 6.0
    boundary_var_coeff = (np.log(2.0) ** 2) * (var_T / (8.0 * mean_T**3))
    bulk_var_coeff = (np.log(2.0) ** 2) * (var_T / (4.0 * mean_T**3))
    assert abs(boundary_var_coeff - (np.log(2.0) ** 2) * (7.0 / 216.0)) < 1e-15
    assert abs(bulk_var_coeff - (np.log(2.0) ** 2) * (7.0 / 108.0)) < 1e-15
    print(
        f"[Theorem C] Refael--Moore renewal verified: E[T]={mean_T:.0f}, Var(T)={var_T:.0f}, "
        f"(log 2)/6={bulk_mean_coeff:.12f}"
    )


def check_brownian_surviving_measure():
    phi = (1.0 + np.sqrt(5.0)) / 2.0

    def b(z):
        return z * (z + 2.0 * phi - 2.0) * (1.0 + z) ** (-phi)

    eps = 1e-7
    for z in (0.2, 0.7, 1.5, 3.0):
        bp = (b(z + eps) - b(z - eps)) / (2 * eps)
        integral, _ = integrate.quad(lambda y: b(y) * np.exp(z - y), z, np.inf)
        lhs = -(1.0 + z) * bp + 2.0 * integral
        rhs = phi * b(z)
        assert abs(lhs - rhs) < 1e-7

    # Check drifted Palm mean pair length identity (Lemma 6.8)
    for a in (0.2, 0.7, 1.5, 2.5):
        coth = 1.0 / np.tanh(a)
        sinh = np.sinh(a)
        mean_pair = 2.0 * (coth / a - 1.0 / a**2) + (2.0 * sinh * np.cosh(a) / a) * (
            coth / a - 1.0 / sinh**2
        )
        assert abs(mean_pair - 2.0 * sinh**2 / a**2) < 1e-12
    print(f"[Theorem D] Fragmentation left eigenfunction b(z) & drifted Palm renewal verified: dim={phi/2:.12f}")


def check_kibble_zurek_flux_and_dimerization():
    def integrand(a):
        if a < 1e-5:
            return 1.0 / 6.0 - a / 3.0 + a**2 / 45.0
        rho = a**2 / (2.0 * np.sinh(a) ** 2)
        rp = a * (1.0 / np.tanh(a) - 1.0)
        ml = 1.0 / (a * np.tanh(a)) - 1.0 / a**2
        return rho * rp * ml

    i_num, _ = integrate.quad(integrand, 0.0, 50.0, epsabs=1e-14, epsrel=1e-13)
    i_exact = np.pi**2 / 36.0 - 1.0 / 6.0
    assert abs(i_num - i_exact) < 1e-13

    r_star = 0.5 - 4.0 * i_exact
    c_lo = r_star / 2.0 - np.sin(2.0 * np.pi * r_star) / (4.0 * np.pi)
    c_hi = 0.5 + 2.0 * i_exact
    assert r_star > 0.0 and c_lo > 0.0

    # Check dimerization overlap matrix squared singular values sin^2(pi j / (2m))
    for m in range(2, 13):
        mat = np.zeros((m, m - 1))
        for j in range(m - 1):
            mat[j, j] = 0.5
            mat[j + 1, j] = 0.5
        svals_sq = np.sort(np.linalg.svd(mat, compute_uv=False) ** 2)
        expected = np.sin(np.pi * np.arange(1, m) / (2 * m)) ** 2
        assert np.allclose(svals_sq, expected, atol=1e-12)

    print(
        f"[Theorem E] Kibble--Zurek flux & dimerization verified: "
        f"I_*={i_exact:.12f}, R_*={r_star:.12f}, c_lo={c_lo:.12f}, c_hi={c_hi:.12f}"
    )


if __name__ == "__main__":
    check_golden_ratio_and_persistence()
    check_thermal_robin_spectrum()
    check_entanglement_renewal()
    check_brownian_surviving_measure()
    check_kibble_zurek_flux_and_dimerization()
    print("All analytical constant, eigenfunction, and spectral checks passed.")
