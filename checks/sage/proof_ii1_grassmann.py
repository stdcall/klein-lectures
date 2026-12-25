"""II.1, A, §2: Pluecker identities and the six independent pairs.

Exact polynomial identities in four rows with no specialization. The
ordered-pair reading on p.21 is retained as a refuted check: it has a
factor two. Reciprocal minors are checked before setting det(M)=1.
This does not prove the general invariant-theory generation theorem.
"""
from sage.all import PolynomialRing, QQ, matrix, vector

R = PolynomialRing(QQ, names=[f'{l}{i}' for l in 'xyzt' for i in range(4)])
x, y, z, t = [vector(R, R.gens()[j:j+4]) for j in range(0, 16, 4)]
pairs = [(0, 1), (0, 2), (0, 3), (2, 3), (3, 1), (1, 2)]

def wedge(a, b):
    return vector(R, [a[i]*b[j]-a[j]*b[i] for i, j in pairs])

def P(p):
    return p[0]*p[3]+p[1]*p[4]+p[2]*p[5]

def star(p):
    return vector(R, list(p[3:])+list(p[:3]))

M = matrix(R, [x, y, z, t])
p, pp = wedge(x, y), wedge(z, t)
assert P(p) == 0
assert p.dot_product(star(pp)) == M.det()
assert (p+pp).dot_product(star(p+pp)) == 2*P(p+pp)

# Rows of the cofactor matrix give the alternating 3-row minors.
C = M.adjugate().transpose()
u, v = C.row(3), -C.row(2)
assert wedge(u, v) == M.det()*star(p)

# The two-row Cauchy--Binet identity uses each pair once, including 42.
q = wedge(z, t)
rhs = x.dot_product(z)*y.dot_product(t)-x.dot_product(t)*y.dot_product(z)
assert p.dot_product(q) == rhs
ordered = sum((x[i]*y[j]-x[j]*y[i])*(z[i]*t[j]-z[j]*t[i])
              for i in range(4) for j in range(4))
assert ordered == 2*rhs
assert ordered != rhs

# The rank-six quadratic form cannot split into two linear factors.
S = PolynomialRing(QQ, names=['b'+str(i) for i in range(6)])
b = vector(S, S.gens())
B = b[0]*b[3]+b[1]*b[4]+b[2]*b[5]
assert matrix(S, [[B.derivative(a).derivative(c) for c in b] for a in b]).rank() == 6
assert len(B.factor()) == 1 and B.factor()[0][1] == 1
print('ok proof_ii1_grassmann: 9 checks')
