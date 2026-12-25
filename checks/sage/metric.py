"""Т. II, гл. 3, C.I, § 3. Определители, свёртки и объём.

Коэффициенты метрики, векторы и матрица перехода формально независимы
с точностью до симметрии метрики. Обратная метрика вводится после
умножения на det A. Для интерпретации объёма требуется вещественная
положительно определённая форма. Размерности 2, 3, 4 здесь явно заданы.
"""
from itertools import combinations, product
from sage.all import QQ, PolynomialRing, matrix, vector


def verify(n):
    pairs = list(combinations(range(n), 2))
    names = [f"a{i}{k}" for i in range(n) for k in range(i, n)]
    names += [f"{c}{i}" for c in "xy" for i in range(n)]
    names += [f"j{i}{k}" for i, k in product(range(n), repeat=2)]
    R = PolynomialRing(QQ, names=names)
    g = R.gens_dict()
    A = matrix(R, n, lambda i, k: g[f"a{min(i,k)}{max(i,k)}"])
    v = vector(R, [g[f"x{i}"] for i in range(n)])
    w = vector(R, [g[f"y{i}"] for i in range(n)])
    J = matrix(R, n, lambda i, k: g[f"j{i}{k}"])
    F = (v*A*v)*(w*A*w) - (v*A*w)**2
    P = {(i,k): v[i]*w[k] - v[k]*w[i] for i,k in pairs}

    def minor(i, k, r, s):
        return A[i,r]*A[k,s] - A[k,r]*A[i,s]

    # (13), (14). Каждая пара берётся ровно в одном порядке.
    assert F == sum(minor(i,k,r,s)*P[i,k]*P[r,s]
                    for (i,k),(r,s) in product(pairs, repeat=2))
    if n == 4:
        # (15), (16), в том числе циклическая пара 4,2.
        assert P[0,1]*P[2,3] - P[0,2]*P[1,3] + P[0,3]*P[1,2] == 0
        assert minor(0,1,2,3) + minor(0,2,3,1) + minor(0,3,1,2) == 0
    if n <= 3:
        # (17), (20). Квадрат объёма устраняет выбор ориентации.
        assert (J.transpose()*A*J).det() == J.det()**2*A.det()

    # Замена y_i y_j на a^{ij} в (23) эквивалентна половине
    # свёртки гессиана по y с обратной метрикой.
    B = A.adjugate()
    d = A.det()

    def trace(f, z):
        return sum(B[i,k]*f.derivative(z[i]).derivative(z[k])
                   for i,k in product(range(n), repeat=2))/QQ(2)

    # Независимая проверка одной пары множителей в числителе (23), (24).
    for (i,k),(r,s) in product(pairs, repeat=2):
        t = trace(P[i,k]*P[r,s], w)
        assert t == (B[i,r]*v[k]*v[s] + B[k,s]*v[i]*v[r]
                     - B[i,s]*v[k]*v[r] - B[k,r]*v[i]*v[s])
        assert trace(t,v) == 2*(B[i,r]*B[k,s] - B[i,s]*B[k,r])
    # Нормирующие множители знаменателя.
    single = trace(F, w)
    assert single == (n-1)*d*(v*A*v)
    assert trace(single, v) == n*(n-1)*d**2
    print(f"n = {n}: (13)–(16), свёртки {len(pairs)**2} произведений и формы Грама")


for dim in (2, 3, 4):
    verify(dim)
