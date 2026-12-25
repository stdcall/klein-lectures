import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.Ring

/-! Том I, гл. V. Если T = vᵀAv и A симметрична, то p = 2Av.
Из последнего столбца вычитаем линейную комбинацию первых с
коэффициентами 2v. Для самого тождества достаточно равенства p = 2Av. -/

namespace KleinLectures.Hamilton
open Matrix
variable {R ι : Type*} [CommRing R] [Fintype ι] [DecidableEq ι]

theorem bordered (A : Matrix ι ι R) (v p : ι → R)
    (hp : p = (2 : R) • (A *ᵥ v)) :
    (fromBlocks A (of fun i (_ : Fin 1) => p i)
      (of fun (_ : Fin 1) i => p i) (0 : Matrix (Fin 1) (Fin 1) R)).det =
      -(4 : R) * A.det * (v ⬝ᵥ (A *ᵥ v)) := by
  let B : Matrix ι (Fin 1) R := of fun i _ => p i
  let C : Matrix (Fin 1) ι R := of fun _ i => p i
  let D : Matrix (Fin 1) (Fin 1) R := 0
  let X : Matrix ι (Fin 1) R := of fun i _ => -(2 : R) * v i
  let U := fromBlocks (1 : Matrix ι ι R) X (0 : Matrix (Fin 1) ι R)
    (1 : Matrix (Fin 1) (Fin 1) R)
  have hU : U.det = 1 := by simp [U, det_fromBlocks_zero₂₁]
  have hB : A * X + B = 0 := by
    ext i j
    simp only [Matrix.add_apply, mul_apply, X, B, of_apply, Matrix.zero_apply, hp, Pi.smul_apply,
      smul_eq_mul, mulVec, dotProduct]
    rw [Finset.mul_sum, ← Finset.sum_add_distrib]
    apply Finset.sum_eq_zero
    intro k _
    ring
  have hC : (C * X).det = -(4 : R) * (v ⬝ᵥ (A *ᵥ v)) := by
    rw [det_fin_one]
    simp only [mul_apply, C, X, of_apply, hp, Pi.smul_apply, smul_eq_mul]
    change _ = -(4 : R) * ∑ i, v i * (A *ᵥ v) i
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro k _
    ring
  change (fromBlocks A B C D).det = _
  rw [← mul_one (fromBlocks A B C D).det, ← hU, ← det_mul]
  simp only [U, fromBlocks_multiply, D, Matrix.mul_one, Matrix.mul_zero,
    add_zero, hB, det_fromBlocks_zero₁₂, hC]
  ring

end KleinLectures.Hamilton

#print axioms KleinLectures.Hamilton.bordered
