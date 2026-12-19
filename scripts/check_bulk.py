"""Independent finite-chain checks of the spin, transfer-matrix, and slow-state
identities in Infinite-Randomness Quantum Ising Criticality (Sections 2 and 3).

Requires NumPy and SciPy. These are exact numerical checks of the finite-volume
free-fermion reductions, Schur-complement comparisons, and projected slow-state
overlap and residual bounds across 80 random chain and McCoy--Wu realizations.
"""
from itertools import product

import numpy as np
from numpy.linalg import det, eigh, norm, solve, svd
from numpy.testing import assert_allclose
from scipy.linalg import null_space


def near(a, b):
    assert_allclose(a, b, atol=5e-9, rtol=1e-8)


def full_spins(j, h, plane, fixed):
    """Direct matrices on all spin assignments, using the physical coefficients."""
    n = len(h)
    z = np.asarray(list(product((1, -1), repeat=n)), dtype=float)
    if fixed:
        z = z[z[:, -1] == 1]
    bonds = (z[:, 1:] * z[:, :-1]) @ j
    if plane:
        # Vertical coupling J, horizontal b. Transfer directly by Boltzmann weight.
        weight = (z * h) @ z.T + (bonds[:, None] + bonds[None, :]) / 2
        mat = np.exp(weight)
    else:
        mat = np.diag(bonds)
        indices = np.arange(len(z))
        for k in range(n - fixed):
            mat[indices, indices ^ (len(z) >> (k + 1))] = h[k]
        mat /= 2
    eigenvalues, eigenvectors = eigh(mat)
    psi = abs(eigenvectors[:, -1])
    energies = np.log(eigenvalues[-1] / eigenvalues) if plane else eigenvalues[-1] - eigenvalues
    return z, psi, energies, eigenvectors


def reduction(j, h, plane, fixed):
    if plane:
        a = np.arctanh(np.exp(-2 * h))
        if fixed:
            a[-1] = 0
        b = np.r_[0.0, j, 0.0]
        diagonal = np.sinh(a) * np.cosh(b[:-1])
        bond = np.cosh(a[:-1]) * np.sinh(b[1:-1])
        g = np.diag(np.cosh(a) * np.cosh(b[1:])) - np.diag(np.sinh(a[1:]) * np.sinh(b[1:-1]), -1)
    else:
        diagonal, bond = h, j
        g = np.eye(len(h))
    d = np.diag(diagonal) - np.diag(bond, 1)
    if fixed:
        d = d[:-1]
        g = g[:-1, :-1]
    left, values, right = svd(d, full_matrices=False)
    if plane:
        near(g @ g.T, np.eye(len(d)) + d @ d.T)
        left = (g.T @ left) / np.sqrt(1 + values**2)
    return d, g, left @ right, values


def jacobi_function(a, plane):
    values, vectors = eigh(a)
    return (vectors / np.sqrt(values * (1 + values if plane else 1.0))) @ vectors.T


def overlap_direct(i, w, z, psi):
    """Use gamma_{2k} P = Z_k X_{k+1} ... X_n and P psi = psi."""
    indices = np.arange(len(z))
    state = sum(
        coeff * z[:, k] * psi[indices ^ ((len(z) >> (k + 1)) - 1)]
        for k, coeff in enumerate(w, start=i)
    )
    near(norm(state), 1.0)
    return abs((psi * z[:, i]) @ state), state


def sample(n, rng, plane):
    h = rng.uniform(0.32, 0.65, n) if plane else rng.uniform(0.6, 1.4, n)
    j = rng.uniform(0.29, 0.62, n - 1) if plane else rng.uniform(0.5, 1.5, n - 1)
    for fixed in (False, True):
        z, psi, energies, vectors = full_spins(j, h, plane, fixed)
        d, g, u, values = reduction(j, h, plane, fixed)
        near(energies[-2], (2 * np.arcsinh(values[-1])) if plane else values[-1])
        kernel = jacobi_function(d @ d.T, plane)
        for i in range(n - 1):
            for k in range(i + 1, n):
                near((psi * z[:, i]) @ (psi * z[:, k]), abs(det(u[i:k, i + 1 : k + 1])))
            f, gr = d[i:, i + 1 :], g[i:, i:]
            if fixed:
                mag = (psi**2) @ z[:, i]
                a = f @ f.T
                near(mag, det(kernel[i:, i:]) * det(gr) * abs(det(f)))
                left = d[:i, : i + 1]
                for omega in (0.003, 0.05, 0.15, 0.65, 1.0):
                    gl = omega * solve(left.T @ left + omega**2 * np.eye(i + 1), np.eye(i + 1))[-1, -1]
                    rr = solve(a + omega**2 * np.eye(len(f)), np.eye(len(f)))[0, 0]
                    kval = d[i, i] ** 2 * omega * gl
                    small = np.zeros((len(f) + 1, len(f) + 1))
                    small[0, 0], small[1, 0], small[1:, 1:] = omega, np.sqrt(kval), f
                    compare = jacobi_function(small @ small.T, plane)[1:, 1:] - kernel[i:, i:]
                    assert np.min(eigh(compare)[0]) > -2e-7
                    if omega == 1.0 and plane:
                        near(det(gr) ** 2, det(np.eye(len(f)) + a) * (1 + kval * rr))
                    if not plane:
                        assert mag <= 2 / np.sqrt(1 + kval * rr) + 1e-8
                continue
            v = null_space(f.T)[:, 0]
            w = gr.T @ v
            factor = det(gr) / norm(w)
            w /= norm(w)
            overlap, slow_state = overlap_direct(i, w, z, psi)
            row_basis = null_space(w[None, :])
            near(overlap, abs(det(row_basis.T @ u[i:, i + 1 :])))
            reduced = null_space(v[None, :])
            near(overlap, factor * det(reduced.T @ kernel[i:, i:] @ reduced) * abs(det(reduced.T @ f)))
            residual = norm(energies * (vectors.T @ slow_state))
            if plane:
                extended = np.r_[np.zeros(i), w]
                assert residual <= 2 * norm(d.T @ g @ extended) + 1e-8
            else:
                near(residual, abs(h[i] * v[0]))


if __name__ == "__main__":
    rng = np.random.default_rng(761143)
    for size in range(3, 8):
        for model in (False, True):
            for _ in range(4):
                sample(size, rng, model)
    print("All 80 dense spin/transfer comparisons and all cut tests passed.")
