"""I, printed p. 28, i:diffgeom: Legendre's spherical excess rule.

Run with sage -python. Exact counterexample to the unqualified equality:
unit-sphere vertices (0,0,1), (1,0,0), (1/2,sqrt(3)/2,0).
Sides are pi/2, pi/2, pi/3; angles are pi/2, pi/2, pi/3.
The Euclidean triangle with these side lengths has cos(C)=7/9.
Equal thirds of excess would give C=2*pi/9, hence cos(3*C)=-1/2,
contradicting the exact triple-angle polynomial at 7/9.
This refutes exactness; it does not prove the small-triangle asymptotic.
"""
from sage.all import QQ, SR, vector, sqrt

v = [vector(SR, t) for t in ((0, 0, 1), (1, 0, 0), (QQ(1)/2, sqrt(3)/2, 0))]
assert all(x.dot_product(x) == 1 for x in v)
assert v[0].dot_product(v[1]) == 0
assert v[0].dot_product(v[2]) == 0
assert v[1].dot_product(v[2]) == QQ(1)/2
# At the north pole the tangent vectors are v[1], v[2].
# At each equatorial vertex its meridional edge is perpendicular to the equator.
assert v[0].dot_product(v[1].cross_product(v[2])) != 0
cos_c = (2 * QQ(1)/4 - QQ(1)/9) / (2 * QQ(1)/4)
assert cos_c == QQ(7)/9
assert 4 * cos_c**3 - 3 * cos_c == -QQ(329)/729
assert 4 * cos_c**3 - 3 * cos_c != -QQ(1)/2
print("ok proof_i01_legendre: 8 checks")
