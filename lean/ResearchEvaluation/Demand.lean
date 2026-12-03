module

public import Mathlib

/-!
# Does cheaper research buy more of it?

The setting. A usable result costs `c`. Those who pay for research buy `A * c ^ (-ε)` results.
When the cost of a result falls by one percent, the number bought rises by about `ε` percent. The
number `ε` is the elasticity of demand. Spending is the cost times the number bought.

The results. When a result gets cheaper, spending on research falls if `ε < 1`, stays where it
was if `ε = 1`, and rises if `ε > 1`. If people's time is the whole cost of a result, the same
holds for the hours of human work. The two cases in `Bottleneck.lean`, a funder that keeps its
budget and one that keeps its number of results, are `ε = 1` and `ε = 0`.
-/

@[expose] public section

namespace ResearchEvaluation

/-- The number of results bought when each costs `c`, with demand scale `A` and elasticity `ε`. -/
noncomputable def resultsDemanded (A ε c : ℝ) : ℝ := A * c ^ (-ε)

/-- Spending on research when a result costs `c`. -/
noncomputable def spending (A ε c : ℝ) : ℝ := c * resultsDemanded A ε c

/-- Spending is `A * c ^ (1 - ε)`. -/
theorem spending_eq {A ε c : ℝ} (hc : 0 < c) : spending A ε c = A * c ^ (1 - ε) := by
  unfold spending resultsDemanded
  rw [Real.rpow_sub hc, Real.rpow_one, Real.rpow_neg hc.le]
  ring

/-- With `ε = 0` the number of results bought does not depend on what a result costs. -/
theorem resultsDemanded_fixed (A c : ℝ) : resultsDemanded A 0 c = A := by
  simp [resultsDemanded]

/-- **Demand that responds weakly.** With `ε < 1`, a cheaper result means less is spent. -/
theorem spending_falls {A ε c c' : ℝ} (hA : 0 < A) (hc' : 0 < c') (hcc : c' < c) (hε : ε < 1) :
    spending A ε c' < spending A ε c := by
  rw [spending_eq hc', spending_eq (hc'.trans hcc)]
  exact mul_lt_mul_of_pos_left (Real.rpow_lt_rpow hc'.le hcc (by linarith)) hA

/-- **The budget is kept.** With `ε = 1`, spending does not depend on what a result costs. -/
theorem spending_kept {A c c' : ℝ} (hc : 0 < c) (hc' : 0 < c') :
    spending A 1 c' = spending A 1 c := by
  rw [spending_eq hc', spending_eq hc]
  simp

/-- **Demand that responds strongly.** With `ε > 1`, a cheaper result means more is spent. -/
theorem spending_rises {A ε c c' : ℝ} (hA : 0 < A) (hc' : 0 < c') (hcc : c' < c) (hε : 1 < ε) :
    spending A ε c < spending A ε c' := by
  rw [spending_eq hc', spending_eq (hc'.trans hcc)]
  exact mul_lt_mul_of_pos_left (Real.rpow_lt_rpow_of_neg hc' hcc (by linarith)) hA

/-- **One number decides.** When a result gets cheaper, more is spent on research exactly when the
elasticity is above 1. -/
theorem spending_rises_iff {A ε c c' : ℝ} (hA : 0 < A) (hc' : 0 < c') (hcc : c' < c) :
    spending A ε c < spending A ε c' ↔ 1 < ε := by
  constructor
  · intro h
    by_contra hne
    rcases lt_or_eq_of_le (not_lt.mp hne) with hlt | heq
    · exact absurd h (not_lt.mpr (spending_falls hA hc' hcc hlt).le)
    · subst heq
      rw [spending_kept (hc'.trans hcc) hc'] at h
      exact lt_irrefl _ h
  · exact spending_rises hA hc' hcc

/-- **A credit paid only above a base.** Suppose a result gets cheaper at the margin (`c' < c`),
and the buyer's own outlay stays the same once a positive amount `x` is added to the spending at
the new cost. Here `x` stands for the part of the outlay that a credit paid only above a base does
not lower. Then spending at the new cost is below spending at the old one, and in this model that
means buying responds less than in proportion (`ε < 1`). -/
theorem below_proportional_of_outlay_kept_above_base {A ε c c' x : ℝ} (hA : 0 < A) (hc' : 0 < c')
    (hcc : c' < c) (hx : 0 < x) (hkept : spending A ε c' + x = spending A ε c) : ε < 1 := by
  by_contra hε
  rcases eq_or_lt_of_le (not_lt.mp hε) with h1 | h1
  · have hk : spending A 1 c' = spending A 1 c := spending_kept (hc'.trans hcc) hc'
    rw [← h1] at hkept
    linarith
  · have hr := spending_rises hA hc' hcc h1
    linarith

/-- Hours of human work, when each result takes `h` hours at wage `w` and that is its whole
cost. -/
noncomputable def humanHoursDemanded (A ε w h : ℝ) : ℝ := h * resultsDemanded A ε (w * h)

/-- Those hours are the spending divided by the wage. -/
theorem humanHoursDemanded_eq {A ε w h : ℝ} (hw : 0 < w) :
    humanHoursDemanded A ε w h = spending A ε (w * h) / w := by
  unfold humanHoursDemanded spending
  field_simp

/-- **Hours of human work.** Suppose people's time is the whole cost of a result, and a result
comes to need fewer hours (`h' < h`). Then the hours of human work rise exactly when the
elasticity is above 1. -/
theorem humanHours_rise_iff {A ε w h h' : ℝ} (hA : 0 < A) (hw : 0 < w) (hh' : 0 < h')
    (hhh : h' < h) : humanHoursDemanded A ε w h < humanHoursDemanded A ε w h' ↔ 1 < ε := by
  rw [humanHoursDemanded_eq hw, humanHoursDemanded_eq hw, div_lt_div_iff_of_pos_right hw]
  exact spending_rises_iff hA (mul_pos hw hh') (mul_lt_mul_of_pos_left hhh hw)

/-- **Hours are kept when the budget is kept.** With `ε = 1` the hours of human work do not depend
on how many hours a result needs. -/
theorem humanHours_kept {A w h h' : ℝ} (hw : 0 < w) (hh : 0 < h) (hh' : 0 < h') :
    humanHoursDemanded A 1 w h' = humanHoursDemanded A 1 w h := by
  rw [humanHoursDemanded_eq hw, humanHoursDemanded_eq hw,
    spending_kept (mul_pos hw hh) (mul_pos hw hh')]

/-- **Hours fall when demand responds weakly.** With `ε < 1`, a result that needs fewer hours
means fewer hours of human work in all. -/
theorem humanHours_fall {A ε w h h' : ℝ} (hA : 0 < A) (hw : 0 < w) (hh' : 0 < h') (hhh : h' < h)
    (hε : ε < 1) : humanHoursDemanded A ε w h' < humanHoursDemanded A ε w h := by
  rw [humanHoursDemanded_eq hw, humanHoursDemanded_eq hw, div_lt_div_iff_of_pos_right hw]
  exact spending_falls hA (mul_pos hw hh') (mul_lt_mul_of_pos_left hhh hw) hε

/-! ## When machines are part of the cost

Above, people's time was the whole cost of a result. Once a machine does part of the work, a
result's cost `c` is people's time plus the machine's cost, and the two can move separately. -/

/-- Hours of human work when a result takes `h` hours of a person's time and costs `c` in all,
people and machines together. -/
noncomputable def hoursAtCost (A ε h c : ℝ) : ℝ := h * resultsDemanded A ε c

/-- **Hours of human work, in general.** Let the human time per result go from `h` to `h'` and the
whole cost of a result from `c` to `c'`. The hours of human work rise exactly when the number of
results bought grows by a larger factor than the time per result shrinks, which is when
`h / h' < (c / c') ^ ε`. -/
theorem hoursAtCost_rise_iff {A ε h h' c c' : ℝ} (hA : 0 < A) (hh' : 0 < h') (hc : 0 < c)
    (hc' : 0 < c') : hoursAtCost A ε h c < hoursAtCost A ε h' c' ↔ h / h' < (c / c') ^ ε := by
  unfold hoursAtCost resultsDemanded
  have hx : 0 < c ^ ε := Real.rpow_pos_of_pos hc ε
  have hy : 0 < c' ^ ε := Real.rpow_pos_of_pos hc' ε
  have e1 : h * (A * c ^ (-ε)) = (h * A) / c ^ ε := by rw [Real.rpow_neg hc.le]; field_simp
  have e2 : h' * (A * c' ^ (-ε)) = (h' * A) / c' ^ ε := by rw [Real.rpow_neg hc'.le]; field_simp
  have e3 : h * A * c' ^ ε = (h * c' ^ ε) * A := by ring
  have e4 : h' * A * c ^ ε = (c ^ ε * h') * A := by ring
  rw [e1, e2, div_lt_div_iff₀ hx hy, Real.div_rpow hc.le hc'.le, div_lt_div_iff₀ hh' hy, e3, e4,
    mul_lt_mul_iff_of_pos_right hA]

/-- **Cheaper machines, same human time.** If each result still takes the same human time and the
whole cost of a result falls, the hours of human work rise, for every positive elasticity. -/
theorem hoursAtCost_rise_of_cheaper {A ε h c c' : ℝ} (hA : 0 < A) (hh : 0 < h) (hc' : 0 < c')
    (hcc : c' < c) (hε : 0 < ε) : hoursAtCost A ε h c < hoursAtCost A ε h c' := by
  rw [hoursAtCost_rise_iff hA hh (hc'.trans hcc) hc', div_self hh.ne']
  exact Real.one_lt_rpow ((one_lt_div hc').mpr hcc) hε

/-- **What people are paid.** At wage `w`, the pay for the hours of human work is the spending on
results times the share of a result's cost that is people's time, `w * h / c`. -/
theorem pay_eq_share_mul_spending {A ε w h c : ℝ} (hc : 0 < c) :
    w * hoursAtCost A ε h c = (w * h / c) * spending A ε c := by
  unfold hoursAtCost spending
  field_simp

/-- **When people's total pay cannot rise.** Suppose a result gets cheaper (`c' ≤ c`), buying
responds no more than in proportion (`ε ≤ 1`), and the share of a result's cost that is people's
time does not rise. Then the total pay for human work does not rise. -/
theorem pay_not_rise {A ε w h h' c c' : ℝ} (hA : 0 ≤ A) (hw : 0 ≤ w) (hh : 0 ≤ h) (hc' : 0 < c')
    (hcc : c' ≤ c) (hε : ε ≤ 1) (hshare : w * h' / c' ≤ w * h / c) :
    w * hoursAtCost A ε h' c' ≤ w * hoursAtCost A ε h c := by
  have hc : 0 < c := hc'.trans_le hcc
  rw [pay_eq_share_mul_spending hc', pay_eq_share_mul_spending hc, spending_eq hc', spending_eq hc]
  have hs : A * c' ^ (1 - ε) ≤ A * c ^ (1 - ε) :=
    mul_le_mul_of_nonneg_left (Real.rpow_le_rpow hc'.le hcc (by linarith)) hA
  exact mul_le_mul hshare hs (mul_nonneg hA (Real.rpow_nonneg hc'.le _))
    (div_nonneg (mul_nonneg hw hh) hc.le)

/-- **Where people's time is the whole cost today.** Suppose people's time is the whole cost of a
result before (`c = w * h`). Afterwards a result costs no more than before, and at least as much
as the people's time in it (`w * h' ≤ c'`). The share of its cost that is people's time then
cannot have risen, so if buying responds no more than in proportion (`ε ≤ 1`), the total pay for
human work does not rise. -/
theorem pay_not_rise_from_full_share {A ε w h h' c' : ℝ} (hA : 0 ≤ A) (hw : 0 < w) (hh : 0 < h)
    (hc' : 0 < c') (hcc : c' ≤ w * h) (hε : ε ≤ 1) (hpeople : w * h' ≤ c') :
    w * hoursAtCost A ε h' c' ≤ w * hoursAtCost A ε h (w * h) := by
  refine pay_not_rise hA hw.le hh.le hc' hcc hε ?_
  have hwh : 0 < w * h := mul_pos hw hh
  rw [div_self hwh.ne', div_le_one hc']
  exact hpeople

/-- **When the share that is people's time rises.** Write the cost of a result as the people's
time in it, `w * h`, plus everything else, `m`. Afterwards these are `w * h'` and `m'`. The share
of the cost that is people's time rises exactly when the other costs fall by a larger factor than
the people's time does (`m' / m < h' / h`). -/
theorem share_rises_iff {w h h' m m' : ℝ} (hw : 0 < w) (hh : 0 < h) (hh' : 0 < h') (hm : 0 < m)
    (hm' : 0 < m') :
    w * h / (w * h + m) < w * h' / (w * h' + m') ↔ m' / m < h' / h := by
  have h1 : 0 < w * h + m := by positivity
  have h2 : 0 < w * h' + m' := by positivity
  rw [div_lt_div_iff₀ h1 h2, div_lt_div_iff₀ hm hh]
  constructor
  · intro hlt
    have : w * (h * m') < w * (h' * m) := by nlinarith [hlt]
    have := lt_of_mul_lt_mul_left this hw.le
    linarith
  · intro hlt
    have : w * (h * m') < w * (h' * m) := mul_lt_mul_of_pos_left (by linarith) hw
    nlinarith [this]

end ResearchEvaluation
