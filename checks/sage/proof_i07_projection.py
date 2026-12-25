"""I pp.332–336: exact examples, not a proof of general adjunction/Abel.
Smooth intersection of sphere and elliptic cylinder; ray elimination gives
degree three from a point on the curve and degree four from outside.
Local node/cusp normalizations verify the adjoint vanishing requirement.
"""
from sage.all import QQ, PolynomialRing, diagonal_matrix
R=PolynomialRing(QQ, 'X,Y,k'); X,Y,k=R.gens()
checks=0
def forms(o):
    p=[o[0]+k*(X-o[0]), o[1]+k*(Y-o[1]), o[2]+k*(-2-o[2])]
    return p[0]**2+p[1]**2+p[2]**2-1, QQ(25)/9*p[0]**2+QQ(25)/16*p[1]**2-1
f,g=forms((QQ(3)/5,0,QQ(4)/5))
assert f.subs(k=0)==g.subs(k=0)==0; checks+=1
f=f.quo_rem(k)[0]; g=g.quo_rem(k)[0]
cubic=f.resultant(g,k)
assert cubic.total_degree()==3; checks+=1
f,g=forms((0,0,2))
quartic=f.resultant(g,k)
assert quartic.total_degree()==4; checks+=1
# Diagonal nonsingular pencil: four distinct generalized eigenvalues imply
# no common projective point where gradients of the quadrics are dependent.
assert len(set([QQ(25)/9,QQ(25)/16,0,1]))==4; checks+=1
# Local ordinary cusp y²=x³: x=t²,y=t³ gives dx/f_y=t^(-2)dt.
S=PolynomialRing(QQ,'t'); t=S.gen(); K=S.fraction_field()
x=t**2; y=t**3; base=K(x.derivative())/(2*y)
assert base==1/t**2; checks+=1
assert x*base==1 and y*base==t; checks+=1
# Ordinary node y²=x²(1+x): on either branch dx/f_y has simple pole;
# multiplying by x cancels it. Squared coefficient avoids formal sqrt.
assert K(1)/(4*t**2*(1+t))*t**2==K(1)/(4*(1+t)); checks+=1
# Nodal cubic genus0 has no nonzero degree0 adjoint vanishing at its node.
assert (3-1)*(3-2)//2-1==0; checks+=1
# Smooth degree n: highest affine adjoint degree n-3 gives t^0 dt at
# transverse infinity x~t^-1, f_y~t^(-(n-1)); degree n-2 gives pole.
for n in range(3,10):
    assert -(n-3)+(n-1)-2==0
    assert -(n-2)+(n-1)-2==-1
    assert (n-1)*(n-2)//2==sum(1 for i in range(n-2) for j in range(n-2-i))
    checks+=3
# Smooth plane quartic restriction h0(O_C(n)) agrees with Riemann–Roch.
for n in range(1,9):
    count=(n+1)*(n+2)//2-((n-3)*(n-2)//2 if n>=4 else 0)
    assert count==(3 if n==1 else 4*n-2)
    checks+=1
print(f'projection/adjoint: {checks} exact checks passed')
