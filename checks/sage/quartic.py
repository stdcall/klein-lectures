"""Т. I, гл. VIII. Квартика Клейна и её отображение на J-прямую.

Проверка над Q, геометрические точки над алгебраическим замыканием.
Нормировки T, K и H выбраны так, что на F=0 выполнено
T^3 - K^2 = 1728 H^7. Множитель 1728 можно включить в X₆.
"""
from sage.all import QQ, PolynomialRing, matrix

R = PolynomialRing(QQ, names=("x", "y", "z"))
x, y, z = R.gens()


def gradient(f):
    return [f.derivative(k) for k in R.gens()]


F = x**3*y + y**3*z + z**3*x
D = matrix(R, [gradient(a) for a in gradient(F)])
H = R(-D.det()/54)
d = matrix(R, [gradient(H)])
T = R(D.augment(d.transpose()).stack(d.augment(matrix(R, 1, 1))).det()/9)
K = R(matrix(R, [gradient(a) for a in (F, H, T)]).det()/14)
assert H == x*y**5 + y*z**5 + z*x**5 - 5*x**2*y**2*z**2
assert all(g.is_homogeneous() for g in (F, H, T, K))
assert [g.degree() for g in (F, H, T, K)] == [4, 6, 14, 21]
assert R.ideal(F).reduce(T**3 - K**2 - 1728*H**7) == 0
# Аффинный конус размерности нуль состоит из одной вершины:
# кривая гладкая, а у отображения нет базисных точек.
assert R.ideal(gradient(F)).dimension() == 0
assert R.ideal(F, H, T).dimension() == 0
ramification = 0
for g, index in [(T, 3), (K, 2), (H, 7)]:
    # Пересечения поперечны. По Безу над каждым из 0, 1, ∞
    # ровно 4 deg(g) различных точек, каждая кратности index.
    M = matrix(R, [gradient(a) for a in (F, g)])
    assert R.ideal([F, g] + M.minors(2)).dimension() == 0
    count = F.degree()*g.degree()
    assert count*index == 168
    ramification += count*(index - 1)
# По формуле Римана–Гурвица иных точек ветвления нет.
assert 2*3 - 2 == -2*168 + ramification
print("Квартика. Степень 168, слои 56×3, 84×2, 24×7.")
