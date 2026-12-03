module

public import Mathlib

/-!
# What "can be trusted" amounts to

The setting. A producer, here a model, turns out results, and a share `e` of them are wrong. A
check is run on each one. A wrong result passes the check with chance `m`, the check's miss rate,
and a right one passes with chance `r`.

The results. The share of passed results that are wrong is `e * m / (e * m + (1 - e) * r)`. It is
at most `e` exactly when the check passes wrong results no more readily than right ones. It falls
as the miss rate falls and is zero when the check misses nothing. A second check lowers it only
through the share of the first check's misses that the second one also misses. A run of `n`
audited results with none wrong has a chance below one in twenty whenever at least `3 / n` of the
results are wrong. Last, a person's own check of a passed result costs less than the loss it
prevents exactly when the cost of a mistake is above a line that rises as the first check gets
better.
-/

@[expose] public section

namespace ResearchEvaluation

/-- The share of passed results that are wrong, when a share `e` of all results are wrong, a wrong
result passes the check with chance `m` and a right one passes with chance `r`. -/
noncomputable def errorAfterCheck (e m r : ℝ) : ℝ := e * m / (e * m + (1 - e) * r)

/-- The chance that a result passes the check is positive. -/
theorem pass_chance_pos {e m r : ℝ} (he : 0 ≤ e) (he1 : e < 1) (hm : 0 ≤ m) (hr : 0 < r) :
    0 < e * m + (1 - e) * r := by
  have h1 : 0 ≤ e * m := mul_nonneg he hm
  have h2 : 0 < (1 - e) * r := mul_pos (by linarith) hr
  linarith

/-- **When a check helps.** Passing the check lowers the share of wrong results, or leaves it
where it was, exactly when a wrong result is no more likely to pass than a right one. -/
theorem check_helps_iff {e m r : ℝ} (he : 0 < e) (he1 : e < 1) (hm : 0 ≤ m) (hr : 0 < r) :
    errorAfterCheck e m r ≤ e ↔ m ≤ r := by
  have hD := pass_chance_pos he.le he1 hm hr
  have hpos : 0 < e * (1 - e) := mul_pos he (by linarith)
  have key : e * (e * m + (1 - e) * r) - e * m = e * (1 - e) * (r - m) := by ring
  rw [errorAfterCheck, div_le_iff₀ hD]
  constructor
  · intro h
    have h1 : 0 ≤ e * (1 - e) * (r - m) := by linarith
    have h2 := (mul_nonneg_iff_of_pos_left hpos).mp h1
    linarith
  · intro h
    have h1 : 0 ≤ e * (1 - e) * (r - m) := mul_nonneg hpos.le (by linarith)
    linarith

/-- **A better check leaves fewer errors.** The lower the miss rate, the smaller the share of
passed results that are wrong. -/
theorem errorAfterCheck_mono_miss {e m₁ m₂ r : ℝ} (he : 0 ≤ e) (he1 : e < 1) (hm₁ : 0 ≤ m₁)
    (hm : m₁ ≤ m₂) (hr : 0 < r) : errorAfterCheck e m₁ r ≤ errorAfterCheck e m₂ r := by
  have hD₁ := pass_chance_pos he he1 hm₁ hr
  have hD₂ := pass_chance_pos he he1 (hm₁.trans hm) hr
  have hb : 0 ≤ (1 - e) * r := mul_nonneg (by linarith) hr.le
  have h : e * m₁ * ((1 - e) * r) ≤ e * m₂ * ((1 - e) * r) :=
    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hm he) hb
  rw [errorAfterCheck, errorAfterCheck, div_le_div_iff₀ hD₁ hD₂]
  nlinarith [h]

/-- **A check that misses nothing.** If no wrong result passes, no passed result is wrong. -/
theorem errorAfterCheck_no_miss (e r : ℝ) : errorAfterCheck e 0 r = 0 := by
  simp [errorAfterCheck]

/-- **The miss rate a target needs.** The share of passed results that are wrong is at most `δ`
exactly when `e * m * (1 - δ) ≤ δ * (1 - e) * r`. -/
theorem miss_rate_needed_iff {e m r δ : ℝ} (he : 0 ≤ e) (he1 : e < 1) (hm : 0 ≤ m) (hr : 0 < r) :
    errorAfterCheck e m r ≤ δ ↔ e * m * (1 - δ) ≤ δ * (1 - e) * r := by
  have hD := pass_chance_pos he he1 hm hr
  rw [errorAfterCheck, div_le_iff₀ hD]
  constructor <;> intro h <;> nlinarith [h]

/-- **A second check.** Let the first check miss a share `m₁` of wrong results, and let the second
miss a share `m₂` of the wrong results that the first one missed. A wrong result then passes both
with chance `m₁ * m₂`, and the second check never raises the share of passed results that are
wrong. Here `r` is the chance that a right result passes both. -/
theorem second_check_helps {e m₁ m₂ r : ℝ} (he : 0 ≤ e) (he1 : e < 1) (hm₁ : 0 ≤ m₁)
    (hm₂ : 0 ≤ m₂) (hm₂1 : m₂ ≤ 1) (hr : 0 < r) :
    errorAfterCheck e (m₁ * m₂) r ≤ errorAfterCheck e m₁ r :=
  errorAfterCheck_mono_miss he he1 (mul_nonneg hm₁ hm₂) (mul_le_of_le_one_right hm₁ hm₂1) hr

/-- **A second check with the same blind spots adds nothing.** If the second check misses every
wrong result that the first one missed (`m₂ = 1`), the share of passed results that are wrong is
what it was after the first check alone. -/
theorem second_check_copy (e m₁ r : ℝ) :
    errorAfterCheck e (m₁ * 1) r = errorAfterCheck e m₁ r := by
  rw [mul_one]

/-- **What counts in a second check is what it misses among the first check's misses.** Of two
candidate second checks, the one that misses a smaller share of the first check's misses leaves a
smaller share of passed results wrong, whatever either does on the rest. -/
theorem fewer_shared_misses_lower_error {e m₁ m₂ m₂' r : ℝ} (he : 0 ≤ e) (he1 : e < 1)
    (hm₁ : 0 ≤ m₁) (hm₂ : 0 ≤ m₂) (hm : m₂ ≤ m₂') (hr : 0 < r) :
    errorAfterCheck e (m₁ * m₂) r ≤ errorAfterCheck e (m₁ * m₂') r :=
  errorAfterCheck_mono_miss he he1 (mul_nonneg hm₁ hm₂) (mul_le_mul_of_nonneg_left hm hm₁) hr

/-- **A clean run is unlikely unless errors are rare.** If a share `p` of results are wrong, the
chance that `n` results drawn independently are all right is `(1 - p) ^ n`. That is at most
`exp (-(p * n))`. -/
theorem clean_run_le_exp {p : ℝ} (hp : p ≤ 1) (n : ℕ) :
    (1 - p) ^ n ≤ Real.exp (-(p * n)) := by
  have h0 : 0 ≤ 1 - p := by linarith
  have h1 : 1 - p ≤ Real.exp (-p) := Real.one_sub_le_exp_neg p
  calc (1 - p) ^ n ≤ Real.exp (-p) ^ n := pow_le_pow_left₀ h0 h1 n
    _ = Real.exp (-(p * n)) := by
      rw [← Real.exp_nat_mul]
      congr 1
      ring

/-- `exp (-3)` is below one in twenty. -/
theorem exp_neg_three_lt : Real.exp (-3) < 1 / 20 := by
  have h3 : Real.exp 3 = Real.exp 1 ^ 3 := by
    rw [← Real.exp_nat_mul]
    norm_num
  have h : (20 : ℝ) < Real.exp 3 := by
    rw [h3]
    calc (20 : ℝ) < 2.7182818283 ^ 3 := by norm_num
      _ < Real.exp 1 ^ 3 := by
        gcongr
        exact Real.exp_one_gt_d9
  rw [Real.exp_neg, ← one_div]
  exact one_div_lt_one_div_of_lt (by norm_num) h

/-- **The rule of three.** If at least `3 / n` of the results are wrong, written here as
`3 ≤ p * n`, then a run of `n` independently drawn results with none wrong has a chance below one
in twenty. So `n` audited results with no error found are evidence that fewer than `3 / n` are
wrong. -/
theorem rule_of_three {p : ℝ} (hp : p ≤ 1) (n : ℕ) (h : 3 ≤ p * n) : (1 - p) ^ n < 1 / 20 := by
  have h1 := clean_run_le_exp hp n
  have h2 : Real.exp (-(p * n)) ≤ Real.exp (-3) := Real.exp_le_exp.mpr (by linarith)
  have h3 := exp_neg_three_lt
  linarith

/-- **Too few audits cannot do it.** If a share `p` of results are wrong and `p * n ≤ 19 / 20`,
then a run of `n` independently drawn results with none wrong has a chance of at least one in
twenty. So a clean run shorter than about `1 / p` cannot rule out an error share of `p` at the
one-in-twenty standard. -/
theorem too_few_audits {p : ℝ} (hp : p ≤ 1) (n : ℕ) (h : p * n ≤ 19 / 20) :
    1 / 20 ≤ (1 - p) ^ n := by
  have hb : 1 + (n : ℝ) * (-p) ≤ (1 + -p) ^ n := one_add_mul_le_pow (by linarith) n
  have e : (1 + -p) = 1 - p := by ring
  rw [e] at hb
  nlinarith [hb, h]

/-- **When a person's check pays.** Let a passed result be wrong with chance `p`, and let a
mistake cost `L`. A person who checks the result before answering for it catches a share `k` of
the wrong ones, at a cost `s` per result. That check costs less than the loss it prevents exactly
when the cost of a mistake is above `s / (p * k)`. -/
theorem signature_pays_iff {p k L s : ℝ} (hp : 0 < p) (hk : 0 < k) :
    s < p * k * L ↔ s / (p * k) < L := by
  rw [div_lt_iff₀ (mul_pos hp hk)]
  constructor <;> intro h <;> nlinarith [h]

/-- **The better the first check, the higher the line.** If the first check leaves fewer wrong
results (`p' < p`), the cost of a mistake at which a person's check starts to pay is higher. -/
theorem signature_line_rises {p p' k s : ℝ} (hp' : 0 < p') (hpp : p' < p) (hk : 0 < k)
    (hs : 0 < s) : s / (p * k) < s / (p' * k) :=
  div_lt_div_of_pos_left hs (mul_pos hp' hk) (mul_lt_mul_of_pos_right hpp hk)

/-- **Nothing left to catch.** If no passed result is wrong, a person's check that costs anything
never pays, whatever a mistake would cost. -/
theorem signature_never_pays_without_errors {k L s : ℝ} (hs : 0 ≤ s) : ¬ s < 0 * k * L := by
  simpa using hs

/-- **A signer who would catch nothing.** If the person's check catches none of the wrong results
(`k = 0`), it never costs less than the loss it prevents, whatever a mistake would cost. -/
theorem signature_without_checking_never_pays {p L s : ℝ} (hs : 0 ≤ s) : ¬ s < p * 0 * L := by
  simpa using hs

end ResearchEvaluation
