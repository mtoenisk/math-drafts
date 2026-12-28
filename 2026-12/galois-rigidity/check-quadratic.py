"""Certify the rational enclosures and field decision in Paper I, Section 6.5.

The analytic input is the manuscript's |h - K (A_K + log d)| < 100.
This script uses rational arithmetic and does not measure cohomology.
"""
from fractions import Fraction as F


def enclose(pair, lower, upper):
    """Widen a proved enclosure to the two displayed decimal bounds."""
    if not F(lower) < pair[0] <= pair[1] < F(upper):
        raise ArithmeticError((pair, lower, upper))
    return F(lower), F(upper)


def arctan_reciprocal(m):
    # Five terms and the first omitted term bound arctan(1/m).
    total = sum(F((-1) ** j, m ** (2*j + 1) * (2*j + 1)) for j in range(5))
    return total - F(1, 11*m**11), total


def log_unit(y):
    if not 1 <= y <= 2:
        raise ValueError(y)
    z = (y - 1) / (y + 1)
    total = 2 * sum(z ** (2*j + 1) / (2*j + 1) for j in range(9))
    remainder = 2 * z**19 / (19 * (1 - z*z))
    if remainder >= F('1e-9'):
        raise ArithmeticError(remainder)
    return total, total + F('1e-9')


def log_bounds(y):
    y = F(y)
    if y <= 0:
        raise ValueError(y)
    k = 0
    while y < 1:
        k -= 1
        y *= 2
    while y > 2:
        k += 1
        y /= 2
    a, b = log_unit(y)
    c, d = sorted(k * u for u in log_unit(F(2)))
    return a + c, b + d


def certify_constant():
    a, b = arctan_reciprocal(5)
    c, d = arctan_reciprocal(239)
    pi_lo, pi_hi = enclose((16*a - 4*d, 16*b - 4*c), '3.14159', '3.14160')
    log_lo, log_hi = enclose(log_bounds(10000), '9.21034', '9.21035')
    # Trapezoid bound on the Euler constant from the paper.
    base = sum(F(1, j) for j in range(1, 101)) - F(1, 200)
    error = F(1, 6*100**3) + F(1, 12*100**2)
    a, b = log_bounds(100)
    gamma_lo, gamma_hi = enclose((base - b, base - a + error), '0.57720', '0.57722')

    # j, w_j squared, bounds for w_j sqrt(6/j), bounds for log(6/(pi*j))/2.
    rows = [
        (4, 1,     '1.224744',  '1.224745',  '-0.369635', '-0.369630'),
        (5, 192,   '15.178932', '15.178933', '-0.481210', '-0.481200'),
        (6, 49**2, '49',        '49',        '-0.572370', '-0.572360'),
    ]
    lower = upper = F(0)
    for j, weight_sq, left, right, p, q in rows:
        x, y = F(left), F(right)
        target = weight_sq * F(6, j)
        if not (x*x == target == y*y or 0 < x*x < target < y*y):
            raise ArithmeticError(j)
        logs = (log_bounds(F(6, j) / pi_hi)[0]/2,
                log_bounds(F(6, j) / pi_lo)[1]/2)
        lo, hi = enclose(logs, p, q)
        if log_lo + lo - gamma_hi/2 <= 0:
            raise ArithmeticError(j)
        lower += x * (log_lo + lo - gamma_hi/2)
        upper += y * (log_hi + hi - gamma_lo/2)
    return enclose((lower, upper), '547.710', '547.713')


def certify_example():
    K, reading, tolerance = 10000, 5497900, 200
    lo, hi = certify_constant()
    print('547.710 < A_K < 547.713')
    error = tolerance + 100
    low = F(reading - error, K) - hi
    high = F(reading + error, K) - lo
    if (low, high) != (F('2.047'), F('2.110')):
        raise ArithmeticError((low, high))
    print('2.047 < log d < 2.110')
    if not log_bounds(7)[1] < 2 < low < high < F('2.19') < log_bounds(9)[0]:
        raise ArithmeticError('A neighboring integer was not excluded.')
    lo8, hi8 = enclose(log_bounds(8), '2.079', '2.080')
    left, right = K*(lo + lo8) - 100, K*(hi + hi8) + 100
    if not reading - tolerance < left < right < reading + tolerance:
        raise ArithmeticError('Reading inconsistent with d = 8.')
    print(f'For d = 8 the length satisfies {left} < h < {right}.')
    print('Unique absolute discriminant 8. Defining polynomial X^2 + 2.')


if __name__ == '__main__':
    certify_example()
