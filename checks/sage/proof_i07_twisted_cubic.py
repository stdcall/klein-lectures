"""I pp.365–366: fixed twisted cubic, its three quadratic generators.
Tests equality of the ideals in the given example.
"""
from sage.all import QQ, PolynomialRing
checks=0
R=PolynomialRing(QQ,'x0,x1,x2,x3'); x0,x1,x2,x3=R.gens()
q=[x0*x2-x1*x1,x0*x3-x1*x2,x1*x3-x2*x2]
I=R.ideal(q)
assert I.dimension()==2; checks+=1
assert I.hilbert_polynomial().leading_coefficient()==3; checks+=1
S=PolynomialRing(QQ,'s,t'); s,t=S.gens()
param=[s**3,s*s*t,s*t*t,t**3]
assert all(f(*param)==0 for f in q); checks+=1
# Two quadrics containing C meet in C plus a line, not in C alone.
J=R.ideal(q[:2]); line=R.ideal([x0,x1])
assert J.hilbert_polynomial().leading_coefficient()==4; checks+=1
assert J.radical()==I.intersection(line); checks+=1
assert not q[2] in J; checks+=1
# General three minors with two independent linear syzygies.
assert x2*q[0]-x1*q[1]+x0*q[2]==0; checks+=1
assert x3*q[0]-x2*q[1]+x1*q[2]==0; checks+=1
# Parameterization kernel via fixed elimination verifies the whole ideal,
# rather than only testing that the displayed generators vanish.
T=PolynomialRing(QQ,'s,t,x0,x1,x2,x3',order='lex')
a,b,c,d,e,f=T.gens()
kernel=T.ideal([c-a**3,d-a*a*b,e-a*b*b,f-b**3]).elimination_ideal([a,b])
assert kernel==T.ideal([c*e-d*d,c*f-d*e,d*f-e*e]); checks+=1
# A degenerate choice of linear forms need not define a twisted cubic.
assert R.ideal([x0*x2-x1*x1,0,0]).dimension()==3; checks+=1
print(f'twisted cubic: {checks} exact checks passed')
