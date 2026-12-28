#!/usr/bin/env python3
"""Grid experiment for the balanced Euler envelope on a short interval.

Run with python3 envelope.py. The sole external dependency is NumPy.
All values are floating-point diagnostics, with no certified error bars.
The code uses neither a zero list nor any input files.
"""
from math import atan, exp, log, pi, sqrt, tanh
import sys

import numpy as np


C = -0.5772156649015328606 - log(2 * pi)
GRIDS = (1024, 4096, 16384)
LOGS = (3, 4, 8, 16, 32, 64, 128)
CAPS = (0.25, 0.5, 1, 1.25, 1.5, 1.6, 1.75)


def inner(x, y):
    # Interior nodes only. Our products vanish at both endpoints.
    return np.sum(x * y) / (len(x) + 1)


def bump(n):
    """Normalize the fixed C-infinity shape at s=i/n, i=1,...,n-1."""
    s = np.arange(1, n) / n
    u = (8 / 3) * (s - 0.5)
    f = np.zeros_like(s)
    inside = np.abs(u) < 1
    f[inside] = np.exp(1 - 1 / (1 - u[inside] ** 2))
    return s, f / sqrt(inner(f, f))


class Operator:
    """B = a I - W. Omitting ell gives the limiting operator P."""

    def __init__(self, n, ell=None):
        j = np.arange(1, n + 1)
        if ell is None:
            weights = 0.5 / j
            self.tail = 0.0
        else:
            delta = exp(-ell)
            h = delta / n
            weights = h * np.exp(-0.5 * h * j) / (-np.expm1(-2 * h * j))
            v = tanh(delta / 4)
            self.tail = ell + C + log((delta / 4) / v) - 2 * atan(v)
        weights[-1] *= 0.5
        self.a = self.tail + 2 * np.sum(weights)
        # At shifts 0 and n the off-diagonal matrix has no entries.
        row = np.r_[0.0, weights[:-1], 0.0, weights[-2::-1]]
        self.spectrum = np.fft.rfft(row)

    def W(self, x):
        m = len(x)
        transformed = np.fft.rfft(x, n=2 * (m + 1))
        return np.fft.irfft(self.spectrum * transformed)[:m]

    def __call__(self, x):
        return self.a * x - self.W(x)


def comparison(f, c=1.0):
    """Leading and first correction terms for T=sqrt(2)*tau/U and d."""
    p = Operator(len(f) + 1)
    pf = p(f)
    df = C * inner(f, f) + inner(f, pf)
    k = len(f) // 2  # unique maximum at 1/2
    t0 = f[k]
    t1 = pf[k] + (C - 0.5 * df) * t0
    v = np.minimum(f, c)
    dv = C * inner(v, v) + inner(v, p(v))
    d0 = inner(f - v, f - v)
    d1 = df * (inner(v, v) + c * np.sum(f - v) / (len(f) + 1)) - dv
    return np.array([t0, t1, d0, d1])


class Experiment:
    """The support is inside [0, delta], so there are no prime shifts."""

    def __init__(self, s, f, ell):
        self.f = f
        self.ell = ell
        delta = exp(-ell)
        self.B = Operator(len(f) + 1, ell)
        if self.B.tail <= 0 or delta >= log(2):
            raise ValueError("Need a positive tail and a short interval")
        self.bf = self.B(f)
        ep = np.exp(0.5 * delta * s)
        em = np.exp(-0.5 * delta * s)
        ip, im = inner(ep, f), inner(em, f)
        # z=delta*A^2/2 enforces Q(A F_delta)=1 with BOTH mass terms.
        self.z = 1 / (inner(f, self.bf) + 2 * delta * ip * im)
        self.poles = delta * (ip * em + im * ep)
        self.scale = 0.5 * sqrt(ell / self.z) * (ep + em)
        self.mass_cap = 2 * delta * sqrt(self.z / ell) * max(ip, im)
        self.T = np.max((self.bf + self.poles) / self.scale)
        if self.T <= max(self.mass_cap, sqrt(2 * delta / ell)):
            raise ValueError("Grid maximum does not clear masses and energy floor")

    def length(self, c):
        """Adjusted widths x=y=c U/sqrt(2). Return d and iteration count."""
        if c <= self.mass_cap:
            raise ValueError("Need positive raw widths")
        b = c * self.scale - self.poles
        v = self.f
        for steps in range(1, 1001):
            nxt = np.minimum(self.f, (b + self.B.W(v)) / self.B.a)
            change = v - nxt
            if np.min(change) < -1e-13 or np.min(nxt) < 0:
                raise ArithmeticError("Loss of monotonicity or positivity")
            v = nxt
            if np.max(np.abs(change)) <= 1e-13:
                break
        else:
            raise ArithmeticError("Iteration limit reached")
        # Check b-Bv >= 0 and complementarity, including the contact set.
        removed = self.f - v
        gradient = b - self.B(v)
        if np.min(gradient) < -1e-10 or np.max(np.abs(gradient * removed)) > 1e-10:
            raise ArithmeticError("Large obstacle residual")
        gain = self.z * inner(removed, 2 * (self.bf - b) - self.B(removed))
        return gain, steps


def main():
    print("Python", sys.version.split()[0], "NumPy", np.__version__)
    print("Grid diagnostics only. T=sqrt(2)*tau/U, x=y=c*U/sqrt(2).")
    print("Each row gives T followed by d at the indicated values of c.")
    previous = None
    for n in GRIDS:
        s, f = bump(n)
        coeffs = comparison(f)
        print(f"\nn={n}    T0 T1 d0(1) d1(1)", *(f"{x:.10f}" for x in coeffs))
        print("ell           T", *(f"{c:12g}" for c in CAPS))
        rows = []
        longest = 0
        for ell in LOGS:
            ex = Experiment(s, f, ell)
            results = [ex.length(c) for c in CAPS]
            longest = max(longest, max(steps for _, steps in results))
            row = [ex.T] + [gain for gain, _ in results]
            rows.append(row)
            print(f"{ell:3}", *(f"{x:12.9f}" for x in row))
        print("Longest iteration count", longest)
        current = np.array(rows)
        if previous is not None:
            change = np.abs(current - previous)
            print("Max grid change in T and d",
                  f"{np.max(change[:, 0]):.3g}", f"{np.max(change[:, 1:]):.3g}")
        previous = current

    ell = LOGS[0]
    unit = sqrt(ell * exp(ell) / 2)
    print(f"\nFinite widths at ell={ell}, n={n}, tau={current[0,0] * unit:.9f}")
    print("   c           x=y             s             d")
    for c, d in zip(CAPS, current[0, 1:]):
        width = c * unit
        sections = width**2 - 1 + d
        print(f"{c:5g} {width:13.9f} {sections:13.9f} {d:13.9f}")

    t0, t1, d0, d1 = coeffs
    print(f"\nFinest grid at c=1, n={n}")
    print("ell     T       T0+T1/ell     d       d0+d1/ell    ell*(T-T0)  ell*(d-d0)")
    for ell, row in zip(LOGS, current):
        t, d = row[0], row[1 + CAPS.index(1)]
        data = (t, t0 + t1 / ell, d, d0 + d1 / ell, ell * (t - t0), ell * (d - d0))
        print(f"{ell:3}", *(f"{x:11.7f}" for x in data))


if __name__ == "__main__":
    main()
