"""I printed pp.37,39,41: displayed elementary formulas.

Exact polynomial identity for division of the circle17; finite check of the
stated quadratic reciprocity formula on distinct odd primes<200; the first
two Gauss hypergeometric coefficients in a rational function field.
The finite reciprocity check is not a proof of the general theorem.
No assertion about a general classification of constructible polygons.
"""
from sage.all import QQ, PolynomialRing, prime_range, kronecker

P = PolynomialRing(QQ,"x")
x = P.gen()
assert x**17-1 == (x-1)*sum(x**j for j in range(17))
assert sum(x**j for j in range(17)).degree() == 16
checked = 2
for p in prime_range(3,200):
    for q in prime_range(3,200):
        if p == q:
            continue
        assert kronecker(q,p)*kronecker(p,q) == (-1)**(((p-1)//2)*((q-1)//2))
        checked += 1
# Without the distinctness condition, the displayed equation is false.
assert kronecker(3,3)**2 != (-1)**1
checked += 1
R = PolynomialRing(QQ,names="a,b,c")
a,b,c = R.gens()
K = R.fraction_field()
coeff1 = K(a*b/c)
coeff2 = K(a*(a+1)*b*(b+1)/(2*c*(c+1)))
assert coeff1 == a*b/c
assert coeff2/coeff1 == (a+1)*(b+1)/(2*(c+1))
checked += 2
print(f"ok proof_i01_pure: {checked} checks")
