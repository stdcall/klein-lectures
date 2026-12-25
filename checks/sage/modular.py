"""Т. I, главы I и VIII. Формы решётки, J и обратный ряд.

q=exp(πiω), u=q². Ряды сравниваются формально до указанного порядка.
Нормировки: полный период ω₂, g₂/(2π/ω₂)^4=E₄/12,
g₃/(2π/ω₂)^6=E₆/216. J=j/1728. Шести значениям двойного отношения
соответствуют перестановки точек ветвления.
"""
from sage.all import QQ, PolynomialRing, PowerSeriesRing, bernoulli, sigma

A = PolynomialRing(QQ, "x")
x = A.gen()
den = 27*x**2*(1-x)**2
num = 4*(x**2-x+1)**3
assert num-den == ((x+1)*(x-2)*(2*x-1))**2
assert num.gcd(den) == 1
J = num/den
for v in [x, 1-x, 1/x, x/(x-1), 1/(1-x), (x-1)/x]:
    assert J(v) == J

N = 14
P = PowerSeriesRing(QQ, "u", default_prec=N+2)
u = P.gen()


def eisenstein(k):
    return 1-2*k/bernoulli(k)*sum(sigma(m,k-1)*u**m for m in range(1,N+2))


def lambert(k):
    return sum(m**k*u**m/(1-u**m) for m in range(1,N+2))


E, G = eisenstein(4).add_bigoh(N+2), eisenstein(6).add_bigoh(N+2)
assert E/12 == QQ(1)/12 + 20*lambert(3)
assert G/216 == QQ(1)/216 - QQ(7)/3*lambert(5)
delta = u
for m in range(1,N+1):
    delta *= (1-u**m)**24
    delta = delta.add_bigoh(N+2)
assert E**3-G**2 == 1728*delta

# w=1/J. Приращение логарифма: D(w)=∂ρ log F|ρ=0.
# Производная вычисляется по рекурсии коэффициентов F.
R = PolynomialRing(QQ,"rho").fraction_field()
rho = R.gen()
a = R.one()
F, dF = P.one(), P.zero()
for m in range(1,N+1):
    a *= ((rho+QQ(1)/12+m-1)*(rho+QQ(5)/12+m-1))/((2*rho+m)*m)
    F += a(0)*u**m
    dF += a.derivative()(0)*u**m
D = dF.add_bigoh(N+1)/F
assert D[1] == QQ(31)/72 and D[2] == QQ(13157)/82944
w = 1728*delta/E**3
assert w[1] == 1728
# 2πiω=log(w/1728)+D(w). Проверка в исходной, а не обращённой переменной.
residual = w*D(w).exp()-1728*u
assert residual.prec() >= N+1 and residual.valuation() >= N+1
print(f"Модулярный инвариант. Шесть преобразований, E₄, E₆, Δ, обращение до u^{N}.")
