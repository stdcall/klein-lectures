"""I, VI, pp.296–301: local ODE and hypergeometric checks.

The printed positive-power statement is refuted by the constant solution.
The coefficientwise confluent limit does not prove analytic convergence.
The coordinate calculation tests the stated caveat at infinity, not the
general Fuchs theorem. Genus and regularity of hyperelliptic differentials
follow generally from Riemann–Hurwitz and the local parameters used below.
"""
from sage.all import QQ, PolynomialRing

R = PolynomialRing(QQ, "z,w,a,b,c")
z,w,a,b,c = R.gens()
K = R.fraction_field()
assert R(1).derivative(z) == 0
assert R(1).constant_coefficient() != 0  # refutes positive powers only
nchecks = 2
# At z=1/w, d/dz=-w² d/dw. Thus y''+y=0 becomes
# Y''+2Y'/w+Y/w⁴=0: fourth-order pole violates the bound 2.
assert (-w*w).derivative(w)*(-w*w) == 2*w**3
assert K(1/w**4).denominator().degree(w) == 4
nchecks += 2
# Fixed coefficient of 2F1(a,b;c;t/(ab)) tends to that of 0F1.
for j in range(1,9):
    numerator = R(1)
    denominator = R(1)
    for k in range(j):
        numerator *= (a+k)*(b+k)
        denominator *= (c+k)*(k+1)
    assert numerator.degree(a) == j and numerator.degree(b) == j
    assert numerator.coefficient({a:j,b:j}) == 1
    assert denominator == R.prod((c+k)*(k+1) for k in range(j))
    nchecks += 3
# Double cover: n finite branch points, with infinity branched iff n odd.
# For each z^k dz/sqrt(f_n), k=0,...,g-1, the order at infinity
# is nonnegative. At finite branch points z-a=t² gives order zero.
for n in range(3,17):
    branches = n+(n%2)
    genus = (branches-2)//2
    assert 2*genus-2 == -4+branches
    for k in range(genus):
        order = n-3-2*k if n%2 else n//2-2-k
        assert order >= 0
        nchecks += 1
    nchecks += 1
print(f"ok proof_i06_linear: {nchecks} checks")
