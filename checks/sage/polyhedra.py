"""Т. I, гл. VIII. Подстановки икосаэдра и отражения тетраэдра.

Коэффициенты всех 60 дробно-линейных подстановок лежат в Q(ζ₅).
Действие рассматривается на проективной прямой. Тетраэдр вписан в
куб и задан четырьмя вершинами с произведением координат +1.
"""
from itertools import permutations, product
from sage.all import CyclotomicField, QQ, identity_matrix, matrix, vector

F = CyclotomicField(5)
e = F.gen()
a = e - e**4
b = e**2 - e**3


def norm(M):
    # Первый ненулевой коэффициент нормируем к единице.
    u = next(x for x in M.list() if x)
    M = (1/u)*M
    M.set_immutable()
    return M


def mobius():
    for m in range(5):
        h = e**m
        yield matrix(F, [[h, 0], [0, 1]])
        yield matrix(F, [[0, -h**4], [1, 0]])
        for n in range(5):
            k = e**n
            yield matrix(F, [[-a*h*k, b*k], [b*h, a]])
            yield matrix(F, [[-b*h*k**4, -a*k**4], [-a*h, b]])


G = {norm(M) for M in mobius()}
assert len(G) == 60 and all(M.det() for M in G)
table = {(X, Y): norm(X*Y) for X in G for Y in G}
assert len(table) == 3600 and set(table.values()) == G
one = norm(identity_matrix(F, 2))
inv = {X: next(Y for Y in G if table[X,Y] == one) for X in G}
classes = {frozenset(table[table[X,Y],inv[X]] for X in G) for Y in G}
assert sorted(map(len, classes)) == [1, 12, 12, 15, 20]
# Порядок нормальной подгруппы есть сумма размеров классов, включая 1.
orders = {1}
for C in classes:
    if one not in C:
        orders |= {len(C)+k for k in orders}
assert {k for k in orders if 60 % k == 0} == {1, 60}

I = identity_matrix(QQ, 3)
V = {v for v in product((-1, 1), repeat=3) if v[0]*v[1]*v[2] == 1}
H = set()
for p in permutations(range(3)):
    for sign in product((-1, 1), repeat=3):
        M = matrix(QQ, 3, lambda i, j: sign[i] if j == p[i] else 0)
        if {tuple(M*vector(QQ, v)) for v in V} == V:
            M.set_immutable()
            H.add(M)
# Все перестановки вершин получены. Вершины линейно порождают пространство.
assert len(H) == 24 and matrix(QQ, list(V)).rank() == 3
rot = {M for M in H if M.det() == 1}
assert len(rot) == 12 and all(-I != M for M in H)
mirror = matrix(QQ, [[0,1,0],[1,0,0],[0,0,1]])
mirror.set_immutable()
coset = [mirror*M for M in rot]
assert mirror in H and all(M in coset for M in H-rot)
assert sum((M-I).rank() == 1 for M in H) == 6
assert sum((-M-I).rank() == 1 for M in rot) == 3
print("Икосаэдр: 3600 композиций, 5 классов. Тетраэдр: 6 и 3 плоскости.")
