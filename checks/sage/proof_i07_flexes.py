"""I pp.326,329–332: nine flexes, twelve lines, four triangles.
Exact example of a smooth Fermat cubic over Q(zeta3), all 84 triples.
This example verifies the incidence configuration on one cubic.
It does not prove the general nine-flex and Cayley–Bacharach theorems.
"""
from sage.all import QQ, CyclotomicField, PolynomialRing, LaurentSeriesRing, vector, matrix
from itertools import combinations, permutations
K=CyclotomicField(3); zeta=K.gen()
R=PolynomialRing(K,'x,y,z'); x,y,z=R.gens(); X=(x,y,z)
F=x**3+y**3+z**3
H=matrix([[F.derivative(a).derivative(b) for b in X] for a in X]).det()
checks=0
assert H==216*x*y*z; checks+=1
pts=[]
for j in range(3):
    t=zeta**j
    pts.extend([vector(K,[0,1,-t]),vector(K,[1,0,-t]),vector(K,[1,-t,0])])
assert len(pts)==9; checks+=1
for p in pts:
    assert F(*p)==H(*p)==0; checks+=1
lines={}
for ids in combinations(range(9),3):
    if matrix([pts[i] for i in ids]).det()==0:
        ell=pts[ids[0]].cross_product(pts[ids[1]])
        ell/=next(a for a in ell if a)
        incidence=frozenset(i for i,p in enumerate(pts) if ell.dot_product(p)==0)
        lines[tuple(ell)]=incidence
assert len(lines)==12 and all(len(v)==3 for v in lines.values()); checks+=1
assert all(sum(i in v for v in lines.values())==4 for i in range(9)); checks+=1
triangles=[]
for triple in combinations(lines,3):
    sets=[lines[ell] for ell in triple]
    if len(set.union(*(set(v) for v in sets)))==9:
        assert matrix(K,triple).det()!=0; checks+=1
        triangles.append(triple)
assert len(triangles)==4; checks+=1
assert len(set(ell for tri in triangles for ell in tri))==12; checks+=1
# The printed 3x3 period table: rows, columns and all determinant terms
# are exactly the twelve triples with coordinate sums divisible by three.
board=[(i,j) for i in range(3) for j in range(3)]
zero={frozenset(tri) for tri in combinations(board,3)
      if all(sum(p[k] for p in tri)%3==0 for k in range(2))}
listed={frozenset((i,j) for j in range(3)) for i in range(3)}
listed|={frozenset((i,j) for i in range(3)) for j in range(3)}
listed|={frozenset((i,p[i]) for i in range(3)) for p in permutations(range(3))}
assert len(zero)==12 and zero==listed; checks+=1
# Eight distinct points need not impose eight independent cubic conditions.
# On a conic they leave three dimensions of cubics (conic times a line).
S=PolynomialRing(QQ,'X,Y,Z'); a,b,c=S.gens()
mons=[a**i*b**j*c**(3-i-j) for i in range(4) for j in range(4-i)]
M=matrix(QQ,[[m(t,t*t,1) for m in mons] for t in range(8)])
assert M.rank()==7 and M.right_kernel().dimension()==3; checks+=1
# The meromorphic function a*x+b*y+c has pole3 only if b!=0:
# x~t^-2,y~-2t^-3 at the flex at infinity. b=0,a!=0 gives pole2.
T=LaurentSeriesRing(QQ,'t',default_prec=16); t=T.gen()
xx=t**-2; yy=-2*t**-3*(1-QQ(9)/4*t**4).sqrt()
assert yy*yy-4*xx**3+9*xx==0; checks+=1
assert (xx+yy+1).valuation()==-3 and (xx+1).valuation()==-2; checks+=1
assert (xx.derivative()/yy).valuation()==0; checks+=1
print(f'ok proof_i07_flexes: {checks} checks')
