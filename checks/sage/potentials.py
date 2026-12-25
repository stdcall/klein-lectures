"""Том II, гл. 2, B, II, §§ 3–5 и III, § 3. Соглашения о знаках."""
from itertools import combinations
from sage.all import QuadraticField, PolynomialRing, matrix, vector

K = QuadraticField(-1, "eps")
eps = K.gen()
I = range(4)
pairs = list(combinations(I, 2))
R = PolynomialRing(K, ["d%d%d" % (a,b) for a in I for b in I] +
                   ["u%d" % a for a in I]+["v%d" % a for a in I]+["x%d" % a for a in I]+
                   ["e","m","c","t","w"])
r = R.gens()
D = matrix(R, 4, 4, r[:16])  # D[i,k] = ∂ᵢ qₖ
u,v,x = [vector(r[j:j+4]) for j in (16,20,24)]
e,m,c,t,w = r[-5:]
F = D - D.transpose()
# (19): действие дифференциальной формы на паре касательных векторов.
assert sum(F[i,k]*(u[i]*v[k]-u[k]*v[i]) for i,k in pairs) == u*F*v
# (28)–(29): после интегрирования по частям берется минус дивергенция.
J = sum(F[i,k]**2 for i,k in pairs)
for i in I:
    for k in I:
        assert -J.derivative(D[k,i]) == 2*F[i,k]
assert x*F*x == 0
# (41)–(43): полная производная по s минус производная по x_i.
L = m*(v*v)/2 - eps*e*(u*v)
for i in I:
    momentum = L.derivative(v[i])
    dp = sum(momentum.derivative(v[k])*x[k] +
             momentum.derivative(u[k])*(v*D)[k] for k in I)
    grad = sum(L.derivative(u[k])*D[i,k] for k in I)
    assert dp-grad == m*x[i] + eps*e*(F*v)[i]
# (46′): тождество Грама и неизменность всех миноров при сдвиге.
p = u*x
assert (x*x)*(u*u)-p*p == sum((x[i]*u[k]-x[k]*u[i])**2 for i,k in pairs)
for i,k in pairs:
    assert (x[i]+w*u[i])*u[k]-(x[k]+w*u[k])*u[i] == x[i]*u[k]-x[k]*u[i]

# (47), (47′): x[0:3] — пространственное смещение, t — задержка,
# v — производная мировых координат по собственному времени.
A = R.fraction_field()
direction = vector(A, [v[i]/(eps*c) for i in range(3)] + [v[3]])
delta = vector(A, list(x[:3])+[eps*c*t])
P = direction*delta
Ptime = v[3]*t - (v[:3]*x[:3])/c**2
assert P == eps*c*Ptime
radius = -eps*P
assert radius**2 == -P**2
q = -eps*e*direction/radius
assert q == e*direction/P
for i in range(3):
    assert q[i] == -e*v[i]/(c**2*Ptime)
assert eps*c*q[3] == e*v[3]/Ptime
# В системе покоя, t = r/c, при запаздывающем решении r > 0.
assert (-eps*(eps*c*t)).subs({t:w/c}) == w
print("ok potentials: 37 checks")
