"""II.2 B II §6: physical matrix and four divergences, left-handed axes."""
from sage.all import PolynomialRing, QQ, matrix, vector

names = ["E1","E2","E3","H1","H2","H3","c"]
names += [f"d{a}{j}" for a in range(6) for j in range(3)]
R = PolynomialRing(QQ, names=names)
z = R.gens()
f = z[:6]
c = z[6]
D = matrix(R,6,3,z[7:])
K = R.fraction_field()
E = vector(K,f[:3])
H = vector(K,f[3:])
u = (E*E+H*H)/2
g = E.cross_product(H)/c
stress = E.column()*E.row()+H.column()*H.row()-u*matrix.identity(K,3)
T = stress.augment(g.column()).stack(matrix(K,1,4,list(g)+[-u/c**2]))
curlE = vector(K,[D[2,1]-D[1,2],D[0,2]-D[2,0],D[1,0]-D[0,1]])
curlH = vector(K,[D[5,1]-D[4,2],D[3,2]-D[5,0],D[4,0]-D[3,1]])
dt = list(-c*curlH)+list(c*curlE)

def spatial(p,j):
    return sum(p.derivative(f[a])*D[a,j] for a in range(6))

def temporal(p):
    return sum(p.derivative(f[a])*dt[a] for a in range(6))

zero_div = {D[0,0]:-D[1,1]-D[2,2],D[3,0]:-D[4,1]-D[5,2]}
for i in range(4):
    balance = sum(spatial(T[i,j],j) for j in range(3))+temporal(T[i,3])
    assert balance.subs(zero_div) == 0
assert sum(spatial(g[j],j) for j in range(3)) == temporal(u)/c**2
S = -c**2*g
assert temporal(u)+sum(spatial(S[j],j) for j in range(3)) == 0
print("ok II.2 physical tensor: 4 divergences and 2 energy identities")
