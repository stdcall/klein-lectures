"""Том I, гл. IV, рис. 15 и 16. Координаты в системе построения.
Это проверка конкретных чертежей, не общей теоремы Грассмана.
"""
from sage.all import QQ, PolynomialRing, vector

def v(a,b,d=1):
    return vector(QQ, (a,b,d))

def join(x,y):
    return x.cross_product(y)

def meet(x,y,L):
    return join(join(x,y),L)

S = PolynomialRing(QQ, names="x,y,z")
x,y,z = S.gens()
u = vector(S,(x,y,z))
a,c = v(0,-1), v(1,0)
A,B = v(-3,-1,-3), v(3,-1,3)
points = [v(4,3,5),v(0,1)]
b = join(*(join(meet(t,a,A),meet(t,c,B)) for t in points))
assert b/b[2] == v(-2,-3,7)/7
# Печатное условие «b лежит на конике» не выполнено.
F = join(meet(meet(u,a,A),b,B),c)*u
assert F(*b) != 0
assert F(*join(A,B)) == 0
assert F(*a) == 0 and F(*c) == 0
assert F(1,0,0) != 0
assert F == F(1,0,0)*(x*x+y*y-z*z)
for t in points:
    p,q = meet(t,a,A),meet(t,c,B)
    assert join(p,q)*b == 0 and p[2]*q[2] != 0

# На рис. 16 D проходит через последние две вершины построения.
a,b,c,d = v(0,7,10),v(-10,-2,5),v(0,-17,10),v(5,-2,5)
A,B,C = v(1,-5,6),v(23,-10,23),v(0,10,9)
points = [v(6,1,5),v(9,18,10)]

def chain(t):
    p = meet(t,a,A)
    q = meet(p,b,B)
    r = meet(t,q,C)
    return p,q,r,meet(c,r,join(d,t))

D = join(*(chain(t)[3] for t in points))
assert D[0] != 0
G = join(meet(chain(u)[2],c,D),d)*u
assert G.degree() == 3 and G.is_homogeneous()
for t in points:
    p,q,r,s = chain(t)
    assert G(*t) == 0 and all(h[2] for h in (p,q,r,s))
    assert all(j*k == 0 for j,k in zip((p,q,r,s),(A,B,C,D)))
    assert join(t,a)*p == join(p,b)*q == join(q,t)*r == join(r,c)*s == join(s,d)*t == 0
    assert -QQ(28)/10 < p[0]/p[2] < QQ(28)/10
    assert -QQ(28)/10 < r[0]/r[2] < QQ(28)/10
    assert -QQ(24)/10 < q[1]/q[2] < QQ(25)/10
    assert -QQ(24)/10 < s[1]/s[2] < QQ(25)/10
print("ok constructions: 24 checks")
