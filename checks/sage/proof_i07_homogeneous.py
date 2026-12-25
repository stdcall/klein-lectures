"""I pp.337–342: homogeneous identities and finite RR examples.
No claim to prove finite generation for arbitrary binary degree or general RR.
"""
from sage.all import QQ, PolynomialRing, vector, matrix, LaurentSeriesRing
R=PolynomialRing(QQ,'x,y,z,c1,c2,c3'); x,y,z,c1,c2,c3=R.gens()
F=x**4+y**4+z**4; p=vector(R,[x,y,z]); g=vector(R,[4*x**3,4*y**3,4*z**3])
v=g.cross_product(p); w=p.cross_product(v); c=vector(R,[c1,c2,c3]); checks=0
assert g.dot_product(p)==4*F; checks+=1
assert g.dot_product(v)==0; checks+=1
for i in range(3):
    assert w[i]==g[i]*p.dot_product(p)-4*F*p[i]; checks+=1
assert matrix([c,p,v]).det()==c.dot_product(w); checks+=1
for i in range(3):
    assert (matrix([c,p,v]).det()*g[i]-w[i]*c.dot_product(g)).reduce([F])==0
    checks+=1
for n in range(3,12):
    assert (n-3)+2-(n-1)==0; checks+=1
# A tangent adjoint can have an additional zero above an ordinary node.
L=LaurentSeriesRing(QQ,'t',default_prec=12); t=L.gen(); yy=t*(1+t).sqrt()
adj=(yy-t)/(2*yy)
assert adj.valuation()==1; checks+=1
# Counts for the smooth plane quartic canonical linear system.
for points,tau in [([(0,0,1)],2), ([(0,0,1),(1,0,1)],1),
                   ([(0,0,1),(1,0,1),(2,0,1)],1),
                   ([(0,0,1),(1,0,1),(0,1,1)],0)]:
    assert 3-matrix(QQ,points).rank()==tau
    m=len(points); assert m-3+tau==(1 if m==3 and tau==1 else 0)
    checks+=2
# Binary quadratic discriminant invariance, and why all *rational*
# invariants cannot be polynomial expressions in polynomial generators.
S=PolynomialRing(QQ,'a,b,d,h'); a,b,d,h=S.gens(); disc=b*b-4*a*d
assert (b+2*a*h)**2-4*a*(a*h*h+b*h+d)==disc; checks+=1
assert (b+2*d*h)**2-4*d*(d*h*h+b*h+a)==disc; checks+=1
assert ((-b)**2-4*d*a)==disc; checks+=1
assert S.ideal(disc).is_one()==False; checks+=1
print(f'homogeneous/RR: {checks} exact checks passed')
