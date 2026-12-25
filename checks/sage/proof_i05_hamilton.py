"""I pp.225–228: Jacobi-action normalization, bordered determinant,
endpoint derivatives for constant one-dimensional kinetic coefficient, and
Klein's negative-H convention. The generic determinant is checked n=1..4;
see Hamilton.lean for a proof using column operations in arbitrary size.
"""
from sage.all import QQ, PolynomialRing, matrix, vector, SR, var, sqrt
checks=0
for n in range(1,5):
 names=[f"a{i}_{j}" for i in range(n) for j in range(i,n)]+[f"v{i}" for i in range(n)]
 R=PolynomialRing(QQ,names=names); V=R.gens_dict()
 A=matrix(R,n,lambda i,j: V[f"a{min(i,j)}_{max(i,j)}"]); v=vector(R,[V[f"v{i}"] for i in range(n)])
 T=v*A*v; p=2*A*v; border=A.augment(matrix(R,n,1,list(p))).stack(matrix(R,1,n+1,list(p)+[0]))
 assert border.det()==-4*T*A.det(); checks+=1
 assert border.det()!=-T*A.det(); checks+=1
a,E,L=var("a E L"); W=2*sqrt(a*E)*L; old=sqrt(2*a*E)*L
assert (W.derivative(L)**2-4*a*E).simplify_full()==0; checks+=1
assert (old.derivative(L)**2-4*a*E).simplify_full()!=0; checks+=1
assert (W.derivative(E)**2-a*L**2/E).simplify_full()==0; checks+=1
q0,q1,t0,t1,U=var("q0 q1 t0 t1 U"); tau=t1-t0; ell=q1-q0; S=a*ell**2/tau-U*tau
assert (S.derivative(q1)-2*a*ell/tau).simplify_full()==0; checks+=1
assert (S.derivative(q0)+2*a*ell/tau).simplify_full()==0; checks+=1
h=a*ell**2/tau**2+U
assert (S.derivative(t1)+h).simplify_full()==0; checks+=1
assert (S.derivative(t0)-h).simplify_full()==0; checks+=1
p,q=var("p q"); A=1+q*q; U=q**3; H=-p*p/(4*A)-U; v=p/(2*A)
assert (-H.derivative(p)-v).simplify_full()==0; checks+=1
assert (H.derivative(q)-(A.derivative(q)*v*v-U.derivative(q))).simplify_full()==0; checks+=1
print(f"ok proof_i05_hamilton: {checks} checks")
