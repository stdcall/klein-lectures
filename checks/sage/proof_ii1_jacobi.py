"""II.1, A, §5, (14): fraction-free Jacobi square completion.

Generic symmetric matrices of orders 1--4 over exact rational function
fields; all leading principal minors are assumed nonzero. The linear
form y_j replaces the last column of the leading j-minor by (Ax)[:j].
The printed extra a11 in the third denominator is explicitly refuted.
No assertion about a zero leading pivot without a change of basis.
"""
from sage.all import PolynomialRing, QQ, matrix, diagonal_matrix, vector

checks = 0
for n in range(1, 5):
    R = PolynomialRing(QQ, names=[f'a{i}{j}' for i in range(n) for j in range(i, n)])
    a = dict(zip(((i, j) for i in range(n) for j in range(i, n)), R.gens()))
    A = matrix(R, n, lambda i, j: a[min(i, j), max(i, j)])
    F = R.fraction_field()
    D = [R.one()]+[A[:j, :j].det() for j in range(1, n+1)]
    # Row j of Y gives coefficients of y_(j+1) as a linear form in x.
    Y = matrix(R, n, n)
    for j in range(1, n+1):
        for k in range(n):
            M = matrix(R, A[:j, :j])
            M.set_column(j-1, A[:j, k].column(0))
            Y[j-1, k] = M.det()
    W = diagonal_matrix(F, [1/(D[j-1]*D[j]) for j in range(1, n+1)])
    assert Y.transpose()*W*Y == A
    checks += 1
    if n == 3:
        bad = matrix(F, W)
        bad[2, 2] /= A[0, 0]
        assert Y.transpose()*bad*Y != A
        checks += 1

N = diagonal_matrix(QQ, [-1, -1, -1])
D = [QQ.one()]+[N[:j, :j].det() for j in range(1, 4)]
assert [1/(D[j-1]*D[j]) for j in range(1, 4)] == [-1, -1, -1]
assert 1/(N[0, 0]*D[2]*D[3]) == 1
checks += 2
print(f'ok proof_ii1_jacobi: {checks} checks')
