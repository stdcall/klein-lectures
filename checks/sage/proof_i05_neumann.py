"""I pp.243–246: lattice planes, zones, reciprocity, Helmholtz mode.
Exact algebraic checks plus a degenerate counterexample; this does not
prove the historical crystal occurrence probability claim.
"""
from sage.all import QQ, SR, vector, var, sqrt, exp, I
checks=0
a=vector(QQ,[1,2,3]); b=vector(QQ,[3,-1,2]); c=vector(QQ,[-2,4,1])
n=(b-a).cross_product(c-a)
assert n!=0; checks+=1
assert n.dot_product(b-a)==0 and n.dot_product(c-a)==0; checks+=1
for j in [-5,-1,0,1,7]:
    p=a+j*(b-a)+3*(c-a)
    assert n.dot_product(p-a)==0; checks+=1
# General reason: cross products of independent integral lattice vectors
# are nonzero integral normals. Their integer linear combinations give
# infinitely many distinct lattice points in the plane.
u=vector(QQ,[0,0,1]); nx=vector(QQ,[1,0,0]); ny=vector(QQ,[0,1,0])
assert nx.dot_product(u)==ny.dot_product(u)==0 and nx.cross_product(ny)!=0; checks+=1
# Three collinear integral points may lie in an irrational plane.
bad=vector(SR,[0,1,sqrt(2)])
assert all(bad.dot_product(vector(SR,[j,0,0]))==0 for j in [0,1,2]); checks+=1
assert sqrt(2) not in QQ; checks+=1
# The Neumann numerator is the scalar product of oriented line elements,
# and r=|x-x'| is invariant under exchange of the two curves.
v=vector(QQ,[2,-1,3]); w=vector(QQ,[5,4,-2])
assert v.dot_product(w)==w.dot_product(v); checks+=1
x,y,k=var('x y k'); mode=exp(I*k*x)
assert (mode.diff(x,2)+mode.diff(y,2)+k*k*mode).simplify_full()==0; checks+=1
print(f'{checks} checks passed')
