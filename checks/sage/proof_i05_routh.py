"""I pp.234–236: partial Legendre transform and cyclic reduction.
Exact rational identities for one retained and one transformed velocity.
A positive definite 3-coordinate example refutes the printed condition
(no mixed visible-velocity/momentum terms in T after elimination).
It does not refute Routh reduction with its actual hypotheses.
"""
from sage.all import SR, var
a,b,c,U,v,w,pi=var("a b c U v w pi"); L=a*v*v+2*b*v*w+c*w*w-U; W=(pi-2*b*v)/(2*c); R=(L-pi*w).subs(w=W); checks=0
assert (R.derivative(pi)+W).simplify_full()==0; checks+=1
assert (R.derivative(v)-L.derivative(v).subs(w=W)).simplify_full()==0; checks+=1
for x in [a,b,c,U]:
 assert (R.derivative(x)-L.derivative(x).subs(w=W)).simplify_full()==0; checks+=1
assert (R.subs(b=0)-(a*v*v-pi*pi/(4*c)-U)).simplify_full()==0; checks+=1
# T positive definite: v1²+v2²+(w+q1*v2)², cyclic coordinate absent.
q1,q2,v1,v2=var("q1 q2 v1 v2"); T=v1*v1+v2*v2+(w+q1*v2)**2; W=pi/2-q1*v2
assert (T.derivative(w).subs(w=W)-pi).simplify_full()==0; checks+=1
Te=T.subs(w=W).simplify_full(); Re=(T-pi*w).subs(w=W).simplify_full()
assert (Te-(v1*v1+v2*v2+pi*pi/4)).simplify_full()==0; checks+=1
printed=v1*v1+v2*v2-pi*pi/4
assert (Re-printed-pi*q1*v2).simplify_full()==0; checks+=1
assert Re != printed; checks+=1
assert (Re.derivative(v2).derivative(q1)-Re.derivative(v1).derivative(q2)).simplify_full()==pi; checks+=1
print(f"ok proof_i05_routh: {checks} checks")
