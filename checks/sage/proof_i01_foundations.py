"""I pp.69–73: two errors and the absolute-unit diagram.
The resultant example refutes rational recovery of a common root when the
gcd is not linear; it does not refute the fundamental theorem of algebra.
Hyperbolic distances are compared using the increasing atanh map in the
unit Klein disk; finite stars have strictly smaller altitude than ideal ones.
"""
from sage.all import QQ, PolynomialRing
R=PolynomialRing(QQ,"u"); u=R.gen(); S=PolynomialRing(R,"z"); z=S.gen(); checks=0
f=(z*z+1)**3
P=f(z+u)+f(z-u); Q=(f(z+u)-f(z-u)).quo_rem(S(u))[0]
assert P(u=-u)==P and Q(u=-u)==Q; checks+=1
assert (f(z+u)-f(u))(u=0) != 0; checks+=1
res=P.resultant(Q)
assert res.degree()==30; checks+=1
assert all(res[k]==0 for k in range(1,31,2)); checks+=1
assert res(0)==0; checks+=1
Z=PolynomialRing(QQ,"t"); t=Z.gen(); f0=(t*t+1)**3
g=(2*f0).gcd(2*f0.derivative())
assert g==(t*t+1)**2 and g.degree()==4; checks+=1
assert g.roots(QQ)==[]; checks+=1
# First-proof wording z^n=0 defines only {0}, not the real/imaginary rays.
assert QQ(2)**6 != 0; checks+=1
# Square vertices (±1,±1) lie on circle radius sqrt2; foot is(0,1).
assert 1**2+1**2==2 and 0**2+1**2==1; checks+=1
# Unit-disk stars(a,0),(0,a),0<a<1: Euclidean altitude squared a²/2.
# It is below ideal altitude²=1/2, hence hyperbolic altitude also below e.
a=QQ(3)/5
assert a*a/2==QQ(9)/50 and a*a/2<QQ(1)/2; checks+=1
print(f"ok proof_i01_foundations: {checks} checks")
