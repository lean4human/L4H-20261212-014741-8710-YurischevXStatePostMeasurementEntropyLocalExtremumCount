import Mathlib

def wishpool_target_prop : Prop :=
  ∀ p1 p2 p3 p4 p5 : ℝ,
    let w := (|p3 + p4| + |p3 - p4|) / 4
    let r1 := fun x : ℝ => (p1 + p5 * x) ^ 2 + 4 * w ^ 2 * (1 - x ^ 2)
    let r2 := fun x : ℝ => (p1 - p5 * x) ^ 2 + 4 * w ^ 2 * (1 - x ^ 2)
    let q1 := fun x : ℝ => (1 + p2 * x + Real.sqrt (r1 x)) / 4
    let q2 := fun x : ℝ => (1 + p2 * x - Real.sqrt (r1 x)) / 4
    let q3 := fun x : ℝ => (1 - p2 * x + Real.sqrt (r2 x)) / 4
    let q4 := fun x : ℝ => (1 - p2 * x - Real.sqrt (r2 x)) / 4
    let h4 := fun a b c d : ℝ =>
      (Real.negMulLog a + Real.negMulLog b + Real.negMulLog c + Real.negMulLog d) / Real.log 2
    let f2 := fun x : ℝ => h4 (q1 x) (q2 x) (q3 x) (q4 x)
    let interior := Set.Ioo (0 : ℝ) 1
    let isInteriorExtremum := fun x : ℝ =>
      x ∈ interior ∧
        ∃ ε : ℝ, 0 < ε ∧
          ((∀ y ∈ interior, |y - x| < ε → f2 x ≤ f2 y) ∨
           (∀ y ∈ interior, |y - x| < ε → f2 y ≤ f2 x))
    (∀ x ∈ Set.Icc (0 : ℝ) 1,
      0 ≤ q1 x ∧ 0 ≤ q2 x ∧ 0 ≤ q3 x ∧ 0 ≤ q4 x) →
    ∀ x y : ℝ, isInteriorExtremum x → isInteriorExtremum y → x = y
