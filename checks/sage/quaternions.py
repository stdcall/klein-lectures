"""Том II, гл. 1, B, §§ 3 и 4. Тождества над кольцами многочленов."""
from sage.all import QuadraticField, PolynomialRing, ZZ, matrix, vector, identity_matrix

G = QuadraticField(-1, "i")
i = G.gen()
S = PolynomialRing(G, names="a,b,c,d,p,q,r,s,x,y,z,t")
a, b, c, d, p, q, r, s, x, y, z, t = S.gens()


def representation(d, a, b, c):
    return matrix(S, [[d + i*a, b + i*c], [-b + i*c, d - i*a]])


def norm(d, a, b, c):
    return d*d + a*a + b*b + c*c


# Матрица (A), столбцы записаны в порядке 1, i, j, k.
left = matrix(S, [[d,-a,-b,-c], [a,d,-c,b], [b,c,d,-a], [c,-b,a,d]])
right = matrix(S, [[s,-p,-q,-r], [p,s,r,-q], [q,-r,s,p], [r,q,-p,s]])
argument = vector(S, [t,x,y,z])
u = representation(d,a,b,c)
v = representation(s,p,q,r)
w = representation(t,x,y,z)
assert u.det() == norm(d,a,b,c)
assert representation(*(left*argument)) == u*w
assert representation(*(right*argument)) == w*v
assert representation(*(left*right*argument)) == u*w*v
assert left*right == right*left
for M, N in [(left, norm(d,a,b,c)), (right, norm(s,p,q,r))]:
    assert M.det() == N**2
    assert M.transpose()*M == N*identity_matrix(S,4)
# При правом умножении на сопряжённый кватернион скалярная часть
# после деления на квадрат нормы остаётся равной t.
assert (u*w*representation(d,-a,-b,-c)).trace() == 2*t*norm(d,a,b,c)

T = PolynomialRing(ZZ, names="a,b,c,d,e,f,l")
a,b,c,d,e,f,l = T.gens()
A = matrix(T, [[a,f,e],[f,b,d],[e,d,c]])
m = b*c+c*a+a*b-d*d-e*e-f*f
assert (A+l*identity_matrix(T,3)).det() == l**3+(a+b+c)*l*l+m*l+A.det()
assert (a+b+c)**2-2*m == (A*A).trace()
print("ok quaternions: 12 checks")
