"""Т. I, гл. V, уравнения Максвелла. Т. II, гл. 2, B.III, § 5, (6)–(13)."""
from sage.all import QQ, PolynomialRing, QuadraticField, matrix, vector

# xi, eta, zeta = -curl u. D[i,j] обозначает ∂ᵢuⱼ.
# Смешанные производные при перестановке индексов совпадают.
P = PolynomialRing(QQ, ["h%d%d%d" % (i,j,k)
                         for i in range(3) for j in range(i,3) for k in range(3)])
def h(i,j,k):
    return P("h%d%d%d" % (min(i,j),max(i,j),k))

I = range(3)
def curl(d):
    return vector([d((i+1)%3,(i+2)%3)-d((i+2)%3,(i+1)%3) for i in I])

# Строки Drot — производные трех компонент -curl u.
Drot = matrix(P, [-curl(lambda j,k: h(i,j,k)) for i in I])
lap = vector([sum(h(k,k,i) for k in I) for i in I])
grad_div = vector([sum(h(i,k,k) for k in I) for i in I])
assert curl(lambda i,j: Drot[i,j]) == lap-grad_div
assert Drot[1,0]-Drot[2,1] != (lap-grad_div)[0]
assert Drot.trace() == 0
# u=(t,0,0), u₁=0 отвечает первой тройке и уравнению движения,
# но постоянная интегрирования по времени равна (1,0,0).
Z = matrix(QQ,3,3,0)
assert curl(lambda i,j: Z[i,j]) == 0
assert vector(QQ,[1,0,0]) != curl(lambda i,j: Z[i,j])

# Ведущие члены при короткой длине волны. k обозначает общий
# множитель (2π/λ)exp(...), без мнимой единицы. Векторы без сопряжения.
K = QuadraticField(-1, "eps")
eps = K.gen()
R = PolynomialRing(K, "a1,a2,a3,b,n1,n2,n3,c,k")
q = R.gens()
a,b,n,c,k = vector(q[:3]),q[3],vector(q[4:7]),q[7],q[8]
# n = grad phi. В факторе c обратим, ибо c²(n·n)=1.
G = R.ideal([c**2*(n*n)-1, c**2*(a*n)+b]).groebner_basis()
def nf(s):
    return R(s).reduce(G)

E = eps*k*(a+b*n)
H = eps*k*c*a.cross_product(n)
assert nf(n*E) == nf(n*H) == nf(E*H) == 0
assert all(nf(v) == 0 for v in H-c*E.cross_product(n))
assert nf(E*E-H*H) == 0
assert nf(c**2*(E*E)+k**2*(c**2*(a*a)-b*b)) == 0
# В исходной записи (7) пропущен множитель c, в (11) нарушен знак.
H0 = eps*k*a.cross_product(n)
assert nf(E*E-H0*H0) != 0
assert nf(c**2*(E*E)-k**2*(c**2*(a*a)-b*b)) != 0
# cP=E×H, c²u=(E²+H²)/2. Вдоль c n коэффициент равен -c u.
assert all(nf(v) == 0 for v in E.cross_product(H)+c*(E*E)*n)
assert nf(c*(n*E.cross_product(H))+E*E) == 0
print("ok waves: 13 checks")
