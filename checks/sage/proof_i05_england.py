"""I pp.258–262: infinitesimal deformation, Kelvin transform, tidal response.
Coefficient-by-coefficient chain-rule proof of Kelvin's identity in R3,
away from x=0, for an arbitrary C2 potential. Exact symbolic algebra.
"""
from sage.all import var, vector, matrix, sqrt, QQ, sin, cos
x,y,z=var('x y z'); q=vector([x,y,z]); r=sqrt(q.dot_product(q))
lap=lambda f:sum(f.diff(t,2) for t in q)
grad=lambda f:vector([f.diff(t) for t in q])
w=1/r; inv=q/r**2; checks=0
assert lap(w).simplify_full()==0; checks+=1
for i in range(3):
    assert (2*grad(w).dot_product(grad(inv[i]))+w*lap(inv[i])).simplify_full()==0; checks+=1
    for j in range(3):
        assert (w*grad(inv[i]).dot_product(grad(inv[j]))-(r**-5 if i==j else 0)).simplify_full()==0; checks+=1
assert (lap(x/r**2)+2*x/r**4).simplify_full()==0; checks+=1
# Nine displacement derivatives: six strain components and three rotations
# reconstruct the whole displacement gradient. Engineering shear =2epsilon.
a=var('a0 a1 a2 a3 a4 a5 a6 a7 a8'); M=matrix(3,3,a)
E=(M+M.transpose())/2; K=(M-M.transpose())/2
assert M==E+K; checks+=1
rot=vector([(M[2,1]-M[1,2])/2,(M[0,2]-M[2,0])/2,(M[1,0]-M[0,1])/2])
printed=vector([M[1,2]-M[2,1],M[2,0]-M[0,2],M[0,1]-M[1,0]])
assert printed==-2*rot; checks+=1
ox,oy,oz=var('ox oy oz'); Om=matrix([[0,-oz,oy],[oz,0,-ox],[-oy,ox,0]])
assert (Om+Om.transpose()).is_zero(); checks+=1
# Linear steady forced oscillator: no extra frequency, except that resonance
# requires separate treatment and free transients are not included.
t,om,m,d,k=var('t om m d k'); den=(k-m*om**2)**2+d**2*om**2
u=((k-m*om**2)*sin(om*t)-d*om*cos(om*t))/den
assert (m*u.diff(t,2)+d*u.diff(t)+k*u-sin(om*t)).simplify_full()==0; checks+=1
print(f'{checks} checks passed')
