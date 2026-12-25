"""I pp.354–358: functional checks of the book's fixed small examples.
The norm arguments here are specific to the indicated quadratic ring.
"""
from sage.all import QQ, ZZ, QQbar, PolynomialRing, QuadraticField, CyclotomicField, prod
checks=0
r=QQbar(2).sqrt(); s=QQbar(-5).sqrt(); i=QQbar(-1).sqrt()
a=(1+s)/r; b=(1-s)/r
P=PolynomialRing(QQ,'T'); T=P.gen()
assert a+b==r and a*b==3; checks+=1
for q in [a,b]:
    assert P(q.minpoly())==T**4+4*T*T+9; checks+=1
    assert q.is_integral(); checks+=1
c=(1+s)/(1+i); d=(1-s)/(1-i)
assert c*d==3; checks+=1
assert c.is_integral() and d.is_integral(); checks+=1
assert (1+i)*(1-i)==2; checks+=1
omega=(1+i)/r
assert omega**8==1 and omega**4==-1; checks+=1
assert r*omega==1+i; checks+=1
# Norm bounds for irreducibility of 2 and 3 in Z[sqrt(-5)].
# A nonunit factor would have norm2 or3, respectively; b²≤N/5 forces b0.
for n in [2,3]:
    assert n<5 and not ZZ(n).is_square(); checks+=1
assert {k*k%5 for k in range(5)}=={0,1,4}; checks+=1
K=QuadraticField(-5,'s'); sk=K.gen(); O=K.ring_of_integers()
assert O.basis()==[K(1),sk]; checks+=1
I=K.ideal(2,1+sk); J=K.ideal(3,1+sk); Jb=K.ideal(3,1-sk)
assert I.norm()==2 and J.norm()==Jb.norm()==3; checks+=1
assert I**2==K.ideal(2); checks+=1
assert J*Jb==K.ideal(3); checks+=1
assert I*J==K.ideal(1+sk); checks+=1
assert I*Jb==K.ideal(1-sk); checks+=1
assert K.ideal(2).intersection(K.ideal(3))==K.ideal(6); checks+=1
assert I.intersection(I)==I and I*I!=I; checks+=1
assert not ((1+sk)/2).is_integral() and not ((1+sk)/3).is_integral(); checks+=1
# The polynomial identity in the Fermat paragraph, not a proof of FLT.
for n in [3,4,5]:
    C=CyclotomicField(n); e=C.gen(); Q=PolynomialRing(C,'x,y'); x,y=Q.gens()
    assert prod(x+e**j*y for j in range(n))==x**n-(-y)**n; checks+=1
# Counterexample to interpreting primitive-element equivalence classes as fields.
assert r.minpoly().degree()==2 and (-r).minpoly().degree()==2
assert (r-r).minpoly().degree()==1; checks+=1
print(f'integral examples: {checks} exact checks passed')
