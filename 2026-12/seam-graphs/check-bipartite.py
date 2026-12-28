"""Check the signs and factorials in Paper II, Theorem 5.3, on labeled graphs."""

from functools import lru_cache
from itertools import combinations
from math import factorial, prod


def cycle_length(r, weights):
    """Sum the scalar cycle weights without enumerating pairs of matchings."""
    # Even vertices are on the left and odd vertices are on the right.
    power = [sum(b**j for b in weights) for j in range(r + 1)]

    @lru_cache(maxsize=None)
    def covers(vertices):
        if not vertices:
            return 1
        start = min(vertices)

        def extend(path, unused):
            last = path[-1]
            total = 0
            if (last - start) % 2:
                if len(path) == 2:
                    # A matching edge has just one orientation up to rotation.
                    total -= power[1] * covers(unused)
                elif path[1] < last:
                    # A longer cycle can be traversed two ways. Retain one.
                    total -= 2 * power[len(path) // 2] * covers(unused)
            for vertex in sorted(unused):
                if (vertex - last) % 2:
                    total += extend(path + (vertex,), unused - {vertex})
            return total

        return extend((start,), vertices - {start})

    return (-1)**r * covers(frozenset(range(2 * r)))


def coefficient_length(r, weights):
    elementary = sum(prod(choice) for choice in combinations(weights, r))
    return factorial(r)**2 * elementary


def main():
    for weights in [(), (1,), (1, 1), (1, 1, 1), (1, 1, 1, 1), (1, 2, 2, 3, 7)]:
        row = []
        for r in range(6):
            actual = cycle_length(r, weights)
            expected = coefficient_length(r, weights)
            if actual != expected:
                raise AssertionError((weights, r, actual, expected))
            row.append(actual)
        print(f"weights {weights} -> h[0..5] = {row}")


if __name__ == "__main__":
    main()
