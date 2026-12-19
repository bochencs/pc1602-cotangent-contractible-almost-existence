"""Exact finite tests of algebra used in the contractible orbit argument.

This checks chain identities and finite examples. It does not verify the
Floer-theoretic input, the comparison of models for local systems or a
statement about all manifolds.
"""
from itertools import product
from math import comb


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def sign(n):
    return 1 if n % 2 == 0 else -1


def add(target, key, weight):
    total = target.get(key, 0) + weight
    if total:
        target[key] = total
    else:
        target.pop(key, None)


def boundary(chains, height, odd_pair):
    """Normalized bar boundary over two truncated monogenic factors.

    A basis word is ((u,v), ((a,b),...)). Its first pair denotes a dual
    basis functional. The other pairs are positive monomials. The old
    variable has height 'height', the fresh one has height two.
    Multiplication of pairs (a,b),(c,d) has sign (-1)^(odd_pair*b*c).
    We keep the internal grading separate from the bar face signs.
    """
    out = {}
    for ((u, v), word), coefficient in chains.items():
        if not word:
            continue
        a, b = word[0]
        if u >= a and v >= b:
            weight = coefficient * sign(odd_pair*b*(u-a))
            add(out, ((u-a, v-b), word[1:]), weight)
        for i in range(1, len(word)):
            a, b = word[i-1]
            c, d = word[i]
            if a+c < height and b+d < 2:
                shorter = word[:i-1] + ((a+c, b+d),) + word[i+1:]
                add(out, ((u, v), shorter), coefficient * sign(i+odd_pair*b*c))
        # The final face vanishes by augmentation.
    return out


def insert(chains, odd_pair):
    """Shuffle the one-bar witness for the augmentation into old words."""
    out = {}
    for ((u, v), word), coefficient in chains.items():
        require(v == 0 and all(b == 0 for _, b in word), "expected old factors")
        crossings = u
        for j in range(len(word)+1):
            longer = word[:j] + ((0, 1),) + word[j:]
            add(out, ((u, 1), longer), coefficient * sign(j+odd_pair*crossings))
            if j < len(word):
                crossings += word[j][0]
    return out


def bar_tests():
    """Check d² = 0 and dH + Hd = inclusion, including odd signs."""
    count = 0
    for height, odd_pair in ((2, 1), (2, 0), (3, 0), (4, 0), (5, 0)):
        alphabet = [(i, 0) for i in range(1, height)]
        for length in range(6):
            for word in product(alphabet, repeat=length):
                for u in range(height):
                    x = {((u, 0), word): 1}
                    dx = boundary(x, height, odd_pair)
                    hx = insert(x, odd_pair)
                    dhx = boundary(hx, height, odd_pair)
                    require(not boundary(dx, height, odd_pair), "old boundary square")
                    require(not boundary(dhx, height, odd_pair), "new boundary square")
                    for key, value in insert(dx, odd_pair).items():
                        add(dhx, key, value)
                    require(dhx == x, "bar homotopy")
                    count += 1
    return count


def power_tests():
    """Check coevaluation under every invertible 2-by-2 matrix for
    several prime fields, followed by Frobenius and weight identities.
    """
    count = 0
    for p in (2, 3, 5, 7):
        for a, b, c, d in product(range(p), repeat=4):
            det = (a*d-b*c) % p
            if not det:
                continue
            q = pow(det, p-2, p)
            g = ((a, b), (c, d))
            inv = ((q*d, -q*b), (-q*c, q*a))
            # Coevaluation transforms by g on vectors and inverse
            # transpose on their duals. The output is the identity.
            for i, j in product(range(2), repeat=2):
                value = sum(g[i][r]*inv[r][j] for r in range(2))
                require(value % p == int(i == j), "coevaluation")
            count += 1
        for e in range(1, 4):
            exponent = p**e
            for j in range(1, exponent):
                require(comb(exponent, j) % p == 0, "Frobenius cross term")
    for j in range(2, 101):
        require(2**j-2 != 0, "weight separation")
    return count


def main():
    bars = bar_tests()
    matrices = power_tests()
    print(f"PASS: {bars} bar basis words, {matrices} invertible matrices, "
          "Frobenius identities and rational weight separation.")


if __name__ == "__main__":
    main()
