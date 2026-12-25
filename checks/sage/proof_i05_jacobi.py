"""I pp.228–232: corrected Poisson bracket, canonical matrices,
angular-momentum brackets. Exact polynomial checks n=1..3.
General determinant +1 follows from the symplectic top wedge;
these finite-dimensional tests do not prove all canonical maps.
"""
from sage.all import QQ, PolynomialRing, matrix, identity_matrix, zero_matrix
checks=0
for n in range(1,4):
 names=[f"{c}{i}" for c in ["q","p"] for i in range(n)]
 names += [f"{c}{i}_{j}" for c in ["k","l"] for i in range(n) for j in range(i,n)]
 R=PolynomialRing(QQ,names=names); V=R.gens_dict(); q=[V[f"q{i}"] for i in range(n)]; p=[V[f"p{i}"] for i in range(n)]
 pb=lambda u,v:sum(u.derivative(q[i])*v.derivative(p[i])-u.derivative(p[i])*v.derivative(q[i]) for i in range(n))
 for i in range(n):
  for j in range(n):
   assert pb(q[i],p[j])==int(i==j); checks+=1
   assert pb(q[i],q[j])==0 and pb(p[i],p[j])==0; checks+=1
 # Printed non-bilinear expression has [0,p0]=-1, not0.
 bad=lambda u,v:sum(u.derivative(p[i])*v.derivative(q[i])-u.derivative(q[i])-v.derivative(p[i]) for i in range(n))
 assert bad(R.zero(),p[0])==-1; checks+=1
 K=matrix(R,n,lambda i,j:V[f"k{min(i,j)}_{max(i,j)}"]); L=matrix(R,n,lambda i,j:V[f"l{min(i,j)}_{max(i,j)}"]); I=identity_matrix(R,n); O=zero_matrix(R,n)
 J=matrix.block([[O,I],[-I,O]]); M1=matrix.block([[I,K],[O,I]]); M2=matrix.block([[I,O],[L,I]]); M=M2*M1
 assert M*J*M.transpose()==J; checks+=1
 assert M1.det()*M2.det()==1; checks+=1
 if n==3:
  Lx=q[1]*p[2]-q[2]*p[1]; Ly=q[2]*p[0]-q[0]*p[2]; Lz=q[0]*p[1]-q[1]*p[0]
  assert pb(Lx,Ly)==Lz and pb(Ly,Lz)==Lx and pb(Lz,Lx)==Ly; checks+=1
print(f"ok proof_i05_jacobi: {checks} checks")
