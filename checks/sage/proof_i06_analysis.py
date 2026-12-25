"""I, VI, с.282–291: локальные формулы, не теоремы существования.

Проверяем знаки Коши—Римана, логарифмический потенциал вне источника
и уравнение Эйлера для интеграла Дирихле. Ни компактность поверхности,
ни существование глобального сопряжения вычислением не доказываются.
"""
from sage.all import QQ, PolynomialRing, matrix

P = PolynomialRing(QQ, "a,b,x,y,ux,uy,hx,hy,e,uxx,uyy")
a,b,x,y,ux,uy,hx,hy,e,uxx,uyy = P.gens()
J = matrix(P,[[a,-b],[b,a]])
assert J.det() == a*a+b*b
assert J.transpose()*J == (a*a+b*b)*matrix.identity(P,2)
# Cauchy–Riemann: v_x=−u_y, v_y=u_x. Для log r
# сопряжённая дифференциальная форма — d arg z.
K = P.fraction_field()
px,py = K(x/(x*x+y*y)),K(y/(x*x+y*y))
assert px.derivative(x)+py.derivative(y) == 0
assert (-py).derivative(y) == px.derivative(x)
# Приращение энергии с u→u+εh. Первая вариация после
# интегрирования по частям равна −2∫h Δu при нулевом следе h.
energy = (ux+e*hx)**2+(uy+e*hy)**2
assert energy.derivative(e).subs({e:0}) == 2*(ux*hx+uy*hy)
L = ux**2+uy**2
assert -(L.derivative(ux,2)*uxx+L.derivative(uy,2)*uyy) == -2*(uxx+uyy)
# С.294: противоположный конец хорды через P=(r,0).
# Используем рациональную параметризацию единичной окружности.
R = PolynomialRing(QQ, "r,s").fraction_field()
r,s = R.gens()
X,Y = (1-s*s)/(1+s*s),2*s/(1+s*s)
den = 1-2*r*X+r*r
Qx = (2*r-(1+r*r)*X)/den
Qy = -(1-r*r)*Y/den
assert Qx*Qx+Qy*Qy == 1
assert (X-r)*Qy-Y*(Qx-r) == 0
# Производная аргумента — x y′−y x′; отношение даёт ядро Пуассона.
assert (Qx*Qy.derivative(s)-Qy*Qx.derivative(s))/(X*Y.derivative(s)-Y*X.derivative(s)) == (1-r*r)/den
print("ok proof_i06_analysis: 9 checks")
