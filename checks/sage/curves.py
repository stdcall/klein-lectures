"""Т. I, главы VI–VII. Примеры, уравнение и параметры канонических моделей."""
from sage.all import QQ, PolynomialRing, binomial, matrix, vector

# Гладкость и j для двух кубик y²=x³+ax+b. Равенство рода здесь
# не доказывается, используется формула рода гладкой плоской кубики.
def invariants(a,b):
    D = 4*a**3 + 27*b**2
    assert D != 0
    return -16*D, QQ(1728*4*a**3)/D

assert invariants(-1,0) == (64,1728)
assert invariants(0,-1) == (-432,0)

R = PolynomialRing(QQ, "X,Y,Z,g2,g3,c1,c2,c3,u,v,w")
X,Y,Z,g2,g3 = R.gens()[:5]
x,y = X/Z, Y/Z
F = Y**2*Z - 4*X**3 + g2*X*Z**2 + g3*Z**3
assert (y**2-4*x**3+g2*x+g3)*Z**3 == F
assert (y**2-4*x**3+g2*x+g3)*Z**3 != F + g2*(Y-X)*Z**2
assert F.subs({Z:0}) == -4*X**3

# Формула с c_1,c_2,c_3 в числителе дифференциала Клебша.
p = vector([X,Y,Z])
c,t = vector(R.gens()[5:8]), vector(R.gens()[8:])
A = matrix([c,p,t]).transpose()
assert A.det() == c*p.cross_product(t)
assert all(A.matrix_from_rows_and_columns([i for i in range(3) if i!=j],[1,2]).det()*(-1)**j == p.cross_product(t)[j]
           for j in range(3))

# Таблица Римана–Роха. Это точная линейная алгебра для конфигураций точек,
# без доказательства теоремы. Первые две точки различны.
for points, answer in [
    ([(1,0,0)], (2,0)), ([(1,0,0),(0,1,0)], (1,0)),
    ([(1,0,0),(0,1,0),(1,1,0)], (1,1)),
    ([(1,0,0),(0,1,0),(0,0,1)], (0,0))]:
    tau = 3-matrix(QQ,points).rank()
    assert (tau,len(points)-3+tau) == answer

# Число параметров при сделанных в книге предположениях о моделях.
def coeffs(p,d):
    return binomial(p+d-1,d)

dims = {3:coeffs(3,4)-1,
        4:coeffs(4,2)-1+coeffs(4,3)-1-4,
        5:3*(coeffs(5,2)-3)}
for p,d in dims.items():
    assert d-(p**2-1) == 3*p-3
print("ok curves: 16 checks")
