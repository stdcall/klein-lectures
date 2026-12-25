"""Т. II, гл. 3, D.II, §§ 2–3. Малые геодезические шары.

В ортонормированных нормальных координатах B(y) — квадратичная по y
часть метрики. Объёмная плотность до той же степени равна 1 + tr(B)/2.
Интегралы смешанных произведений y_i y_j исчезают по отражению оси.
Среднее y_i² по единичному шару равно 1/(n+2), поскольку сумма по i
имеет среднее ∫₀¹ n r^(n+1) dr = n/(n+2), по сфере оно равно 1/n.

Проверяем все независимые компоненты симметрической формы на бивекторах
для указанных размерностей. Следы берём до наложения линейных соотношений.
"""
from itertools import combinations
from sage.all import QQ, PolynomialRing, matrix, identity_matrix

for n in range(2, 7):
    pairs = list(combinations(range(n),2))
    N = len(pairs)
    P = PolynomialRing(QQ, ["eps"]+[f"a{i}_{j}" for i in range(N) for j in range(i,N)])
    eps = P.gen(0)
    A = matrix(P,N,lambda i,j: P(f"a{min(i,j)}_{max(i,j)}"))
    # Столбец M_r передаёт координаты y ∧ e_r. Для усреднения
    # берём последовательно y=e_k, затем складываем результаты.
    def wedge(k):
        return matrix(QQ,N,n,lambda i,r:
                      int((k,r) == pairs[i])-int((r,k) == pairs[i]))
    B = [M.transpose()*A*M for M in map(wedge,range(n))]
    total = sum(b.trace() for b in B)
    assert total == 2*A.trace()
    if n <= 4:
        for b in B:
            det = (identity_matrix(P,n)+eps*b).det()
            assert det.derivative(eps).subs({eps:0}) == b.trace()
    K = -3*A.trace()/N
    volume = total/(2*(n+2))
    area = total/(2*n)
    assert (n+2)*volume == n*area
    assert -6*(n+2)*volume/(n*(n-1)) == K
    assert -6*area/(n-1) == K

# Единичная сфера, произвольная размерность. Полярный множитель
# (sin(r)/r)^(n−1) даёт у r² коэффициент −(n−1)/6.
n = PolynomialRing(QQ,"n").fraction_field().gen()
V = -n*(n-1)/(6*(n+2))
assert V*(n+2)/n == -(n-1)/6
assert V(n=2) == -QQ(1)/12
print("Нормальные координаты. Следы и пределы для n от 2 до 6, сферическая нормировка.")
