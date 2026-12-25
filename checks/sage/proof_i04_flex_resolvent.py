"""I, p.188: knowing four singular Hesse-pencil members need not give flexes.

Independent exact counterexample to the printed assertion about arithmetic
operations alone. For F=y^2*z-x^3+2*z^3, the Hessian is 24*x*(y^2-6*z^2).
The four singular members are known over Q(zeta_3), but a flex (0:sqrt(-2):1)
is not rational over that field. Factoring a singular cubic requires an
additional quadratic extension. This does not classify general flex fields.
Expected coefficients and count four come from the pencil construction in
the book; the explicit counterexample is independent of its schematic figure.
"""
from sage.all import QQ, PolynomialRing, QuadraticField, matrix

K = QuadraticField(-3, 's')
s = K.gen()
zeta = (-1 + s) / 2
R = PolynomialRing(K, names=('x', 'y', 'z'))
x, y, z = R.gens()
F = y**2*z - x**3 + 2*z**3
H = matrix(R, [[F.derivative(a).derivative(b) for b in (x,y,z)]
               for a in (x,y,z)]).det()
assert H == 24*x*(y**2-6*z**2)
for coordinate in (x,y,z):
    assert R.ideal([F.derivative(a) for a in (x,y,z)]
                   + [coordinate-1]).groebner_basis() == [R.one()]
lambdas = [-zeta**i/48 for i in range(3)]
assert len(set(lambdas)) + 1 == 4  # fourth member is H itself
for lam in lambdas:
    G = F + lam*H
    # y^2 coefficient gives the explicit line factor z+24*lambda*x.
    assert G.subs({z: -24*lam*x}) == 0
    assert G == (z+24*lam*x)*(y**2+2*(z-48*lam*x)**2)
assert F-H/48 == (z-x/2)*(y**2+2*(x+z)**2)
assert F.subs({x:0,z:1}) == y**2+2
assert H.subs({x:0,z:1}) == 0
T = PolynomialRing(K, 't')
t = T.gen()
assert (t**2+2).is_irreducible()  # refutes the printed arithmetic-only claim
print('ok proof_i04_flex_resolvent: 15 checks')
