"""Т. II, гл. 3, E, § 6. Вариация обратной метрики и дивергенция (46)–(50).

В одной точке B=g⁻¹, C[k]=∂ₖg, T и S[k]=∂ₖT произвольны симметричны.
Используются dB=−B(dg)B и d log √det g = tr(B dg)/2 (det g>0).
Ковариантную производную и результат интегрирования по частям сравниваем
как полиномы по всем независимым компонентам в каждой из размерностей 1–4.
"""
from itertools import product, combinations_with_replacement
from sage.all import QQ, PolynomialRing, matrix, vector


def verify(n):
    I = range(n)
    pairs = list(combinations_with_replacement(I,2))
    names = [f"{tag}{i}{j}" for tag in
             ["b", "t"]+[f"{s}{k}" for s in "cs" for k in I] for i,j in pairs]
    names += [f"v{i}" for i in I] + [f"p{i}{j}" for i,j in product(I,repeat=2)]
    R = PolynomialRing(QQ, names)
    X = R.gens_dict()

    def sym(tag):
        return matrix(R,n,lambda i,j: X[f"{tag}{min(i,j)}{max(i,j)}"])

    B,T = sym("b"), sym("t")
    C,S = [[sym(f"{tag}{k}") for k in I] for tag in "cs"]
    dB = [-B*c*B for c in C]
    rate = [(B*c).trace()*QQ(1)/2 for c in C]
    v = vector(R,[X[f"v{i}"] for i in I])
    P = matrix(R,n,lambda i,j: X[f"p{i}{j}"])

    # x'=x−v. Перенос аргумента даёт +vᵏ∂ₖB. Член при dv после
    # свёртки равен −2(TB)ᵣₖ ∂ₖvʳ. На границе v обращается в нуль.
    variation = sum(v[k]*dB[k] for k in I) - P*B-B*P.transpose()
    contraction = (T*variation).trace()
    assert contraction == sum(v[k]*(T*dB[k]).trace() for k in I) - 2*sum(
        (T*B)[r,k]*P[r,k] for r,k in product(I,repeat=2))

    def gamma(s,k,r):
        return sum(B[s,l]*(C[k][l,r]+C[r][l,k]-C[l][k,r]) for l in I)*QQ(1)/2

    gam = {(s,k,r):gamma(s,k,r) for s,k,r in product(I,repeat=3)}
    for r in I:
        parts = sum((S[k]*B + T*dB[k] + rate[k]*(T*B))[r,k] for k in I)
        parts += (T*dB[r]).trace()*QQ(1)/2
        covariant = sum(B[i,k]*(S[k][i,r] - sum(
            gam[s,k,i]*T[s,r] + gam[s,k,r]*T[i,s] for s in I))
            for i,k in product(I,repeat=2))
        assert parts == covariant


for n in range(1,5):
    verify(n)
print("Дивергенция. Свёртка вариации и все десять компонент в размерностях 1–4.")
