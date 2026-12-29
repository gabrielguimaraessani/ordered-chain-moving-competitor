"""Triple projection degrees by exact arithmetic over a prime field. No dependencies."""

from itertools import combinations
from math import prod
from verify_shapes import row

prime = 100003


class Poly(tuple):
    """Dense ascending coefficients in F_prime[t]."""

    def __new__(cls, entries):
        if isinstance(entries, int):
            entries = [entries]
        a = [c % prime for c in entries]
        while a and not a[-1]:
            a.pop()
        return tuple.__new__(cls, a)

    @property
    def degree(self):
        return len(self) - 1

    def __add__(self, other):
        if isinstance(other, int):
            other = Poly(other)
        a = list(self) + [0] * max(0, len(other) - len(self))
        for j, v in enumerate(other):
            a[j] += v
        return Poly(a)

    __radd__ = __add__

    def __neg__(self):
        return Poly(-x for x in self)

    def __sub__(self, other):
        return self + (-other)

    def __rsub__(self, other):
        return (-self) + other

    def __mul__(self, other):
        if isinstance(other, int):
            return Poly(x * other for x in self)
        a = [0] * (len(self) + len(other) - 1)
        for i, x in enumerate(self):
            for j, y in enumerate(other):
                a[i + j] += x * y
        return Poly(a)

    __rmul__ = __mul__

    def __divmod__(self, other):
        a = list(self)
        q = [0] * (len(self) + 1 - len(other))
        inv = pow(other[-1], -1, prime)
        for i in reversed(range(len(q))):
            q[i] = a[i + len(other) - 1] * inv % prime
            for j, v in enumerate(other):
                a[i + j] -= q[i] * v
        return Poly(q), Poly(a)

    def __mod__(self, other):
        return divmod(self, other)[1]

    def deriv(self):
        return Poly(i * self[i] for i in range(1, len(self)))


def gcd(a, b):
    while b:
        a, b = b, a % b
    return a * pow(a[-1], -1, prime)


def discard(a, bad):
    while (g := gcd(a, bad)).degree > 0:
        a, rem = divmod(a, g)
        assert not rem
    return a


def det(u, v, w):
    return sum(u[i] * (v[i - 2] * w[i - 1] - v[i - 1] * w[i - 2]) for i in range(3))


def bound(I):
    neighbor = [int(j - 1 in I) + int(j + 1 in I) for j in range(8) if j not in I]
    return (4 + sum(1 + t for t in neighbor if t)
            - 4 * any(i + 1 in I for i in I) - int(I[-1] - I[0] == 2))


def separated(E, num, den):
    """Full rank of 1,f,...,f^(n-1) modulo E, with denominators cleared."""
    n = E.degree
    a = []
    for i in range(n):
        q = Poly(1)
        for j in range(n - 1):
            q = (q * (num if j < i else den)) % E
        a.append(list(q) + [0] * (n - len(q)))
    for i in range(n):
        pivot = next((j for j in range(i, n) if a[j][i] % prime), None)
        if pivot is None:
            return False
        a[i], a[pivot] = a[pivot], a[i]
        inv = pow(a[i][i], -1, prime)
        for j in range(i + 1, n):
            h = a[j][i] * inv % prime
            a[j] = [(x - h * y) % prime for x, y in zip(a[j], a[i])]
    return True


def verify_extraneous(I, d):
    """Check the degree of the cross ratio at the remaining index."""
    for i in I:
        if i + 1 not in I:
            continue
        j = i + 1
        k = next(t for t in I if t not in (i, j))

        def denominator(a):
            return ((d[a] + d[k]) * d[i] * d[j]
                    - (d[i] + d[j]) * d[a] * d[k])

        if k == i - 1:
            num = d[k - 1] * d[j]
            den = denominator(k - 1)
        elif k == j + 1:
            num = d[k + 1] * d[i]
            den = denominator(k + 1)
        else:
            num = d[k - 1] * d[k + 1] * d[i] * d[j]
            den = denominator(k - 1) * denominator(k + 1)
        assert gcd(num, den).degree == 0
        assert den.degree <= num.degree


def verify(I, u, target):
    d = [Poly((v, -1)) for v in u]
    verify_extraneous(I, d)
    entries = []
    for i in I:
        l, r, h = d[i - 1:i + 2]
        y = target[i]
        D = r * r * l * h
        B = r * (y * (r * h + 2 * l * h + r * l) - l * h)
        H = y * (l + r) * (r + h) - l * h
        entries.append((D, y * D, B, H))
    ones, targets, linear, constant = zip(*entries)
    A = det(ones, targets, linear)
    B = -det(ones, targets, constant)
    C = -det(ones, constant, linear)
    W = det(constant, targets, linear)
    E = B * B - A * C
    assert E.degree == 16
    # At the roots, z=B/A, z^2=C/A and w=W/A.
    bad = A * prod(d) * (C - 4 * W)
    for i in range(7):
        bad *= B * d[i] * d[i + 1] + A * (d[i] + d[i + 1])
    for q in d:
        bad *= W * q * q + B * q + A
    regular = discard(E, bad)
    assert regular.degree == bound(I)
    assert gcd(regular, regular.deriv()).degree == 0
    assert gcd(regular, bad).degree == 0
    for D, Y, L, H in entries:
        assert not (D * W - Y * C - L * B - H * A) % regular
    for i in range(1, 7):
        if i not in I:
            l, r, h = d[i - 1:i + 2]
            num = (W * r * r + B * r + A) * l * h
            den = C * l * r * r * h + B * r * (r * h + 2 * l * h + r * l) + A * (l + r) * (r + h)
            assert gcd(den, regular).degree == 0
            assert separated(regular, num, den)
    return regular.degree


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable Python assertions')
    assert all(prime % i for i in range(2, int(prime**0.5) + 1))
    params = [37, 17, 34, 0, 4, 23, 41]
    # Reuse the lower-row equations at this larger prime.
    import verify_shapes
    verify_shapes.p = prime
    u = row(params, prime)
    y = [None, 17, 8, 37, 23, 29, 11]
    print("Prime", prime, "parameters", params)
    print("Lower row", u, "targets", y[1:])
    values = {}
    for I in combinations(range(1, 7), 3):
        values[I] = verify(I, u, y)
        print(I, values[I])
    total = sum(d * values[tuple(i for i in range(1, 7) if i not in I)]
                for I, d in values.items())
    assert total == 1376
    print("Sum over complementary triples", total)
    print("All 60 choices of an additional cross ratio separate all regular roots.")
