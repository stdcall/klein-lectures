import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination

/-! Том II, глава 1, § 2, формулы (3) и (3′).
Порядок индексов во втором произведении именно 13, 42.
Достаточность уравнения проверяется на карте p₁₂ ≠ 0. -/

namespace KleinLectures.Grassmann

theorem relation {R : Type*} [CommRing R] (a b c d u v w z : R) :
    (a*v - b*u) * (c*z - d*w) +
    (a*w - c*u) * (d*v - b*z) +
    (a*z - d*u) * (b*w - c*v) = 0 := by
  ring

/-- На карте p₁₂ ≠ 0 можно выбрать первые две колонки
    равными (1, 0) и (0, p₁₂). Остальные определяются минорами. -/
theorem chart {K : Type*} [Field K]
    (p12 p34 p13 p42 p14 p23 : K) (hn : p12 ≠ 0) :
    p12*p34 + p13*p42 + p14*p23 = 0 ↔
      ∃ a b c d u v w z : K,
        a*v - b*u = p12 ∧ c*z - d*w = p34 ∧
        a*w - c*u = p13 ∧ d*v - b*z = p42 ∧
        a*z - d*u = p14 ∧ b*w - c*v = p23 := by
  constructor
  · intro h
    refine ⟨1, 0, -p23 / p12, p42 / p12, 0, p12, p13, p14, ?_⟩
    refine ⟨by ring, ?_, by ring, ?_, by ring, ?_⟩
    · field_simp
      linear_combination -h
    · field_simp
      ring
    · field_simp
      ring
  · rintro ⟨a, b, c, d, u, v, w, z, rfl, rfl, rfl, rfl, rfl, rfl⟩
    exact relation a b c d u v w z

/-- Том II, глава 1, § 2. Каждая пара столбцов входит в сумму один раз.
    При добавлении столбца k к определителю прибавляется сумма по i < k. -/
theorem pairing {R : Type*} [CommRing R] (n : ℕ) (u v x y : ℕ → R) :
    (∑ k ∈ Finset.range n, ∑ i ∈ Finset.range k,
      (x i * y k - y i * x k) * (u i * v k - v i * u k)) =
    (∑ i ∈ Finset.range n, u i * x i) * (∑ i ∈ Finset.range n, v i * y i) -
    (∑ i ∈ Finset.range n, v i * x i) * (∑ i ∈ Finset.range n, u i * y i) := by
  induction n with
  | zero => simp
  | succ k ih =>
    have term (i : ℕ) :
        (x i * y k - y i * x k) * (u i * v k - v i * u k) =
        (u i * x i) * (v k * y k) + (v i * y i) * (u k * x k) -
        (v i * x i) * (u k * y k) - (u i * y i) * (v k * x k) := by
      ring
    simp only [Finset.sum_range_succ, ih]
    simp only [term, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.sum_mul]
    ring

end KleinLectures.Grassmann

#print axioms KleinLectures.Grassmann.relation
#print axioms KleinLectures.Grassmann.chart
#print axioms KleinLectures.Grassmann.pairing
