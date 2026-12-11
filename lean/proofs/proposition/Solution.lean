-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Bilateral.BilateralQuarterDoubleShiftThetaModFour

open PowerSeries
open scoped BigOperators
open D5.S1.Recurrence.Bilateral.BilateralQuarterDoubleShiftThetaModFour

theorem wishpool_solution : wishpool_target_prop := by
  intro A h0 hA
  change (∀ N : ℕ, coeff N (4 : PowerSeries ℤ) =
    coeff N (∑ j ∈ Finset.Icc (-(N : ℤ) - 2) N, bilateralTerm A j)) at hA
  have hgen : A = generatingSeries := generating_unique A h0 hA
  subst A
  intro n hn
  simpa only [generatingSeries, coeff_mk] using hanna_conjecture n hn
