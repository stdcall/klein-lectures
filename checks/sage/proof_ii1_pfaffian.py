"""II.1, A, §7: Pfaffian recursion, determinants and pair conventions.

Generic skew matrices of orders 2,4,6 over QQ. The book's cyclic
all-plus recurrence is compared with the alternating recurrence.
Also a generic 4x4 congruence and the printed ordered-pair error.
This verifies concrete identities, not the general normal-form theorem.
"""
from sage.all import PolynomialRing, QQ, matrix, vector

def pf(A, inds):
    if not inds:
        return A.base_ring().one()
    return sum((-1)**(j+1)*A[inds[0], inds[j]]*
               pf(A, inds[1:j]+inds[j+1:]) for j in range(1, len(inds)))

def cyclic(A, inds):
    if not inds:
        return A.base_ring().one()
    return sum(A[inds[0], inds[j]]*
               cyclic(A, inds[j+1:]+inds[1:j]) for j in range(1, len(inds)))

checks = 0
for n in (2, 4, 6):
    R = PolynomialRing(QQ, names=[f'l{i}{j}' for i in range(n) for j in range(i+1, n)])
    L = matrix(R, n)
    for (i, j), a in zip(((i, j) for i in range(n) for j in range(i+1, n)), R.gens()):
        L[i, j], L[j, i] = a, -a
    inds = tuple(range(n))
    assert pf(L, inds) == cyclic(L, inds)
    assert L.det() == pf(L, inds)**2
    checks += 2

R = PolynomialRing(QQ, names=([f'l{i}{j}' for i in range(4) for j in range(i+1, 4)]+
                             [f's{i}{j}' for i in range(4) for j in range(4)]+
                             [f'{l}{i}' for l in 'xy' for i in range(4)]))
L = matrix(R, 4)
for (i, j), a in zip(((i, j) for i in range(4) for j in range(i+1, 4)), R.gens()[:6]):
    L[i, j], L[j, i] = a, -a
S = matrix(R, 4, list(R.gens()[6:22]))
assert pf(S.transpose()*L*S, (0, 1, 2, 3)) == S.det()*pf(L, (0, 1, 2, 3))
x, y = vector(R.gens()[22:26]), vector(R.gens()[26:30])
b = y*L*x
paired = sum(L[i, j]*(y[i]*x[j]-x[i]*y[j]) for i in range(4) for j in range(i+1, 4))
ordered = sum(L[i, j]*(y[i]*x[j]-x[i]*y[j]) for i in range(4) for j in range(4))
assert paired == b
assert ordered == 2*b and ordered != b
checks += 3
print(f'ok proof_ii1_pfaffian: {checks} checks')
