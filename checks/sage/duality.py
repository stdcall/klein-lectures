"""Т. II, гл. 2, B.I, §§ 1–2. Дуальность в свободном поле.

Системы линейны. Координаты полей и производные до первого порядка
считаются независимыми. Уравнения с источниками сюда не входят.
"""
from sage.all import QQ, PolynomialRing, diagonal_matrix, identity_matrix, matrix, vector

# В порядке 14,24,34,23,31,12 матрица H меняет две тройки местами.
pairs = [(0,3), (1,3), (2,3), (1,2), (2,0), (0,1)]
R = PolynomialRing(QQ, 16, "a")
A = matrix(R, 4, R.gens())
H = matrix(R, 6, lambda i, j: int(abs(i-j) == 3))


def compound(a):
    return matrix(a.base_ring(), [
        [a[i,r]*a[j,s]-a[i,s]*a[j,r] for r,s in pairs] for i,j in pairs
    ])


C = compound(A)
assert H*H == identity_matrix(R, 6)
assert C.transpose()*H*C == A.det()*H
assert C.transpose()*C == compound(A.transpose()*A)
# Отсюда H C = det(A) C H при AᵀA = I. Отражение опровергает
# когредиентность λ и μ при произвольной ортогональной замене.
U = compound(diagonal_matrix(R, [-1,1,1,1]))
assert H*U == -U*H
assert H*U != U*H

# (I), (II) в исходной левой системе координат. Столбцы E и B —
# производные по x,y,z,ct. Вторую тройку равенств умножаем на -1.
P = PolynomialRing(QQ, 26, "u")
E = matrix(P, 3, 4, P.gens()[:12])
B = matrix(P, 3, 4, P.gens()[12:24])
p,q = P.gens()[24:]


def curl(F):
    return vector([F[(i+2)%3,(i+1)%3] - F[(i+1)%3,(i+2)%3]
                   for i in range(3)])


def residual(E, B):
    return (E.column(3)+curl(B), B.column(3)-curl(E),
            sum(E[i,i] for i in range(3)), sum(B[i,i] for i in range(3)))


a,b,c,d = residual(E,B)
assert residual(p*E+q*B, p*B-q*E) == (p*a+q*b, p*b-q*a, p*c+q*d, p*d-q*c)
assert residual(B,-E) == (b,-a,d,-c)
print("ok duality: 7 checks")
