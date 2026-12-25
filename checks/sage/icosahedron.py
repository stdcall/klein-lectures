"""Т. I, гл. VIII. Формы икосаэдра, резольвенты и обратная функция.

Однородные координаты x,y независимы, подстановки рассматриваются
проективно, их определители не обязательно единицы. Вещественные корни
считаются на проективной прямой без кратности. Проверка ряда в окрестности
бесконечности конечна, его сходимость ею не доказывается.
"""
from sage.all import AA, PolynomialRing, QQ

R = PolynomialRing(QQ, names=("x", "y"))
x, y = R.gens()
f = x*y*(x**10 + 11*x**5*y**5 - y**10)
fx, fy = f.derivative(x), f.derivative(y)
H = -(x**20 + y**20) + 228*(x**15*y**5 - y**15*x**5) - 494*x**10*y**10
T = (x**30 + y**30) + 522*(x**25*y**5 - y**25*x**5) - 10005*(x**20*y**10 + y**20*x**10)
assert 121*H == fx.derivative(x)*fy.derivative(y) - fx.derivative(y)*fy.derivative(x)
assert 20*T == fx*H.derivative(y) - fy*H.derivative(x)
assert H**3 + T**2 == 1728*f**5
t = x**6 + 2*x**5*y - 5*x**4*y**2 - 5*x**2*y**4 - 2*x*y**5 + y**6
assert t**5 - 10*f*t**3 + 45*f**2*t == T
s = t**2
assert H**3 == -(s - 3*f)**3*(s**2 - 11*s*f + 64*f**2)
assert T**2 == s*(s**2 - 10*s*f + 45*f**2)**2

P = PolynomialRing(QQ, "u")
u = P.gen()
h, a, b = [P(poly(u, 1)) for poly in (H, f, T)]
# Производная H³/(1728 f⁵) имеет числитель с множителями H² и T.
assert 3*h.derivative()*a - 5*a.derivative()*h == -5*b
assert a.gcd(h) == a.gcd(b) == b.gcd(h) == 1
# Между критическими значениями число вещественных корней постоянно.
# По одному представителю трёх открытых интервалов, и три конца.
for v in (-1, QQ(1)/2, 2):
    poly = h**3 - 1728*v*a**5
    assert poly.degree() == 60 and poly.gcd(poly.derivative()) == 1
    assert len(poly.roots(AA)) == 4
for poly, degree in ((h, 20), (b, 30), (a, 12)):
    assert len(poly.roots(AA)) + int(poly.degree() < degree) == 4

# w=1/z, ζ=(w/1728)^(1/5)·U/V. Уравнение зависит только от пятой степени.
def series(i, j, k, n):
    t = QQ.one()
    result = t
    for m in range(n):
        t *= (i + 60*m)*(j + 60*m) / (QQ(60)*(k + 60*m)*(m + 1))
        result += t*u**(m+1)
    return result


mod = u**13
U, V = series(11, 31, 72, 12), series(-1, 19, 48, 12)
X = (u*U**5*V.inverse_mod(mod)**5 / 1728) % mod
HH = -X**4-1+228*(X**3-X)-494*X**2
ff = X*(X**2+11*X-1)**5
assert (u*HH**3 - 1728*ff) % mod == 0
print("Икосаэдр. Два детерминанта, три формы, обе резольвенты, 6 слоёв, ряд до w¹².")
