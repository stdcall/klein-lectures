"""II.2 B II §2, (3),(3′): exact identities for both triples."""
from sage.all import PolynomialRing, QQ, matrix

R = PolynomialRing(QQ, names="a,b,c,d,p,q,r,s,f12,f13,f14,f23,f24,f34")
a,b,c,d,p,q,r,s,f12,f13,f14,f23,f24,f34 = R.gens()
L = matrix(R, [[d,-a,-b,-c],[a,d,-c,b],[b,c,d,-a],[c,-b,a,d]])
T = matrix(R, [[s,-p,-q,-r],[p,s,r,-q],[q,-r,s,p],[r,q,-p,s]])
F = matrix(R, [[0,-f14,-f24,-f34],[f14,0,f12,f13],
               [f24,-f12,0,f23],[f34,-f13,-f23,0]])
M = L*T
G = M*F*M.transpose()
n = d*d+a*a+b*b+c*c
m = s*s+p*p+q*q+r*r

def mul(x,y):
    t,u,v,w=x
    h,i,j,k=y
    return (t*h-u*i-v*j-w*k, t*i+u*h+v*k-w*j,
            t*j-u*k+v*h+w*i, t*k+u*j-v*i+w*h)

plus = (0,f14+f23,f24-f13,f34+f12)
minus = (0,f14-f23,f24+f13,f34-f12)
expected_plus = mul(mul((s,-p,-q,-r),plus),(s,p,q,r))
expected_minus = mul(mul((d,a,b,c),minus),(d,-a,-b,-c))
actual_plus = (0,G[1,0]+G[2,3],G[2,0]+G[3,1],G[3,0]+G[1,2])
actual_minus = (0,G[1,0]-G[2,3],G[2,0]-G[3,1],G[3,0]-G[1,2])
assert actual_plus == tuple(n*x for x in expected_plus)
assert actual_minus == tuple(m*x for x in expected_minus)
assert M.transpose()*M == (n*m)*matrix.identity(R,4)
print("ok II.2 quaternion bivectors: 3 exact polynomial identities")
