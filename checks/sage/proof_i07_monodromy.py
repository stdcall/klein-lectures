"""I pp.367–369: small cover/permutation consistency examples.
No general Galois solving or number-field reconstruction is performed.
"""
from sage.all import QQ, PolynomialRing, QuadraticField, SymmetricGroup, PermutationGroup
checks=0
R=PolynomialRing(QQ,'x'); x=R.gen()
assert (x*x+5).is_irreducible(); checks+=1
K=QuadraticField(-5,'s'); s=K.gen()
assert (K['x'].gen()+s)*(K['x'].gen()-s)==K['x'].gen()**2+5; checks+=1
# Cubic cover z=x³−3x: branch points−2,2,∞ with cycles2,2,3.
P=PolynomialRing(QQ,'x,z'); x,z=P.gens(); f=x**3-3*x-z
assert f.discriminant(x)==27*(4-z*z); checks+=1
assert (x**3-3*x).subs(x=1)==-2 and (x**3-3*x).subs(x=-1)==2; checks+=1
G=SymmetricGroup(3); a=G('(1,2)'); b=G('(2,3)'); c=(a*b)**-1
assert a*b*c==G.one(); checks+=1
assert PermutationGroup([a,b,c]).is_transitive(); checks+=1
assert PermutationGroup([a,b,c]).order()==6; checks+=1
assert sorted([a.order(),b.order(),c.order()])==[2,2,3]; checks+=1
assert (1+1+2)==2*3-2; checks+=1 # Riemann–Hurwitz, source genus0
# Same individual cyclic subgroups do not specify oriented permutations.
H=SymmetricGroup(5); h=H('(1,2,3,4,5)')
assert PermutationGroup([h])==PermutationGroup([h**2]); checks+=1
assert h!=h**2; checks+=1
# Local products must agree with the punctured sphere relation.
assert a*b!=G.one(); checks+=1
print(f'monodromy: {checks} exact checks passed')
