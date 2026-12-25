import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

/-! Том II, глава 1, B, § 4. Аксиальный вектор.
Векторы — столбцы. У несобственной ортогональной матрицы
появляется дополнительный множитель det A = -1. -/

namespace KleinLectures.Vectors

open Matrix

variable {R : Type*} [CommRing R]

def cross (x y : Fin 3 → R) : Fin 3 → R :=
  ![x 1 * y 2 - x 2 * y 1, x 2 * y 0 - x 0 * y 2, x 0 * y 1 - x 1 * y 0]

local infixl:75 " ⨯₃ " => cross

theorem cofactors (A : Matrix (Fin 3) (Fin 3) R) (u v : Fin 3 → R) :
    Aᵀ *ᵥ ((A *ᵥ u) ⨯₃ (A *ᵥ v)) = A.det • (u ⨯₃ v) := by
  ext i
  fin_cases i <;>
    simp [mulVec, dotProduct, Fin.sum_univ_succ, cross, det_fin_three] <;> ring

theorem axial (A : Matrix (Fin 3) (Fin 3) R) (h : A * Aᵀ = 1)
    (u v : Fin 3 → R) :
    (A *ᵥ u) ⨯₃ (A *ᵥ v) = A.det • (A *ᵥ (u ⨯₃ v)) := by
  have e := congrArg (fun w => A *ᵥ w) (cofactors A u v)
  simpa only [mulVec_mulVec, h, one_mulVec, mulVec_smul] using e

end KleinLectures.Vectors

#print axioms KleinLectures.Vectors.cofactors
#print axioms KleinLectures.Vectors.axial
