"""Klein I, printed p.108, i:galois-theory: affine permutations mod p.

Independent finite checks for p=2,3,5,7,11,13. Expected orders p(p-1)
and p are the printed ones. Indices 0,...,p-1 replace 1,...,p, with p=0.
Check composition, inverses, and the normal cyclic translation subgroup.
This does not prove the prime-degree solvability criterion or classify
all solvable primitive groups.
No numerical approximations or optional GAP packages are used.
"""
from sage.all import ZZ, inverse_mod

checks = 0
for pp in (2, 3, 5, 7, 11, 13):
    p = ZZ(pp)
    pairs = [(a, b) for a in range(1, pp) for b in range(pp)]
    def affine(a, b):
        return tuple((ZZ(a)*v + b) % p for v in range(pp))
    maps = {ab: affine(*ab) for ab in pairs}
    elements = set(maps.values())
    ident = tuple(ZZ(v) for v in range(pp))
    def compose(f, g):
        return tuple(f[int(g[v])] for v in range(pp))
    assert len(elements) == pp*(pp-1)
    checks += 1
    assert all(set(f) == set(ident) for f in elements)
    checks += 1
    assert all(compose(maps[a,b], maps[c,d]) ==
               affine((a*c) % p, (a*d+b) % p)
               for a,b in pairs for c,d in pairs)
    checks += 1
    assert all(compose(maps[a,b], affine(inverse_mod(a,p),
                                        -inverse_mod(a,p)*b)) == ident
               for a,b in pairs)
    checks += 1
    translations = {affine(1,b) for b in range(pp)}
    assert len(translations) == pp and {
        affine(1, k) for k in range(pp)} == translations
    checks += 1
    assert all(compose(compose(maps[a,b], affine(1,c)),
                       affine(inverse_mod(a,p),-inverse_mod(a,p)*b))
               == affine(1,a*c) for a,b in pairs for c in range(pp))
    checks += 1
print(f"ok proof_i02_affine: {checks} checks")
