"""I pp.220–222: endpoint gradients and visual optical reciprocity.
The latter concerns angular size viewed from a fixed eye position in the
same external medium, B nonzero, not transverse image magnification.
Exact symbolic paraxial matrices; not a full wave-optics validation.
"""
from sage.all import SR, var, sqrt, matrix, QQ
c,n=var("c n"); a=var("a0 a1 a2"); b=var("b0 b1 b2"); d=[b[i]-a[i] for i in range(3)]
r=sqrt(sum(x*x for x in d)); W=c*n*r; checks=0
for i in range(3):
 assert (W.derivative(b[i])-c*n*d[i]/r).simplify_full()==0; checks+=1
 assert (W.derivative(a[i])+c*n*d[i]/r).simplify_full()==0; checks+=1
for coords in [a,b]:
 assert (sum(W.derivative(x)**2 for x in coords)-c*c*n*n).simplify_full()==0; checks+=1
# Printed equations fail for c=2,n=3,d=(1,2,2),r=3.
assert 2*3*QQ(1)/3 != 3*QQ(1)/3; checks+=1
assert -2*3*QQ(1)/3 != 3*QQ(1)/3; checks+=1
A,B,C,D=var("A B C D"); M=matrix(SR,[[A,B],[C,D]])
# On determinant-one matrices inverse B=-B; reversing angle conventions
# changes signs again but leaves its magnitude.
assert (M.inverse()[0,1]*(A*D-B*C)+B).simplify_full()==0; checks+=1
x,y,f=var("x y f"); P=lambda s:matrix(SR,[[1,s],[0,1]]); L=matrix(SR,[[1,0],[-1/f,1]])
assert ((P(y)*L*P(x))[0,1]-(x+y-x*y/f)).simplify_full()==0; checks+=1
assert ((P(y)*L*P(x))[0,1]-(P(x)*L*P(y))[0,1]).simplify_full()==0; checks+=1
# Transverse image magnification is a different quantity, reciprocal.
assert -QQ(3)/2/3 == -QQ(1)/2 and -3/(QQ(3)/2)==-2; checks+=1
print(f"ok proof_i05_optics: {checks} checks")
