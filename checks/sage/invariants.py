"""Том II, гл. 1, §§ 4–5. Точные полиномиальные тождества и сигнатуры."""
from itertools import combinations
from sage.all import PolynomialRing, ZZ, diagonal_matrix, matrix, vector

ring = PolynomialRing(ZZ, names=[f'{l}{i}' for l in 'kuvw' for i in range(4)])
k, u, v, w = [ring.gens()[i:i + 4] for i in range(0, 16, 4)]
diag = diagonal_matrix(k)

# В (12) множитель при квадрате минора определяется дополнением
# множества его столбцов. В частности, столбцы 2,3,4 оставляют k₁.
for m in (1, 2, 3):
    rows = matrix(ring, [u, v, w][:m])
    bordered = diag.augment(rows.transpose()).stack(
        rows.augment(matrix(ring, m, m)))
    expansion = ring.zero()
    for cols in combinations(range(4), m):
        coefficient = ring.one()
        for j in set(range(4)) - set(cols):
            coefficient *= k[j]
        expansion += coefficient * rows.matrix_from_columns(list(cols)).det()**2
    assert (-1)**m * bordered.det() == expansion

# Сравнение коэффициентов полинома по λ, μ, ν с независимыми
# значениями симметрической билинейной формы на трёх векторах.
r = PolynomialRing(ZZ, names='l,m,n,xx,yy,zz,xy,xz,yz')
l, m, n, xx, yy, zz, xy, xz, yz = r.gens()
gram = matrix(r, [[xx, xy, xz], [xy, yy, yz], [xz, yz, zz]])
a = vector([l, m, n])
assert a * gram * a == (
    l*l*xx + m*m*yy + n*n*zz + 2*l*m*xy + 2*l*n*xz + 2*m*n*yz)

# Реальные сигнатуры форм ранга 1…4 с точностью до общей смены знака.
# Используется закон инерции. Здесь только подсчёт классов.
for rank, expected in enumerate((1, 2, 2, 3), start=1):
    classes = {tuple(sorted((s, rank-s))) for s in range(rank+1)}
    assert len(classes) == expected
print("ok invariants: 8 checks")
