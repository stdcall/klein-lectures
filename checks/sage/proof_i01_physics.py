"""Exact checks, I printed pp.34 and36, i:magnetism/i:electrodynamics.

Harmonic homogeneous polynomials in three variables: Laplacian ranks for
degrees1..8 (the book uses1..4); their dimensions and sum of the first4.
Weber force: exact derivative of the historical velocity-dependent energy
V=k/r*(1-v**2/c**2), Assis(ed.), Weber's Main Works IV(2021), ch.4,
eqs.(4.1),(4.2), printed p.13. Here c is Weber's constant, not light speed.
The printed force's unit acceleration coefficient remains a refuted check.
No claims about physical validity of Weber electrodynamics are established.
"""
from sage.all import QQ, PolynomialRing, matrix, vector

P = PolynomialRing(QQ, names="x,y,z")
xyz = P.gens()
def basis(n):
    return [xyz[0]**a * xyz[1]**b * xyz[2]**(n-a-b)
            for a in range(n+1) for b in range(n-a+1)]

for n in range(1,9):
    source = basis(n)
    target = basis(n-2) if n >= 2 else []
    columns = [sum(m.derivative(x,2) for x in xyz) for m in source]
    lap = matrix(QQ, len(target),len(source),
                 lambda i,j: columns[j].monomial_coefficient(target[i]))
    assert len(source) - lap.rank() == 2*n+1
assert sum(2*n+1 for n in range(1,5)) == 24

R = PolynomialRing(QQ,names="r,v,a,c,k")
r,v,a,c,k = R.gens()
K = R.fraction_field()
energy = K(k/r * (1-v**2/c**2))
force = -(energy.derivative(r)*v + energy.derivative(v)*a)/v
corrected = k*(1/r**2-v**2/(c**2*r**2)+2*a/(c**2*r))
printed = k*(1/r**2-v**2/(c**2*r**2)+a/(c**2*r))
assert force == corrected
assert force != printed
assert force-printed == k*a/(c**2*r)
# The v denominators cancel: equality extends to v=0, for r*c nonzero.
assert force.denominator().degree(v) == 0
print("ok proof_i01_physics: 13 checks")
