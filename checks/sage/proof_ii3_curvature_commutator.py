"""II.3 E §3: commutator on a covector versus C.I (39).

At a point choose g=I by a constant linear change, not normal coordinates:
all first and second metric derivatives remain independent. Hence Gamma
is generally nonzero and both derivative and quadratic terms are tested.
All ordered index quadruples in dimensions 2, 3, 4 are checked exactly.
"""
from itertools import combinations_with_replacement, product
from sage.all import QQ, PolynomialRing

for n in (2, 3, 4):
    I = range(n)
    pairs = list(combinations_with_replacement(I, 2))
    names = [f"d{i}{j}{k}" for i,j in pairs for k in I]
    names += [f"h{i}{j}{k}{l}" for i,j in pairs for k,l in pairs]
    P = PolynomialRing(QQ, names)
    X = P.gens_dict()

    def d(i,j,k):
        i,j = sorted((i,j))
        return X[f"d{i}{j}{k}"]

    def h(i,j,k,l):
        i,j = sorted((i,j))
        k,l = sorted((k,l))
        return X[f"h{i}{j}{k}{l}"]

    # First kind = second kind at this point, but their derivatives differ.
    def gamma(p,i,j):
        return (d(p,i,j)+d(p,j,i)-d(i,j,p))/2

    def dg(p,i,j,k):
        return (h(p,i,j,k)+h(p,j,i,k)-h(i,j,p,k))/2 - sum(
            d(p,t,k)*gamma(t,i,j) for t in I)

    def coeff(i,r,k,s):
        return h(i,k,r,s)+h(r,s,i,k)-h(i,s,r,k)-h(r,k,i,s)+2*sum(
            gamma(t,i,k)*gamma(t,r,s)-gamma(t,i,s)*gamma(t,r,k)
            for t in I)

    for p,r,k,s in product(I,repeat=4):
        # (nabla_s nabla_k - nabla_k nabla_s) u_r coefficient of u_p.
        comm = -dg(p,r,k,s)+dg(p,r,s,k) + sum(
            gamma(t,r,s)*gamma(p,t,k)-gamma(t,r,k)*gamma(p,t,s)
            for t in I)
        assert comm == -coeff(p,r,k,s)/2
    print(f"n={n}: all {n**4} commutator coefficients match -C(pr,ks)/2")
