"""Том II, гл. 2, B, I, § 6 и II, § 1. Знаки при l = ict."""
from sage.all import QuadraticField, PolynomialRing, diagonal_matrix, matrix, vector

K = QuadraticField(-1, "i")
i = K.gen()
R = PolynomialRing(K, names="h,s,X,Y,Z,L,M,N,c,v")
h,s,X,Y,Z,L,M,N,c,v = R.gens()
d = h*h-s*s
A = matrix(R, [[h,0,0,-i*s],[0,1,0,0],[0,0,1,0],[i*s,0,0,h]])
assert A*A.transpose() == diagonal_matrix(R,[d,1,1,d])
assert A.det() == d

# Запись всех шести компонент в соглашении (18′).
def fields(X,Y,Z,L,M,N):
    return matrix(R, [[0,N,-M,i*X],[-N,0,L,i*Y],
                      [M,-L,0,i*Z],[-i*X,-i*Y,-i*Z,0]])


F = fields(X,Y,Z,L,M,N)
B = A*F*A.transpose()
# Полиномиальное равенство до нормировки h² − s² = 1.
assert B == fields(d*X, h*Y-s*N, h*Z+s*M, L, h*M+s*Z, h*N-s*Y)
assert B[0,2]*B[3,1]+B[0,1]*B[2,3]+B[0,3]*B[1,2] == i*d*(X*L+Y*M+Z*N)

# В плоскости (x,t) формула (17) имеет строки (1,-v), (-v/c²,1).
# Единственный q при c ≠ 0, дающий пропорциональные строки в (20), равен -v/c.
Q = R.fraction_field()
q = -Q(v)/c
T = matrix(Q, [[1,c*q],[q/c,1]])
assert T == matrix(Q, [[1,-v],[-Q(v)/c**2,1]])
metric = diagonal_matrix(Q,[1,-c**2])
assert T.transpose()*metric*T == (1-q*q)*metric

# Переход от кососимметричной матрицы к симметричному тензору без следа.
F2 = F*F
assert F2 == F2.transpose()
half = K(1)/2
energy = F2 - (F2.trace()/4)*diagonal_matrix(R,[1]*4)
assert energy.trace() == 0
assert energy[3,3] == half*(X*X+Y*Y+Z*Z+L*L+M*M+N*N)
print("ok lorentz: 9 checks")
