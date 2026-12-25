"""II.1, B, §5: the author's negative-curl convention and affine weight.

Constant commuting differential symbols verify the Helmholtz equations
componentwise. General linear coordinates verify the relative-invariant
weight of helicity. Analytic existence/decay is not established here.
"""
from sage.all import PolynomialRing, QQ, matrix, vector, identity_matrix

R = PolynomialRing(QQ, names='dx,dy,dz')
x, y, z = R.gens()
g = vector(R, [x, y, z])
lap = x*x+y*y+z*z
# This C is minus the usual right-handed curl, as in (29) and (32).
C = matrix(R, [[0, z, -y], [-z, 0, x], [y, -x, 0]])
assert C*g == 0
assert g*C == 0
assert C*C == g.column()*g.row()-lap*identity_matrix(R, 3)
# Thus C(grad f + C A) = -Delta A when div A=0.

R = PolynomialRing(QQ, names=([f's{i}{j}' for i in range(3) for j in range(3)]+
                             [f'h{i}{j}' for i in range(3) for j in range(3)]+
                             [f'u{i}' for i in range(3)]))
S = matrix(R, 3, R.gens()[:9])
H = matrix(R, 3, R.gens()[9:18])
u = vector(R, R.gens()[18:21])
def curl(J):
    return vector(R, [J[1, 2]-J[2, 1], J[2, 0]-J[0, 2], J[0, 1]-J[1, 0]])

up = S.transpose()*u
cp = curl(S.transpose()*H*S)
assert S*cp == S.det()*curl(H)
assert up.dot_product(cp) == S.det()*u.dot_product(curl(H))

T = matrix(QQ, [[2, 0, 0], [0, QQ(1)/2, 0], [0, 0, 1]])
J = matrix(QQ, [[1, 0, 0], [0, 0, 0], [0, 0, 0]])
assert T.det() == 1 and (T.transpose()*J*T).trace() != J.trace()
print('ok proof_ii1_fields: 6 checks')
