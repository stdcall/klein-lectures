"""I pp.270–272: arbitrary smooth-field Euler–Lagrange and curl identities.
SymPy (bundled with Sage) differentiates generic unknown functions exactly.
Multipole recurrence is checked over QQ for n=1..6; this finite check is
not a proof of Sylvester existence/uniqueness.
"""
from sage.all import PolynomialRing, QQ, vector, prod
import sympy as s
x,y,z,t,c=s.symbols('x y z t c', nonzero=True)
q=[x,y,z]; U=s.Matrix([s.Function(n)(x,y,z,t) for n in ['u','v','w']])
curl=lambda A:s.Matrix([s.diff(A[2],y)-s.diff(A[1],z),s.diff(A[0],z)-s.diff(A[2],x),s.diff(A[1],x)-s.diff(A[0],y)])
div=lambda A:sum(s.diff(A[i],q[i]) for i in range(3))
lap=lambda f:sum(s.diff(f,a,2) for a in q)
R=-curl(U); expected=s.Matrix([lap(U[i])-s.diff(div(U),q[i]) for i in range(3)])
checks=0
for i in range(3):
    assert s.expand(curl(R)[i]-expected[i])==0; checks+=1
L=sum(s.diff(f,t)**2 for f in U)-c*c*sum(f*f for f in R)
for i in range(3):
    EL=s.diff(s.diff(L,s.diff(U[i],t)),t)
    EL+=sum(s.diff(s.diff(L,s.diff(U[i],a)),a) for a in q)
    assert s.expand(EL-2*(s.diff(U[i],t,2)-c*c*expected[i]))==0; checks+=1
assert s.expand(div(expected))==0; checks+=1
# Printed xi_y instead of zeta_y is not the first component.
bad=s.diff(R[0],y)-s.diff(R[1],z)
assert s.expand((bad-expected[0]).subs({U[0]:y*y,U[1]:0,U[2]:0}).doit())==-2; checks+=1
# The first triple + second-order EL does not imply second triple
# without initial equality. U=(t,0,0), U1=0 satisfies all divergences,
# first triple and wave/EL equations, but has nonzero second residual.
A=s.Matrix([t,0,0]); B=s.zeros(3,1)
assert B.diff(t)+c*curl(A)==s.zeros(3,1); checks+=1
assert A.diff(t,2)+c*c*curl(curl(A))==s.zeros(3,1); checks+=1
assert div(A)==div(B)==0; checks+=1
assert A.diff(t)-c*curl(B)==s.Matrix([1,0,0]); checks+=1
# First triple B_t=-c curl(A) makes time derivative of second residual
# A_t-c curl(B) equal exactly the Euler-Lagrange residual.
B=s.Matrix([s.Function(n)(x,y,z,t) for n in ['b1','b2','b3']])
res=(U.diff(t)-c*curl(B)).diff(t)
first={s.diff(B[i],t):-c*curl(U)[i] for i in range(3)}
for i in range(3):
    assert s.expand(res[i].subs(first).doit()-(U.diff(t,2)+c*c*curl(curl(U)))[i])==0; checks+=1
# Multipole polynomials P_n=r^(2n+1) D_h1...D_hn(1/r), generated
# without radicals by P_(n+1)=r² D_h P_n-(2n+1)(h.x)P_n.
P=PolynomialRing(QQ,'X,Y,Z'); X=P.gens(); r2=sum(a*a for a in X)
dirs=[vector(QQ,a) for a in [(1,0,0),(0,1,0),(0,0,1),(1,1,0),(1,-1,1),(2,1,-1)]]
p=P(1); leading=P(1); factor=QQ(1)
for n,h in enumerate(dirs):
    p=r2*sum(h[j]*p.derivative(X[j]) for j in range(3))-(2*n+1)*sum(h[j]*X[j] for j in range(3))*p
    leading*=sum(h[j]*X[j] for j in range(3)); factor*=-(2*n+1)
    assert p.total_degree()==n+1 and sum(p.derivative(a,2) for a in X)==0; checks+=1
    assert (p-factor*leading).reduce([r2])==0; checks+=1
# Directional derivatives commute: ordered uniqueness cannot hold literally.
p2=3*X[0]*X[1]
assert p2==3*X[1]*X[0]; checks+=1
print(f'ok proof_i05_maxwell: {checks} checks')
