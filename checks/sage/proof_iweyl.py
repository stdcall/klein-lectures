"""Weyl appendix, I pp.432–433: bounded checks of the corrections.

Conjugation fixes a standard projective frame but moves another point.
The complex symmetric determinant represents a definite ternary form;
its real determinant form is indefinite. These identities do not prove
the fundamental theorem of projective geometry or uniformization.
"""
from sage.all import QQ, QuadraticField, PolynomialRing, matrix, vector

K = QuadraticField(-1, "ii")
ii = K.gen()
frame = [vector(K, [int(j == k) for j in range(4)]) for k in range(4)]
frame.append(vector(K, [1,1,1,1]))
for p in frame:
    assert vector(K, [v.conjugate() for v in p]) == p
p = vector(K, [1,ii,0,0])
q = vector(K, [v.conjugate() for v in p])
assert p[0]*q[1]-p[1]*q[0] != 0  # not projectively equal
R = PolynomialRing(K, "x,y,z,a,b,c")
x,y,z,a,b,c = R.gens()
assert matrix(R, [[x+ii*y,ii*z],[ii*z,x-ii*y]]).det() == x*x+y*y+z*z
assert a*c-b*b == ((a+c)/2)**2-((a-c)/2)**2-b*b
S = PolynomialRing(QQ, "t")
t = S.gen()
f = t/2+t*t/8
assert f.degree() == 2  # polynomial Möbius map would have degree <= 1
print("ok proof_iweyl: 9 checks")
