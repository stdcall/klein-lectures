"""I pp.342–345. Exact Hilbert-polynomial and scroll computations.
General canonical embedding/genus5 exception: Eisenbud–Harris Thm2.27,9.10.
"""
from sage.all import ZZ, QQ, binomial, PolynomialRing
from itertools import combinations
checks=0
def hilbert(n,N,degrees):
    total=ZZ(0)
    for r in range(len(degrees)+1):
        for ids in combinations(range(len(degrees)),r):
            m=n-sum(degrees[i] for i in ids)
            if m>=0:
                total+=(-1)**r*binomial(m+N,N)
    return total
for N,degrees,degree,genus in [(2,[4],4,3),(3,[2,3],6,4),(4,[2,2,2],8,5)]:
    for n in range(10,15):
        assert hilbert(n,N,degrees)==degree*n+1-genus; checks+=1
    assert degree==2*genus-2; checks+=1
assert binomial(6,2)-1-(3**2-1)==6; checks+=1
assert (binomial(5,2)-1)+(binomial(6,3)-4-1)-(4**2-1)==9; checks+=1
assert 3*(binomial(6,2)-3)-(5**2-1)==12; checks+=1
R=PolynomialRing(QQ,'x0,x1,x2,x3,x4'); x0,x1,x2,x3,x4=R.gens()
Q=[x0*x3-x1*x2,x0*x4-x1*x3,x2*x4-x3*x3]
assert R.ideal(Q).dimension()==3; checks+=1 # projective scroll dimension2
S=PolynomialRing(QQ,'u,v,s,t'); u,v,s,t=S.gens()
p=[u*s,u*t,v*s*s,v*s*t,v*t*t]
for q in Q:
    assert q(*p)==0; checks+=1
# Scroll S(1,2): H²=3,H.F=1,F²=0,K=-2H+F.
# A smooth member of class C=3H-F is degree8, genus5 and trigonal.
def pair(a,b,c,d): return 3*a*c+a*d+b*c
assert pair(3,-1,1,0)==8; checks+=1
assert pair(3,-1,0,1)==3; checks+=1
assert (pair(3,-1,3,-1)+pair(3,-1,-2,1))//2+1==5; checks+=1
# Genus2 double cover: Riemann–Hurwitz gives six simple branch points.
assert 2*2-2==2*(-2)+6; checks+=1
print(f'canonical: {checks} exact checks passed')
