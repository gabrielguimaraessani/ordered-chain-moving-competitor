"""Exact test of the common conic inversion. Python 3.9+, standard library only."""

from fractions import Fraction as F
from random import Random


def combine(a, b, x, y):
    return tuple(a * u + b * v for u, v in zip(x, y))


def polarized(q, x, y):
    a, b, c = q
    return (a + b * (x + y) + c * x * y) / (y - x)


def make_pairs(q, r, row):
    return [(polarized(q, x, y), polarized(r, x, y)) for x, y in zip(row, row[1:])]


def lines(pairs):
    return [(v + y, -u - x, x * v - y * u) for (u, v), (x, y) in zip(pairs, pairs[1:])]


def inverse(pairs):
    A, B, g = lines(pairs)[0]
    C, D = (F(0), F(1)) if A else (F(1), F(0))
    det = A * D - B * C
    transformed = [(A * u + B * v, C * u + D * v) for u, v in pairs]
    L = lines(transformed)
    slopes = [(a / b, y / b) for a, b, y in L[1:]]
    assert len({s for s, _ in slopes}) == 6
    data = [(s, y**2 - (g * s)**2) for s, y in slopes]
    (s1, v1), (s2, v2) = data[:2]
    h = (v2 - v1) / (2 * (s2 - s1))
    k = v1 - 2 * h * s1
    assert all(2 * h * s + k == v for s, v in data)
    b = h / g
    c = b**2 - k
    q = (F(0), g, F(0))
    r = (F(1), b, c)
    row = [-1 / (transformed[0][1] + b), F(0)]
    row.extend((gamma - g * a - b * t) / (c * t) for a, t, gamma in L[1:])
    u7 = transformed[-1][0]
    row.append(row[-1] * (u7 + g) / (u7 - g))
    q, r = combine(D / det, -B / det, q, r), combine(-C / det, A / det, q, r)
    assert make_pairs(q, r, row) == pairs
    return row


def shape(row):
    return [(b - a) * (d - c) / ((c - a) * (d - b))
            for a, b, c, d in zip(row, row[1:], row[2:], row[3:])]


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("Enable Python assertions")
    rng = Random(20261228)
    for _ in range(50):
        inputs = list(map(F, rng.sample(range(-10000, 10000), 15)))
        x, q, r = inputs[:9], inputs[9:12], inputs[12:]
        pairs = make_pairs(q, r, x)
        assert shape(inverse(pairs)) == shape(x)
    print("50 exact rational round trips passed.")
    x = list(map(F, ['-3/2', '-11/7', '-2', '-1', '0', '1', '2', '11/7', '3/2']))
    q = F(1), F(5, 33), F(-5, 11)
    r = F(1), -F(5, 33), F(-5, 11)
    assert shape(inverse(make_pairs(q, r, x))) == shape(x)
    print("The rational collision of Example I passed.")
