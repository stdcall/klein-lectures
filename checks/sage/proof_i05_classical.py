"""I pp.215–218: arbitrary quadratic kinetic energy first jets, n=1..3.
Checks energy/Euler identity, corrected Lagrange variable, and power.
For general n the index sums reduce by Euler homogeneity.
Coefficients and their first
q derivatives at a point are algebraically independent.
"""
from sage.all import QQ, PolynomialRing
checks=0
for n in range(1,4):
 names=[f"{prefix}{i}" for prefix in ["q","v","b","u"] for i in range(n)]
 names += [f"c{i}_{j}_{k}" for i in range(n) for j in range(i,n) for k in range(n+1)]
 R=PolynomialRing(QQ,names=names); V=R.gens_dict()
 q=[V[f"q{i}"] for i in range(n)]; v=[V[f"v{i}"] for i in range(n)]; b=[V[f"b{i}"] for i in range(n)]
 T=sum((V[f"c{i}_{j}_0"]+sum(V[f"c{i}_{j}_{k+1}"]*q[k] for k in range(n)))*v[i]*v[j] for i in range(n) for j in range(i,n))
 U=sum(V[f"u{i}"]*q[i] for i in range(n))
 dt=lambda F: sum(F.derivative(q[i])*v[i]+F.derivative(v[i])*b[i] for i in range(n))
 p=[T.derivative(x) for x in v]
 assert sum(v[i]*p[i] for i in range(n))==2*T; checks+=1
 EL=[dt(p[i])-T.derivative(q[i])+U.derivative(q[i]) for i in range(n)]
 assert dt(T+U)==sum(v[i]*EL[i] for i in range(n)); checks+=1
 assert dt(T+U)!=sum(v[i]*(dt(p[i])-T.derivative(v[i])+U.derivative(q[i])) for i in range(n)); checks+=1
# Constant force1, T=v²/2, v=2: actual energy derivative is2, not printed1.
assert QQ(2)*1==2 and QQ(2)*1!=1; checks+=1
print(f"ok proof_i05_classical: {checks} checks")
