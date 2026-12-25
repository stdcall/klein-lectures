"""Independent checks of I, III, pp. 135–144.

Null polarity determinant: symbolic identity, the pure-couple reading is
retained as the refuted nondegeneracy check. Pluecker numbers: arithmetic
consequences only, not a proof of the geometric formula. Hesse incidence:
one exact smooth cubic, not a proof for every cubic. Expected counts 9, 12, 3, 4,
and 28 for the quartic are discussed on p. 143. The examples concern
the configurations described there. No numerical floating point is used.
"""

from sage.all import QQ, PolynomialRing, matrix, vector, CyclotomicField
from itertools import product, combinations

checks = 0


def check(condition):
    global checks
    assert condition
    checks += 1


R = PolynomialRing(QQ, "F1,F2,F3,M1,M2,M3")
F1, F2, F3, M1, M2, M3 = R.gens()
N = matrix(R, [[0, -F3, F2, M1], [F3, 0, -F1, M2],
               [-F2, F1, 0, M3], [-M1, -M2, -M3, 0]])
check(N.det() == (F1*M1 + F2*M2 + F3*M3)**2)
check(N.det()(0, 0, 0, M1, M2, M3) == 0)
check(N.det()(1, 0, 0, 1, 0, 0) != 0)

# n,d,r -> k,w,t.  Cubic smooth/nodal/cuspidal and smooth quartic.
for n, d, r, expected in [(3, 0, 0, (6, 9, 0)),
                           (3, 1, 0, (4, 3, 0)),
                           (3, 0, 1, (3, 1, 0)),
                           (4, 0, 0, (12, 24, 28))]:
    k = n*(n-1) - 2*d - 3*r
    w = 3*n*(n-2) - 6*d - 8*r
    t = QQ(k*(k-1) - n - 3*w)/2
    check((k, w, t) == expected)
    check(r == 3*k*(k-2) - 6*t - 8*w)

K = CyclotomicField(3)
zeta = K.gen()
points = [vector(K, p) for i in range(3) for p in
          [(0, 1, -zeta**i), (1, 0, -zeta**i),
           (1, -zeta**i, 0)]]
check(len(points) == 9)
check(all(x**3+y**3+z**3 == 0 and x*y*z == 0
          for x, y, z in points))


def normalize(v):
    c = next(a for a in v if a != 0)
    return tuple(a/c for a in v)


lines = {normalize(points[i].cross_product(points[j]))
         for i in range(9) for j in range(i)}
check(len(lines) == 12)
check(all(sum(vector(K, l).dot_product(p) == 0 for p in points) == 3
          for l in lines))
check(all(sum(vector(K, l).dot_product(p) == 0 for l in lines) == 4
          for p in points))
real_points = [p for p in points if all(a.conjugate() == a for a in p)]
check(len(real_points) == 3)
check(matrix(K, real_points).det() == 0)
# Refute "any triple": some triples of the nine points are not collinear.
check(any(matrix(K, [points[i], points[j], points[k]]).det() != 0
          for i in range(9) for j in range(i) for k in range(j)))

# Combinatorial model of odd genus-three theta characteristics. The
# geometric identification with bitangents is a literature theorem,
# not proved here. Each fixed pair leaves five other pairs in its
# six-pair Steiner complex (printed143).
def add(a, b):
    return tuple((x+y) % 2 for x, y in zip(a, b))


def parity(a):
    return sum(a[i]*a[i+3] for i in range(3)) % 2


chars = list(product((0, 1), repeat=6))
odd = {a for a in chars if parity(a) == 1}
check(len(odd) == 28)
complexes = [{frozenset((a, add(a, alpha))) for a in odd
              if add(a, alpha) in odd}
             for alpha in chars if any(alpha)]
check(len(complexes) == 63 and all(len(c) == 6 for c in complexes))
check(all(sum(frozenset(pair) in c for c in complexes) == 1
          for pair in combinations(odd, 2)))
print(f"ok proof_i03_geometry: {checks} checks")
