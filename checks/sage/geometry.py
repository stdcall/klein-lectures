"""Том I, гл. IV и том II, гл. 2, B, III.

Сравниваем тождества в рациональных функциях, где cR ≠ 0.
Выбор ветвей обратных тригонометрических функций не проверяется.
"""
from sage.all import QQ, PolynomialRing, diagonal_matrix, matrix, vector

S = PolynomialRing(QQ, names="x,y,z,t,h,X,Y,Z,T,H,c,r")
x,y,z,t,h,X,Y,Z,T,H,c,r = S.gens()
K = S.fraction_field()
x1 = vector(K, [x,y,z,t,h])
x2 = vector(K, [X,Y,Z,T,H])
A = diagonal_matrix(K,[1,1,1,-c**2,r**2])
Xcols = matrix(K, [x1,x2]).transpose()


def border_det(B):
    M = B.augment(Xcols).stack(Xcols.transpose().augment(matrix(K,2,2)))
    # Разложение по строке с наименьшим числом ненулевых элементов.
    # Оно сохраняет разреженность и не требует делений.
    def expand(rows, cols):
        if not rows:
            return K.one()
        i = min(rows, key=lambda a: sum(not M[a,b].is_zero() for b in cols))
        pos = rows.index(i)
        return sum((-1)**(pos+j)*M[i,k]*expand(rows[:pos]+rows[pos+1:], cols[:j]+cols[j+1:])
                   for j,k in enumerate(cols) if M[i,k])
    return expand(list(range(7)), list(range(7)))


# II, с. 141, (7)–(9). Определитель Грама выражает квадрат синуса угла.
gram = (x1*A*x1)*(x2*A*x2) - (x1*A*x2)**2
assert gram == (Xcols.transpose()*A*Xcols).det()
assert gram != border_det(A)
assert gram == -c**2*r**2*border_det(diagonal_matrix(K,[1,1,1,-1/c**2,1/r**2]))
# (10): старший коэффициент при R², R⁴ сокращается.
leading = (x*H-h*X)**2+(y*H-h*Y)**2+(z*H-h*Z)**2-c**2*(t*H-h*T)**2
assert S(gram).degree(r) == 2
assert S(gram).coefficient({r:2}) == leading
assert leading != leading + (1+c**2)*(t*H-h*T)**2
# II, с. 136, (36)–(38): r обозначает здесь квадратный корень из K.
F = (x*x+y*y+z*z-t*t/c**2-r*r)/2
assert F.derivative(t) == -t/c**2
assert F.derivative(t) != -t**2/c**2
subs = {x:r*X, y:r*Y, z:r*Z, t:-c**2*r*T}
assert 2*F.subs(subs) == r**2*(X**2+Y**2+Z**2-c**2*T**2-1)
assert F.derivative(t).subs(subs) == r*T

# I, с. 195. Для g = f (dx² + dy²) кривизна равна −Δ log(f)/(2 f).
# На плоскости проверяется показатель знаменателя, не теорема в размерности n.
def curvature(f):
    return -sum((f.derivative(u)/f).derivative(u) for u in (x,y))/(2*f)


w = K(1+r*(x**2+y**2)/4)
assert curvature(1/w) != r
assert curvature(1/w**2) == r
print("ok geometry: 12 checks")
