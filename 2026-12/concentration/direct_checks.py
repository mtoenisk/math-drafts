"""Independent small-grid checks of the short-support experiment."""
from math import cosh, exp, log, pi, sqrt
import numpy as np

from envelope import Experiment, Operator, bump, CAPS, LOGS

def dense(n,ell):
    indices = np.arange(1,n)
    B = np.zeros((n-1,n-1))
    # Full row sums of the differenced integral, before any FFT embedding.
    for i in indices:
        for j in range(1,n+1):
            r = j / n
            if ell is None:
                w = 1/(2*r)
            else:
                delta = exp(-ell)
                w = delta * exp(-delta*r/2) / (-np.expm1(-2*delta*r))
            w *= (0.5 if j == n else 1)/n
            B[i-1,i-1] += 2*w
            if i+j<n:
                B[i-1,i+j-1] -= w
            if i-j>0:
                B[i-1,i-j-1] -= w
    if ell is not None:
        # Tail by direct fixed Gauss integration in log z.
        t,w = np.polynomial.legendre.leggauss(80)
        value = 0.
        for a in range(-ell,6):
            z = np.exp(a+0.5+0.5*t)
            value += np.sum(w*z*np.exp(-0.5*z)/(-np.expm1(-2*z)))
        diag = -np.euler_gamma - 3*log(2) - pi/2 - log(pi) + value
        B += diag*np.eye(n-1)
    return B

def solve_dense(B,b,f):
    # At each step solve exactly on the free indices, adding more as needed.
    v = f.copy()
    free = np.zeros(len(f),dtype=bool)
    for _ in range(len(f)+1):
        new = (B@v-b>1e-12) & ~free
        if not np.any(new):
            assert np.min(v)>=-1e-11 and np.max(v-f)<=1e-11
            assert np.max(B@v-b)<=1e-11
            assert np.max(abs((B@v-b)*(f-v)))<=1e-11
            return v
        free |= new
        v[free] = np.linalg.solve(B[np.ix_(free,free)],
                                  b[free]-B[np.ix_(free,~free)]@f[~free])
    raise ArithmeticError

def main():
    n=80
    s,f=bump(n)
    rng=np.random.default_rng(123)
    errs=[]
    for ell in (None,*LOGS):
        B=dense(n,ell)
        fft=Operator(n,ell)
        diff=max(np.max(np.abs(B@x-fft(x))) for x in (f,rng.standard_normal(n-1)))
        if ell is None:
            print("limiting operator max diff", diff)
            continue
        ex=Experiment(s,f,ell)
        delta=exp(-ell)
        ep=np.exp(delta*s/2)
        em=1/ep
        Q=lambda x: delta**2*(x@ep)*(x@em)/n**2 + delta/2*(x@B@x)/n
        A=1/sqrt(Q(f))
        U=sqrt(ell/delta)
        mplus=A*delta*(f@ep)/n
        mminus=A*delta*(f@em)/n
        T=max((A*(B@f)+mminus*ep+mplus*em)/(ep+em))*sqrt(2)/U
        d_err=[]
        for c in CAPS:
            x=c*U/sqrt(2)
            b=((x-mminus)*ep+(x-mplus)*em)/A
            V=solve_dense(B,b,f)
            # Use raw-width increments to avoid subtracting large numbers.
            objective=lambda v: A*delta/n*((x-mminus)*(v@ep)+(x-mplus)*(v@em)) - delta*A**2/2*(v@B@v)/n
            d=objective(V)-objective(f)
            d_err.append(abs(d-ex.length(c)[0]))
        errs.append([diff,abs(T-ex.T),max(d_err)])
    print("max errors operator, threshold, length",np.max(errs,axis=0))
    assert np.max(errs)<1e-11

if __name__=="__main__":
    main()
