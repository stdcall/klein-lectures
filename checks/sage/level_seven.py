"""Т. I, гл. VIII, рис. 47. Стороны и склейка четырнадцатиугольника.

Порядок вершин камеры — 7, 2, 3. Буква i отражает камеру относительно
её стороны, противоположной вершине i (с нуля). Сначала рассматриваем
зеркала над Q(2 cos(π/7)), затем перестановки P¹(F₇). Различные
перестановки гарантируют, что различные слова задают разные камеры.
"""
from collections import Counter, defaultdict
from pathlib import Path
import re
from sage.all import AA, QQ, PolynomialRing, NumberField, matrix, identity_matrix

diagram = Path(__file__).resolve().parents[2]/"content/diagrams/i-08-level-seven.typ"
source = diagram.read_text()
words = re.findall(r'"([012]*)"', source.split("#let klein-fourteen-gon")[0])
assert len(words) == 336
P = PolynomialRing(QQ, "t")
t = P.gen()
K = NumberField(t**3-t**2-2*t+1, "r", embedding=max((t**3-t**2-2*t+1).roots(AA,multiplicities=False)))
r = K.gen()
# Матрица Грама внешних нормалей с квадратом длины 2.
G = matrix(K, [[2,-1,0],[-1,2,-r],[0,-r,2]])
I = identity_matrix(K,3)
S = [I - I.column(i).column()*G.row(i).row() for i in range(3)]
assert all(M.transpose()*G*M == G and M*M == I for M in S)
# z ↦ 1/z, 1−z, −z соответственно. Восьмой элемент — бесконечность.
perms = [(7,1,4,5,2,3,6,0), (1,0,6,5,4,3,2,7), (0,6,5,4,3,2,1,7)]
unit = tuple(range(8))


def mul(u,v):
    return tuple(u[i] for i in v)


def order(p):
    q = p
    for m in range(1,337):
        if q == unit:
            return m
        q = mul(q,p)
    raise AssertionError("Порядок вне группы")


assert [order(p) for p in perms] == [2,2,2]
assert [order(mul(perms[i],perms[j])) for i,j in [(1,2),(2,0),(0,1)]] == [7,2,3]
chambers = {}
colour = Counter()
for word in words:
    image, A = unit, I
    for i in map(int,word):
        image = mul(image,perms[i])
        A = A*S[i]
    assert image not in chambers
    chambers[image] = A
    colour[len(word)%2] += 1
assert colour[0] == colour[1] == 168

boundaries = defaultdict(list)
for h,A in chambers.items():
    for i in range(3):
        other = mul(h,perms[i])
        B = chambers[other]
        if B != A*S[i]:
            # За границей соседняя камера получается после склейки.
            boundaries[tuple(A.column(i))].append(tuple(B.column(i)))
assert len(boundaries) == 14
assert len({normal[0] for normal in boundaries}) == 1
# До поворота диска на π/14 первая нормаль направлена вдоль e₂.
# Проверяем обе проекции на касательную плоскость через cos(kπ/7).
normals = {a: (G*matrix(K,3,1,a)).column(0) for a in boundaries}
radius = max((v[2] for v in normals.values()),key=AA)
cosines = [K.one(),r/2]
for k in range(2,14):
    cosines.append(r*cosines[-1]-cosines[-2])
sides = {}
for k in range(14):
    a, = [a for a,v in normals.items() if v[2] == radius*cosines[k]
          and v[1] == -radius*cosines[abs(k-1)]]
    sides[a] = k+1
pairs = {}
for a,adj in boundaries.items():
    b, = set(adj)
    pairs[sides[a]] = sides[b]
assert all(a != b and pairs[b] == a for a,b in pairs.items())
assert sorted((i,j) for i,j in pairs.items() if i<j) == [
    (1,6), (2,11), (3,8), (4,13), (5,10), (7,12), (9,14)]
# Чётные слова сохраняют ориентацию. Классы сопряжённости и порядок
# каждого элемента однозначно исключают диэдральную и циклическую группы.
even = {h for h,A in chambers.items() if A.det() == 1}
assert len(even) == 168
inverse = {h: tuple(h.index(k) for k in unit) for h in even}
assert {mul(h,k) for h in even for k in even} == even
assert set(map(order,even)) == {1,2,3,4,7}
classes = {frozenset(mul(mul(h,k),inverse[h]) for h in even) for k in even}
assert sorted(map(len,classes)) == [1,21,24,24,42,56]
subsets = {1}
for orbit in classes:
    if unit not in orbit:
        subsets |= {m+len(orbit) for m in subsets}
assert {m for m in subsets if 168%m == 0} == {1,168}
# Начало стороны отождествляется с концом парной.
vertices = set(range(1,15))
cycles = []
while vertices:
    a = min(vertices)
    start = a
    cycle = []
    while a in vertices:
        vertices.remove(a)
        cycle.append(a)
        a = pairs[a]%14+1
    assert a == start
    cycles.append(cycle)
assert sorted(map(len,cycles)) == [7,7]
assert 2-2*3 == 2-7+1 == (24+84+56)-504+336
print("Рис. 47. Две группы по 168 камер, склейки",
      sorted((a,b) for a,b in pairs.items() if a<b), "вершины",cycles)

# Рис. 48. На верхней полуплоскости те же слова определяют камеры
# модулярного разбиения. Для действий, меняющих ориентацию, перед
# применением вещественной матрицы берётся комплексное сопряжение.
strip = diagram.with_name("i-08-level-seven-strip.typ")
data = strip.read_text().split("#let level-seven-strip")[0]
sector = re.findall(r'"([012]*)"', data)
assert Counter(len(w)%2 for w in sector) == {0: 12, 1: 12}
mirrors = [matrix(QQ, 2, a) for a in ((0,1,1,0), (-1,1,0,1), (-1,0,0,1))]


def projective(m):
    return tuple(m.list()) if next(a for a in m.list() if a) > 0 else tuple((-m).list())


def act(m, t):
    x, y = m.column(0) if t is None else m.column(0)*t + m.column(1)
    return x/y if y else None


# None задаёт вершину на бесконечности.
half = QQ(1)/2
ends = [(-1,1), (half,None), (0,None)]
matrices = {}
mod_seven = set()
for word in sector:
    A, u = identity_matrix(QQ,2), unit
    for i in map(int,word):
        A, u = A*mirrors[i], mul(u,perms[i])
    matrices[projective(A)] = A
    mod_seven.add(u)
assert len(matrices) == len(mod_seven) == 24
assert {act(A,None) for A in matrices.values()} == {None,0,QQ(2)/7,QQ(1)/3,QQ(3)/7,half}
sides = Counter()
for A in matrices.values():
    for i,(a,b) in enumerate(ends):
        if projective(A*mirrors[i]) not in matrices:
            sides[frozenset((act(A,a),act(A,b)))] += 1
chain = [None,0,QQ(2)/7,QQ(1)/3,QQ(3)/7,half,None]
assert set(sides) == {frozenset(pair) for pair in zip(chain,chain[1:])}
# Вращения и отражения одного семиугольного веера. На P¹(F₇)
# полная подгруппа, сохраняющая ∞, больше в три раза.
stabilizer = {unit}
for _ in range(7):
    stabilizer |= {mul(h,s) for h in stabilizer for s in perms[1:]}
assert all(h[7] == 7 for h in stabilizer)
assert len(stabilizer) == 14
assert {mul(h,u) for h in stabilizer for u in mod_seven} == set(chambers)
print("Рис. 48. Шесть сторон, 24 камеры и 14 секторов.")
