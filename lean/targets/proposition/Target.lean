import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Data.Int.Interval

open PowerSeries
open scoped BigOperators

-- The two terms of degree minus one cancel before taking coefficients.
noncomputable def a363184BilateralTerm (A : PowerSeries ℤ) (j : ℤ) : PowerSeries ℤ :=
  if j = 0 then
    4 * A
  else if j = -1 then
    0
  else if 0 < j then
    let m := j.toNat - 1
    (-1) ^ (m + 1) * X ^ (m + 1) * (4 * A + X ^ (2 * m + 1)) ^ (m + 2)
  else
    let m := (-j - 2).toNat
    (-1) ^ (m + 2) * X ^ (2 * m ^ 2 + 6 * m + 3) *
      invOfUnit (1 + 4 * A * X ^ (2 * m + 5)) 1 ^ (m + 1)

def wishpool_target_prop : Prop :=
  ∀ A : PowerSeries ℤ, constantCoeff A = 1 →
    (∀ N : ℕ, coeff N (4 : PowerSeries ℤ) =
      coeff N (∑ j ∈ Finset.Icc (-(N : ℤ) - 2) N, a363184BilateralTerm A j)) →
    ∀ n : ℕ, 1 ≤ n →
      (coeff n A % 4 = 2 ↔ ∃ k : ℕ, 0 < k ∧ n = 2 * k ^ 2) ∧
      (coeff n A % 4 = 0 ↔ ¬ ∃ k : ℕ, 0 < k ∧ n = 2 * k ^ 2)
