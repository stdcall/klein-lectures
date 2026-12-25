"""I pp.251–255: central pair potentials and quadratic length element.
These examples check the chain rule for a radial potential at r > 0.
The powers 2, 4 and -1 give three exact instances.
"""
from sage.all import var, vector, matrix, sqrt
x,y,z,vx,vy,vz,g=var('x y z vx vy vz g')
q=vector([x,y,z]); v=vector([vx,vy,vz]); r=sqrt(q.dot_product(q)); checks=0
for power in [2,4,-1]:
    U=g*r**power
    F=-g*power*r**(power-2)*q
    for j in range(3):
        assert (U.diff(q[j])+F[j]).simplify_full()==0; checks+=1
    rate=sum(U.diff(q[j])*v[j] for j in range(3))+F.dot_product(v)
    assert rate.simplify_full()==0; checks+=1
# Coordinate transformation of a generic symmetric metric:
# dq=J dQ implies dq^T A dq=dQ^T(J^T A J)dQ.
a,b,c,d,e,f,u,w,h=var('a b c d e f u w h')
A=matrix([[a,b,c],[b,d,e],[c,e,f]])
J=matrix([[1,u,0],[0,1,w],[h,0,1]])
V=vector([vx,vy,vz]); old=J*V
assert (old.dot_product(A*old)-V.dot_product(J.transpose()*A*J*V)).expand()==0; checks+=1
assert J.transpose()*A*J==(J.transpose()*A*J).transpose(); checks+=1
print(f'{checks} checks passed')
