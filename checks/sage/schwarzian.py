"""Т. I, гл. VIII. Уравнение Шварца и шесть перестановок 0,1,∞.

Рациональные тождества предполагают ненулевые знаменатели. Два решения
образуют фундаментальную пару. Рассматривается обыкновенная точка, где
знаменатель их отношения отличен от нуля.
"""
from sage.all import PolynomialRing, QQ

P = PolynomialRing(QQ, "z,a,b,g,y,v,u,w")
F = P.fraction_field()
z,a,b,g,y,v,u,w = map(F, P.gens())
p = (g-(a+b+1)*z)/(z*(1-z))
q = a*b/(z*(z-1))
# y'=v, u'=w. Дифференцирование по решениям уравнения Гаусса.
def D(r):
    return sum(r.derivative(x)*h for x,h in (
        (z,1), (y,v), (v,-p*v-q*y), (u,w), (w,-p*w-q*u)
    ))


d1 = D(y/u)
d2 = D(d1)
d3 = D(d2)
S = d3/d1-3*(d2/d1)**2/2
assert S == 2*q-p**2/2-D(p)


def triangle(z,L,M,N):
    return ((1-L**2)/(2*z**2) + (1-M**2)/(2*(1-z)**2)
            - (L**2+M**2-N**2-1)/(2*z*(1-z)))


L,M,N = 1-g, g-a-b, a-b
assert S == triangle(z,L,M,N)
# Дробно-линейная замена имеет собственную производную Шварца 0.
for f,U,V,W in ((z,L,M,N), (1-z,M,L,N), (1/z,N,M,L),
                (1/(1-z),N,L,M), (z/(z-1),L,N,M), ((z-1)/z,M,N,L)):
    h = D(f)
    assert 2*D(D(h))*h == 3*D(h)**2
    assert h**2 * triangle(f,U,V,W) == S
print("Уравнение Шварца. Два вывода правой части, шесть перемен аргумента.")
