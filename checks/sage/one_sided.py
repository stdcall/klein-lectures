"""Т. I, гл. IV, с. 212. Корень одностороннего многочлена над H.

Пусть F непостоянен и коэффициенты стоят слева. Переменная t центральна.
В N=F*conj(F) коэффициенты действительны по сопряжению, а старший есть
квадрат нормы старшего коэффициента F. По основной теореме алгебры у N
есть комплексный корень. Если он вещественный, то он обращает в нуль F.

В противном случае вещественный неприводимый квадратный множитель D,
отвечающий этому корню, делит N. По модулю D имеем F=A*t+B. Если A=0,
то |B|²=0 и подойдёт любой корень D. Иначе |A*t+B|²=|A|²*D(t) для
вещественных t по сравнению коэффициентов. Кватернион q=-conj(A)*B/|A|²
обращает в нуль A*t+B и D. Отсюда F(q)=0, так как F=Q*D+A*t+B, а D
имеет вещественные коэффициенты. Правые коэффициенты сводятся к левым
сопряжением. Здесь проверяются тождества шага с остатком A*t+B.

Нельзя заменять F(q) произвольным произведением значений сомножителей
в H. В вычислении с остатком существенно, что D лежит в R[t].
"""
from sage.all import PolynomialRing, QQ, vector

P = PolynomialRing(QQ, "a,b,c,d,e,f,g,h,t")
a,b,c,d,e,f,g,h,t = P.gens()
one = vector(P, (1,0,0,0))
A = vector(P, (a,b,c,d))
B = vector(P, (e,f,g,h))


def times(x, y):
    r,i,j,k = x
    s,u,v,w = y
    return vector(P, (r*s-i*u-j*v-k*w, r*u+i*s+j*w-k*v,
                      r*v-i*w+j*s+k*u, r*w+i*v-j*u+k*s))


def conj(x):
    return 2*x[0]*one-x


aa = A.dot_product(A)
ab = A.dot_product(B)
bb = B.dot_product(B)
R = t*A+B
assert times(R,conj(R)) == (aa*t*t+2*ab*t+bb)*one
# X=|A|²q. После устранения знаменателей обе проверки полиномиальны.
X = -times(conj(A),B)
assert times(A,X)+aa*B == 0
assert times(X,X)+2*ab*X+aa*bb*one == 0
print("one_sided: 3 identities for the quaternionic remainder")
