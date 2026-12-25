"""I, pp.53,55–57: sigma normalization.
Exact algebra after the standard identities theta1prime=2 eta^3 and
Delta=(2pi/omega2)^12 eta^24 (DLMF23.6.9,23.15.9).
Formal theta derivative / eta product identity checked to q^48 only;
this finite calculation does not prove that identity in general.
The printed radical, if it covers Delta too, also has wrong homogeneity.
"""
from sage.all import QQ, PolynomialRing, PowerSeriesRing, matrix
R=PolynomialRing(QQ, names=("p","w","h")); p,w,h=R.gens(); F=R.fraction_field()
checks=0
# Square of sigma prime(0), after cancelling the chosen compatible roots.
# theta1prime=2 h^3; Delta^(1/4)=(2p/w)^3 h^6.
num=(p/w)**2*(2*h**3)**2
old=F(num/((w/2)*(2*p/w)**3*h**6))
new=F(num/((w/(2*p))*(2*p/w)**3*h**6))
assert old == 1/p and old != 1; checks+=1
assert new == 1; checks+=1
# Literal outer sqrt of (omega2/2)*Delta^(1/8): degree -1/4,
# whereas sigma is homogeneous degree +1. Correct denominator degree -1.
assert QQ(1)/2-12/QQ(16) == -QQ(1)/4; checks+=1
assert QQ(1)/2-12/QQ(8) == -1; checks+=1
# Non-unimodular integer matrix does not preserve the lattice: 2L!=L.
assert matrix(QQ,[[2,0],[0,2]]).det() == 4; checks+=1
assert matrix(QQ,[[2,0],[0,2]]).inverse()[0,0] == QQ(1)/2; checks+=1
# theta1prime(0)/(2 q^(1/4)) = sum (-1)^n(2n+1)q^(n(n+1)).
N=50; S=PowerSeriesRing(QQ,"q",default_prec=N); q=S.gen()
t=sum((-1)**n*(2*n+1)*q**(n*(n+1)) for n in range(8)).add_bigoh(N)
et=S.one()
for m in range(1,26): et=(et*(1-q**(2*m))**3).add_bigoh(N)
assert t == et; checks+=1
print(f"ok proof_i01_sigma: {checks} checks")
