"""Т. II, гл. 3, B, §§ 2–5. Метрика поверхности, (7), (13)–(15), (28)–(36).

Сравниваем тождества в независимых значениях коэффициентов и производных
метрики в точке. Для геодезических предполагается D=EG−F² ≠ 0, для обычных
углов форма положительно определена. Проверка локальная, не существование
геодезической сети и не утверждения о конечных расстояниях.
"""
from itertools import combinations_with_replacement
from sage.all import QQ, PolynomialRing, matrix, vector

# Метрика g(u,v), ее частные производные до второго порядка.
# x=(u,v) зависит от двух параметров, индексы 0,1 у x — операции d,δ.
def indices(least,most):
    return [k for n in range(least,most+1)
            for k in combinations_with_replacement(range(2),n)]

def symbol(c,k):
    return c+"".join(map(str,k))

names = [symbol(c,k) for k in indices(0,2) for c in "EFG"]
names += [symbol(c,k) for k in indices(1,3) for c in "uv"]
R = PolynomialRing(QQ,names+["f0","f1","a","b"])
r = R.gens_dict()

def g(k=()):
    e,h,z = (r[symbol(c,k)] for c in "EFG")
    return matrix(R,[[e,h],[h,z]])

x = {k:vector(R,[r[symbol(c,k)] for c in "uv"]) for k in indices(1,3)}
d,e = x[0,], x[1,]
G0 = g()
E,F,G,Eu,Fu,Gu,Ev,Fv,Gv = R.gens()[:9]
Evv,Fuv,Guu = r["E11"],r["F01"],r["G00"]
D = E*G-F**2
adj = matrix([[G,-F],[-F,E]])
w = vector([r["f0"],r["f1"]])
cross = matrix([d,e]).det()

# (13)–(15), (35), (35′).
assert (d*G0*d)*(e*G0*e)-(d*G0*e)**2 == D*cross**2
assert matrix([[0,1],[1,0]]).det() == -1
border = matrix([[E,F,w[0]],[F,G,w[1]],[w[0],w[1],0]])
assert -border.det() == w*adj*w
special = {E:4,F:0,G:9,w[0]:1,w[1]:0}
assert (-border.det()).subs(special) == 9
assert D.subs(special) == 36

# Полное дифференцирование с коммутирующими приращениями.
def chain(i):
    change = {}
    for k in indices(0,1):
        for c in "EFG":
            change[r[symbol(c,k)]] = sum(
                x[i,][j]*r[symbol(c,sorted(k+(j,)))] for j in range(2))
    for k in indices(1,2):
        change.update(zip(x[k],x[tuple(sorted(k+(i,)))]))
    def diff(p):
        return sum(p.derivative(z)*change[z] for z in p.variables())
    return diff

dd,de = chain(0), chain(1)
A,B,C = d*G0*d,d*G0*e,e*G0*e
omega = de(de(A))-2*dd(de(B))+dd(dd(C))
assert dd(de(B)) == de(dd(B))
assert not set(omega.variables()).intersection(z for k in indices(3,3) for z in x[k])

# Γ_{a,ij} непосредственно из производных g. Сравнение с (7) и (29).
h = [g((0,)),g((1,))]
gamma = [matrix(R,2,2,lambda i,j:
         (h[i][a,j]+h[j][a,i]-h[a][i,j])/2) for a in range(2)]
assert 2*gamma[0] == matrix([[Eu,Ev],[Ev,2*Fv-Gu]])
assert 2*gamma[1] == matrix([[2*Fu-Ev,Gu],[Gu,Gv]])
# Для (30) третье приращение достаточно брать постоянным:
# все его производные сокращаются благодаря симметрии метрической формы.
def polar(i,j):
    return sum(x[i,][a]*h[a] for a in range(2))*x[j,] + G0*x[tuple(sorted((i,j)))]

# Значения D x_{ij} из (29).
solution = {}
for i,j in indices(2,2):
    y,z = x[i,],x[j,]
    v = vector([y*M*z for M in gamma])
    assert polar(i,j)+polar(j,i)-vector([y*M*z for M in h]) == 2*(G0*x[i,j]+v)
    solution.update(zip(x[i,j],-adj*v))

# (33) — (36). Умножаем на D² до замены вторых дифференциалов.
# Считаем числитель без обращения к полю дробей.
def cleared(p):
    total = R.zero()
    for mon,coeff in p.dict().items():
        factors = [(R.gen(j),power) for j,power in enumerate(mon) if power]
        n = sum(power for z,power in factors if z in solution)
        assert n <= 2
        term = coeff*D**(2-n)
        for z,power in factors:
            term *= solution.get(z,z)**power
        total += term
    return total

# Печатная правая часть (28) с заменой -2EvGv на -2EvFv.
rhs = E*(Ev*Gv-2*Fu*Gv+Gu**2) + F*(Eu*Gv-Ev*Gu-2*Ev*Fv+4*Fu*Fv-2*Gu*Fu)
rhs += G*(Eu*Gu-2*Fv*Eu+Ev**2)-2*D*(Evv-2*Fuv+Guu)
lhs = -2*cleared(omega)
assert lhs == D*cross**2*rhs
assert lhs != D*cross**2*(rhs+2*F*Ev*(Fv-Gv))
print("ok surface: 14 checks")
