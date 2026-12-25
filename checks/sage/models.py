"""Т. I, гл. VII, рис. 25–30. Алгебраические модели отдельных кривых."""
from sage.all import QQ, PolynomialRing, matrix

P = PolynomialRing(QQ, "t")
t = P.gen()
# Рис. 25, параметризация узловой кубики.
X,Y = t**2-1,t*(t**2-1)
assert Y**2 == X**2*(1+X)
assert all(f(-1)==f(1)==0 for f in (X,Y))
assert matrix([[f.derivative()(i) for f in (X,Y)] for i in (-1,1)]).det() != 0

# Рис. 26, в каждой из двух отмеченных точек квадратичная часть
# невырожденна и имеет два различных вещественных линейных множителя.
R = PolynomialRing(QQ, "x,y")
x,y = R.gens()
F = (x**2+y**2-1)**2-y**2*(x+QQ(3)/2)
for i in [-1,1]:
    assert F(i,0)==F.derivative(x)(i,0)==F.derivative(y)(i,0)==0
    assert matrix([[F.derivative(a).derivative(b)(i,0)
                    for a in (x,y)] for b in (x,y)]).det() < 0

# Рис. 27. После подстановки t=tan θ.
L = 1-3*t**2
W = (1+t**2)**2
assert (L**2+(t*L)**2)**2 == (L**3-3*L*(t*L)**2)*W
# При ε=0 образ начала координат имеет три прообраза: ±1/√3 и ∞.
# При ε=3 убеждаемся, что есть три различные пары вещественных
# параметров с одним образом в каждой паре и поперечными касательными.
X,Y = L+3*t**3,t*L
u = t
# p+q=u, pq=v. Редукция по кубическому уравнению для u.
poly = 3*u**3-105*u**2+864*u-256
v = -u**2/8+19*u/8-1
assert all(poly(a)*poly(b)<0 for a,b in [(0,QQ(1)/3),(10,15),(18,25)])
disc = u**2-4*v
assert disc(QQ(1)/3)>0 and disc(10)>0 and 1 < -disc[1]/(2*disc[2]) < 10

# (A(p)B(q)-B(p)A(q))/(p-q), с h[i]=(p^i-q^i)/(p-q).
def divided(A,B):
    h = [P.zero(),P.one()]
    for _ in range(max(A.degree(),B.degree())):
        h.append((u*h[-1]-v*h[-2])%poly)
    diff = sum(a*b*h[abs(i-j)]*v**min(i,j)*(1 if i>j else -1)
               for i,a in A.dict().items() for j,b in B.dict().items())
    return diff%poly

assert divided(X,W) == divided(Y,W) == 0
dx = X.derivative()*W-X*W.derivative()
dy = Y.derivative()*W-Y*W.derivative()
assert divided(dx,dy).gcd(poly) == 1
# Значение Y/W в паре находим как отношение коэффициентов остатков
# по T²−uT+v. Оно порождает поле степени 3, поэтому три сопряженных
# значения различны. В частности, у всех трех пар разные образы.
def remainder(A):
    a,b = P.zero(),P.zero()
    for c in reversed(A.list()):
        a,b = (u*a+b)%poly,(c-v*a)%poly
    return a,b

for i in [0,1]:
    num,den = remainder(Y)[i],remainder(W)[i]
    assert den.gcd(poly)==1
    assert (num*den.inverse_mod(poly)%poly).degree()>0
assert poly.is_irreducible()

# Рис. 28 и 30. В однородных параметрах s,t прямой
# (X,Y,Z,W)=(cos((m+1)s),sin((m+1)s),sin((1-m)s),cos((1-m)s)).
# Берем действительную и мнимую части степеней 1+i t.
def trig(n):
    a,b = P.one(),P.zero()
    for _ in range(n):
        a,b = a-t*b,b+t*a
    return a,b

for m in [2,3]:
    X,Y = trig(m+1)
    w,z = trig(m-1)
    Z,W = -z*(1+t**2),w*(1+t**2)
    assert X**2+Y**2-Z**2==W**2
    assert X.gcd(Y)==1 and max(X.degree(),Y.degree())==m+1
# Рис. 29. После исключения Z² уравнение сечения — эллипс.
assert x**2+2*y**2+(x**2+y**2-1)/2-QQ(11)/5 == (3*x**2+5*y**2)/2-QQ(27)/10
print("ok models: 22 checks")
