"""I pp.359–361. Fixed nodal/cuspidal examples and formal elliptic check.
The sigma identity in general follows by the standard sigma addition theorem
and matching the leading term; the finite series check is not its proof.
"""
from sage.all import QQ, PolynomialRing, LaurentSeriesRing, PowerSeriesRing
P=PolynomialRing(QQ,'y,z,t'); y,z,t=P.gens(); checks=0
assert (y*y-z*z*(z+1)).discriminant(y)==4*z*z*(z+1); checks+=1
assert (t*t-z-1).discriminant(t)==4*(z+1); checks+=1
assert (y*y-z**3).discriminant(y)==4*z**3; checks+=1
assert (t*t-z).discriminant(t)==4*z; checks+=1
assert (t*(t*t-1))**2-(t*t-1)**2*((t*t-1)+1)==0; checks+=1
assert (t**3)**2-(t*t)**3==0; checks+=1
# Formal wp for g2=9,g3=0, from wp''=6wp²-g2/2; free u^4 term=g3/28.
L=LaurentSeriesRing(QQ,'u',default_prec=32); u=L.gen()
w=u**-2
for n in range(0,25):
    if n==4:
        continue
    rhs=(6*w*w-QQ(9)/2-w.derivative(2))[n-2]
    w+=rhs/(n*(n-1)-12)*u**n
w=w.add_bigoh(25)
assert (w.derivative()**2-4*w**3+9*w).valuation()>=20; checks+=1
log_factor=sum(-w[n]/((n+1)*(n+2))*u**(n+2) for n in range(0,23))
sig=u*L(PowerSeriesRing(QQ, "u", default_prec=32)(log_factor).exp())
assert sig[1]==1 and sig[5]==-QQ(9)/240; checks+=1
cs=[((w-e)*sig*sig).sqrt() for e in [QQ(3)/2,QQ(0),-QQ(3)/2]]
assert all(c[0]==1 for c in cs); checks+=1
rhs=-2*cs[0]*cs[1]*cs[2]/sig**3
assert (w.derivative()-rhs).valuation()>=17; checks+=1
assert w.derivative()[-3]==rhs[-3]==-2; checks+=1
# At each distinct finite root use y as a local parameter: z-e has order2,
# whereas y has order1, since derivative of the cubic at e is nonzero.
Q=PolynomialRing(QQ,'z'); zz=Q.gen(); cubic=4*zz**3-9*zz
assert cubic.discriminant()!=0; checks+=1
for e in [QQ(3)/2,QQ(0),-QQ(3)/2]:
    assert cubic(e)==0 and cubic.derivative()(e)!=0; checks+=1
print(f'function analogy: {checks} exact checks passed')
