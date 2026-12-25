"""I, IV, с. 202, 208, 211–212: ограниченные алгебраические проверки.

Проверяем тождество верхней внешней степени в размерностях 2–5,
знак дивергенции, квадрат наблы и квадратное уравнение кватерниона.
Не доказываем исторические утверждения, общую теорему Грассмана
и теорему существования корней одностороннего многочлена.
"""
from sage.all import QQ, PolynomialRing, ExteriorAlgebra, matrix, vector

checks = 0
for n in range(2, 6):
    P = PolynomialRing(QQ, [f"a{i}_{j}" for i in range(n) for j in range(n)])
    A = matrix(P, n, P.gens())
    E = ExteriorAlgebra(P, n, "e")
    es = E.gens()
    lhs, top = E.one(), E.one()
    for row in A.rows():
        lhs *= sum(row[j]*es[j] for j in range(n))
    for e in es:
        top *= e
    assert lhs == A.det()*top
    checks += 1

P = PolynomialRing(QQ, "d,a,b,c,x,y,z")
d,a,b,c,x,y,z = P.gens()

def mul(p, q):
    r,u,v,w = p
    s,h,j,k = q
    return vector(P, (r*s-u*h-v*j-w*k,
                      r*h+u*s+v*k-w*j,
                      r*j-u*k+v*s+w*h,
                      r*k+u*j-v*h+w*s))

q = vector(P, (d,a,b,c))
one = vector(P, (1,0,0,0))
assert mul(q,q)-2*d*q+(d*d+a*a+b*b+c*c)*one == 0
checks += 1
# Скалярная часть коммутатора всегда нулевая: iq−qi=1 невозможно.
i = vector(P, (0,1,0,0))
assert (mul(i,q)-mul(q,i))[0] == 0
checks += 1

units = [vector(P, (0,1,0,0)), vector(P, (0,0,1,0)),
         vector(P, (0,0,0,1))]
coords = (x,y,z)
def nabla(v):
    return sum((mul(e, vector(P, [f.derivative(t) for f in v]))
                for e,t in zip(units,coords)), vector(P, (0,0,0,0)))

v = vector(P, (0,x*x*y,y*y*z,z*z*x))
div = sum(v[j+1].derivative(coords[j]) for j in range(3))
assert nabla(v)[0] == -div
assert nabla(v)[0] != div
checks += 2
f = x*x*y*y*z*z+x**3+y**4
gradient = nabla(vector(P,(f,0,0,0)))
assert gradient == vector(P,(0, f.derivative(x), f.derivative(y), f.derivative(z)))
assert nabla(gradient) == vector(P,(-sum(f.derivative(t,2) for t in coords),0,0,0))
checks += 2
assert matrix(P, [[a,-b],[b,a]]).det() == a*a+b*b
checks += 1
print(f"ok proof_i04_calculus: {checks} checks")
