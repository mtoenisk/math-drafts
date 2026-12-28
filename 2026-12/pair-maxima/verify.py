"""Verify the small-group results in Recovering the class group from products of two atoms.

Python 3.9+ with the standard library suffices.

Rows and columns are independent ordered lists, with repetitions allowed.
Run with assertions enabled. No assumed values of Davenport constants.
"""

from functools import lru_cache
from itertools import combinations_with_replacement, product


TARGET = ((4, 4, 4), (2, 3, 4), (2, 2, 4))

# Nonzero four-bit integers denote the elements of C2^4 in binary.
BINARY_ROWS = ((1, 2, 4, 8, 15), (1, 2, 5, 6), (1, 5, 9, 13))
BINARY_COLS = ((3, 4, 8, 15), (2, 4, 8, 14), (1, 5, 6, 13, 15))


def table(moduli):
    group = list(product(*(range(n) for n in moduli)))
    index = {g: i for i, g in enumerate(group)}
    add = [[index[tuple((x + y) % n for x, y, n in zip(g, h, moduli))]
            for h in group] for g in group]

    def subsums(word):
        # Position mask m indexes the sum of exactly the letters chosen by m.
        sums = [0]
        for a in word:
            sums = sums + [add[a][x] for x in sums]
        return sums

    atoms = [(0,)]
    for length in range(1, 6):
        free = 0
        for word in combinations_with_replacement(range(1, len(group)), length):
            sums = subsums(word)
            if 0 in sums[1:-1]:
                continue
            if sums[-1] == 0:
                atoms.append(word)
            else:
                free += 1
    # A longer atom would contain a zero-sum-free subsequence of size five.
    assert free == 0
    atomic = set(atoms)

    @lru_cache(maxsize=None)
    def longest(word):
        # Input is a nonempty zero sum. Choose the part containing position 0.
        # A partition with the most zero-sum parts is automatically atomic.
        if word in atomic:
            return 1
        sums = subsums(word)
        assert sums[-1] == 0
        return max(1 + longest(tuple(x for i, x in enumerate(word) if not (mask >> i & 1)))
                   for mask in range(1, len(sums) - 1, 2) if sums[mask] == 0)

    rows = [tuple(longest(tuple(sorted(u + v))) for v in atoms) for u in atoms]
    longest.cache_clear()
    assert all(max(row) == max(2, len(a)) for a, row in zip(atoms, rows))
    return atoms, rows


def pairs(rows):
    family = set()
    for r, s in product(set(rows), repeat=2):
        columns = set(zip(r, s))
        for (a, c), (b, d) in product(columns, repeat=2):
            family.add(((a, b), (c, d)))
    return family


def contains_three(rows, target):
    # For fixed rows each required column can be selected independently.
    required = set(zip(*target))
    eligible = [[row for row in set(rows) if max(row) >= max(t)] for t in target]
    return any(required <= set(zip(*triple)) for triple in product(*eligible))


def verify():
    families = {}
    for moduli in [(3,), (2, 2), (4,), (2, 2, 2), (5,), (2, 4), (3, 3), (2, 2, 2, 2)]:
        atoms, rows = table(moduli)
        family = pairs(rows)
        print(moduli, "D", max(map(len, atoms)), "atoms", len(atoms),
              "row types", len(set(rows)), "2x2 matrices", len(family))
        families[moduli] = family
        if moduli == (3, 3):
            assert not contains_three(rows, TARGET)
        if moduli == (2, 2, 2, 2):
            witness = tuple(tuple(rows[atoms.index(u)][atoms.index(v)]
                                  for v in BINARY_COLS) for u in BINARY_ROWS)
            assert witness == TARGET

    equal = [(g, h) for g in families for h in families
             if g < h and families[g] == families[h]]
    assert equal == [((2, 2, 2, 2), (3, 3))]
    assert len(families[(3, 3)]) == 182
    print("Only equal 2x2 families:", equal)
    print("3x3 matrix in C2^4 and absent in C3^2:", TARGET)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to enable all checks.")
    verify()
