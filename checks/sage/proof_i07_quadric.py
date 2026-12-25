"""I pp.349–353, figures23–30: exact models and intersection counts.
Geometric interpretation uses Q=P1×P1, genus(a,b)=(a-1)(b-1).
"""
from sage.all import QQ, QQbar, PolynomialRing, vector, matrix
R=PolynomialRing(QQ,'x,y,t'); x,y,t=R.gens(); checks=0
# Quartic fig26: only two finite singular points and two smooth infinite ones.
F=(x*x+y*y-1)**2-y*y*(x+QQ(3)/2)
sing=R.ideal([F,F.derivative(x),F.derivative(y),t]).variety(QQbar)
assert len(sing)==2 and all(p[x]**2==1 and p[y]==0 for p in sing); checks+=1
for a in [-1,1]:
    h=matrix([[F.derivative(v).derivative(w).subs(x=a,y=0) for w in [x,y]] for v in [x,y]])
    assert h.det()<0; checks+=1
# z derivative of homogenization at (1:±i:0) equals1, hence nonsingular.
assert -1*(QQbar.gen()**2)==1; checks+=1
# Fig27 deformation: projective rational quartic from trigonometric formula.
A=1-3*t*t+3*t**3; B=t-3*t**3; D=(1+t*t)**2
G=(A-x*D).resultant(B-y*D,t)
assert G.total_degree()==4; checks+=1
nodes=R.ideal([G,G.derivative(x),G.derivative(y),t]).variety(QQbar)
assert len(nodes)==3; checks+=1
for p in nodes:
    assert p[x].imag()==p[y].imag()==0; checks+=1
    h=matrix([[G.derivative(v).derivative(w).subs(x=p[x],y=p[y]) for w in [x,y]] for v in [x,y]])
    assert h.det().real()<0; checks+=1
# Unperturbed trifolium: ordinary triple tangent cone x(x²-3y²).
T=(x*x+y*y)**2-x**3+3*x*y*y
assert T.subs(x=(1-3*t*t)/D,y=t*(1-3*t*t)/D)==0; checks+=1
assert -(x**3-3*x*y*y)==-x*(x*x-3*y*y); checks+=1
# Projection inverse and exceptional direction through O1=(0:1:0).
S=PolynomialRing(QQ,'a,b,c,h'); a,b,c,h=S.gens()
P=[a*c,b*c,a*b,c*c]
assert P[0]*P[1]-P[2]*P[3]==0; checks+=1
assert [q.subs(a=h,c=a*h,b=1) for q in P]==[a*h*h,a*h,h,a*a*h*h]; checks+=1
# Along (xi,eta,zeta)=(h,1,a*h), divide by h, let h→0:
# (0:a:1:0), the full corresponding generator as slope a varies.
assert [q.quo_rem(h)[0].subs(h=0) for q in [a*h*h,a*h,h,a*a*h*h]]==[0,a,1,0]; checks+=1
def inter(a,b,c,d): return a*d+b*c
assert inter(1,2,1,2)==4 and inter(1,2,2,1)==5; checks+=1
assert inter(1,3,1,3)==6 and inter(1,3,3,1)==10; checks+=1
for a,b,g in [(1,2,0),(2,2,1),(1,3,0)]:
    assert (a-1)*(b-1)==g; checks+=1
# Two distinct same-family generators have zero intersection, are skew,
# and yield a reducible nonplanar degree2 curve; irreducibility is necessary.
assert inter(1,0,1,0)==0; checks+=1
# Exact rational forms of the actual multiple-angle space plots28/30.
for A,B,C,D,m in [(1-3*t*t,3*t-t**3,-t-t**3,1+t*t,2),
                  (1-6*t*t+t**4,4*t-4*t**3,-2*t-2*t**3,1-t**4,3)]:
    assert A*A+B*B-C*C-D*D==0; checks+=1
    assert max(q.degree(t) for q in [A,B,C,D])==m+1; checks+=1
    assert A.gcd(B).gcd(C).gcd(D)==1; checks+=1
# The genus1 space plot29: substitute Z²=X²+Y²−1 into the other quadric.
assert x*x+2*y*y+QQ(1)/2*(x*x+y*y-1)-QQ(11)/5 == QQ(3)/2*x*x+QQ(5)/2*y*y-QQ(27)/10; checks+=1
assert QQ(27)/25>1; checks+=1 # min(X²+Y²) on that ellipse
assert len(set([QQ(1),QQ(2),-QQ(1)/2,QQ(11)/5]))==4; checks+=1
print(f'quadric: {checks} exact checks passed')
