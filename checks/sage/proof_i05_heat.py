"""I pp.238–240: ideal-gas forms, monocyclic model and mixing.
Assumptions cv>0,R=cp-cv>0,v>0,theta>0, pi!=0; the log derivative
calculation is on each sign branch of pi. Exact symbolic identities and
checked counterexamples; no microscopic derivation of the second law.
"""
from sage.all import var, log, QQ, SR
cv,R,v,t,pi=var("cv R v t pi"); E=cv*t; S=cv*log(t)+R*log(v); p=R*t/v; checks=0
assert (t*S.derivative(t)-cv).simplify_full()==0; checks+=1
assert (t*S.derivative(v)-p).simplify_full()==0; checks+=1
assert p.derivative(t)==R/v and cv.derivative(v)==0; checks+=1
assert (p/t).derivative(t)==0 and (cv/t).derivative(v)==0; checks+=1
Em=cv*pi*pi*v**(-R/cv); tm=pi*pi*v**(-R/cv); pm=-Em.derivative(v)
assert (pm*v-R*tm).simplify_full()==0; checks+=1
assert (Em-cv*tm).simplify_full()==0; checks+=1
assert (Em.derivative(pi)-tm*2*cv/pi).simplify_full()==0; checks+=1
assert (Em.derivative(v)+pm).simplify_full()==0; checks+=1
# Opposite cyclic rotation pi=-1, v=1 gives theta1 and entropy0.
assert log(abs(-1))==0 and log(SR(-1))!=0; checks+=1
x,y=var("x y")
assert ((x+y)**2/4-x*y-(x-y)**2/4).expand()==0; checks+=1
assert (cv*(x+y)-2*cv*(x+y)/2).expand()==0; checks+=1
# A non-isolated gas cooled at fixed volume from theta2 to1 loses entropy.
assert log(QQ(1)/2)<0; checks+=1
# Reversible adiabatic branch theta=v^(-R/cv) has dS/dv=0.
assert ((cv/t)*(-R/cv)*t/v+R/v).simplify_full()==0; checks+=1
# Isolated ideal-gas free expansion: Q0 but deltaS=R log2>0.
assert log(SR(2))>0; checks+=1
print(f"ok proof_i05_heat: {checks} checks")
