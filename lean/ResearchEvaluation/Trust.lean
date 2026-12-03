module

public import Mathlib

/-!
# What "can be trusted" amounts to

The setting. A producer, here a model, turns out results, and a share `e` of them are wrong. A
check is run on each one. A wrong result passes the check with chance `m`, the check's miss rate,
and a right one passes with chance `r`.

The results. The share of passed results that are wrong is `e * m / (e * m + (1 - e) * r)`. It is
at most `e` exactly when the check passes wrong results no more readily than right ones. It falls
as the miss rate falls and is zero when the check misses nothing. A second check, run on what
passed the first, lowers it exactly when it passes the first check's misses no more readily than
it passes right results. A run of `n` audited results with none wrong has a chance below one in
twenty whenever at least `3 / n` of the results are wrong, and a chance above one in twenty when
the run is a little shorter than that. Last, a person's own check of a passed result costs less
than the loss it prevents exactly when the cost of a mistake is above a line that rises as the
first check gets better.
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

/-- **The same share from different checks.** A check that passes everything, on a producer that
is wrong 1 time in 100, leaves 1 passed result in 100 wrong. So does a check that misses only a
tenth of the wrong results, on a producer that is wrong 10 times in 109. Counting the wrong
results among those that passed therefore measures the share of passed results that are wrong,
and does not measure the miss rate of the check. -/
theorem same_share_from_different_checks :
    errorAfterCheck (1 / 100) 1 1 = 1 / 100 ∧ errorAfterCheck (10 / 109) (1 / 10) 1 = 1 / 100 := by
  constructor <;> norm_num [errorAfterCheck]

/-- **A second check.** A second check is run on what passed the first. It passes a wrong result
that the first check missed with chance `m₂`, and a right result that the first check passed with
chance `r₂`. A wrong result then passes both with chance `m₁ * m₂`, and a right one with chance
`r₁ * r₂`. The second check lowers the share of passed results that are wrong, or leaves it where
it was, exactly when `m₂ ≤ r₂`: it must pass the first check's misses no more readily than it
passes right results. -/
theorem second_check_helps_iff {e m₁ m₂ r₁ r₂ : ℝ} (he : 0 < e) (he1 : e < 1) (hm₁ : 0 < m₁)
    (hm₂ : 0 ≤ m₂) (hr₁ : 0 < r₁) (hr₂ : 0 < r₂) :
    errorAfterCheck e (m₁ * m₂) (r₁ * r₂) ≤ errorAfterCheck e m₁ r₁ ↔ m₂ ≤ r₂ := by
  have hD₁ := pass_chance_pos he.le he1 hm₁.le hr₁
  have hD₂ := pass_chance_pos he.le he1 (mul_nonneg hm₁.le hm₂) (mul_pos hr₁ hr₂)
  have hpos : 0 < e * m₁ * ((1 - e) * r₁) :=
    mul_pos (mul_pos he hm₁) (mul_pos (by linarith) hr₁)
  have key : e * m₁ * (e * (m₁ * m₂) + (1 - e) * (r₁ * r₂))
      - e * (m₁ * m₂) * (e * m₁ + (1 - e) * r₁) = e * m₁ * ((1 - e) * r₁) * (r₂ - m₂) := by ring
  rw [errorAfterCheck, errorAfterCheck, div_le_div_iff₀ hD₂ hD₁]
  constructor
  · intro h
    have h1 : 0 ≤ e * m₁ * ((1 - e) * r₁) * (r₂ - m₂) := by linarith
    have h2 := (mul_nonneg_iff_of_pos_left hpos).mp h1
    linarith
  · intro h
    have h1 : 0 ≤ e * m₁ * ((1 - e) * r₁) * (r₂ - m₂) := mul_nonneg hpos.le (by linarith)
    linarith

/-- **A second check that cannot tell right from wrong adds nothing.** If the second check passes
the first check's misses exactly as readily as it passes right results (`m₂ = r₂ = t`), the share
of passed results that are wrong is what it was after the first check alone. A second check that
passes everything is the case `t = 1`. -/
theorem second_check_copy {e m₁ r₁ t : ℝ} (ht : t ≠ 0) :
    errorAfterCheck e (m₁ * t) (r₁ * t) = errorAfterCheck e m₁ r₁ := by
  unfold errorAfterCheck
  have h : e * (m₁ * t) + (1 - e) * (r₁ * t) = (e * m₁ + (1 - e) * r₁) * t := by ring
  rw [h, ← mul_assoc, mul_div_mul_right _ _ ht]

/-- **Fewer shared misses.** Of two candidate second checks that pass right results equally often,
the one that misses a smaller share of the first check's misses leaves no larger a share of passed
results wrong. -/
theorem fewer_shared_misses_lower_error {e m₁ m₂ m₂' r₁ r₂ : ℝ} (he : 0 ≤ e) (he1 : e < 1)
    (hm₁ : 0 ≤ m₁) (hm₂ : 0 ≤ m₂) (hm : m₂ ≤ m₂') (hr₁ : 0 < r₁) (hr₂ : 0 < r₂) :
    errorAfterCheck e (m₁ * m₂) (r₁ * r₂) ≤ errorAfterCheck e (m₁ * m₂') (r₁ * r₂) :=
  errorAfterCheck_mono_miss he he1 (mul_nonneg hm₁ hm₂) (mul_le_mul_of_nonneg_left hm hm₁)
    (mul_pos hr₁ hr₂)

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

/-- **An audit that misses some errors.** The rule of three takes the audit to catch every wrong
result it looks at. If it catches one only with chance `a`, an audited result shows up as wrong
with chance `p * a`, and the clean run has to be longer: its chance is below one in twenty once
`p * a * n` reaches 3. -/
theorem rule_of_three_imperfect_audit {p a : ℝ} (hpa : p * a ≤ 1) (n : ℕ)
    (h : 3 ≤ p * a * n) : (1 - p * a) ^ n < 1 / 20 :=
  rule_of_three hpa n h

/-- `e ^ 2.9` is below 20. -/
theorem exp_29_10_lt : Real.exp (29 / 10) < 20 := by
  have h1 : Real.exp (29 / 10) ^ 10 = Real.exp 1 ^ 29 := by
    rw [← Real.exp_nat_mul, ← Real.exp_nat_mul]
    congr 1
    norm_num
  have h2 : Real.exp 1 ^ 29 < (2.7182818286 : ℝ) ^ 29 :=
    pow_lt_pow_left₀ Real.exp_one_lt_d9 (Real.exp_pos 1).le (by norm_num)
  have h3 : (2.7182818286 : ℝ) ^ 29 < 20 ^ 10 := by norm_num
  have h4 : Real.exp (29 / 10) ^ 10 < 20 ^ 10 := by rw [h1]; exact h2.trans h3
  exact lt_of_pow_lt_pow_left₀ 10 (by norm_num) h4

/-- **Too few audits cannot do it.** If a share `p` of results are wrong and
`p * n ≤ 2.9 * (1 - p)`, then a run of `n` independently drawn results with none wrong still has
a chance above one in twenty. For an error share of 1 in `N` that is every `n` up to
`2.9 * (N - 1)`. So the `3 / p` of the rule of three cannot be cut by much. -/
theorem too_few_audits {p : ℝ} (hp : p < 1) (n : ℕ) (h : p * n ≤ 29 / 10 * (1 - p)) :
    1 / 20 < (1 - p) ^ n := by
  have h1p : 0 < 1 - p := by linarith
  have key : Real.exp (-(p / (1 - p))) ≤ 1 - p := by
    have h := Real.add_one_le_exp (p / (1 - p))
    have hx : p / (1 - p) + 1 = (1 - p)⁻¹ := by field_simp; ring
    rw [hx] at h
    rw [Real.exp_neg]
    exact inv_le_of_inv_le₀ h1p h
  have hn : p / (1 - p) * n ≤ 29 / 10 := by
    rw [div_mul_eq_mul_div, div_le_iff₀ h1p]
    linarith
  calc (1 : ℝ) / 20 < Real.exp (-(29 / 10)) := by
        rw [Real.exp_neg, one_div]
        exact inv_strictAnti₀ (Real.exp_pos _) exp_29_10_lt
    _ ≤ Real.exp (n * -(p / (1 - p))) := by
        apply Real.exp_le_exp.mpr
        linarith
    _ = Real.exp (-(p / (1 - p))) ^ n := Real.exp_nat_mul _ n
    _ ≤ (1 - p) ^ n := pow_le_pow_left₀ (Real.exp_pos _).le key n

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

/-- **A dearer check, a higher line.** Anything that adds to the cost of the person's check, such
as the value of the right results it wrongly turns away, raises the cost of a mistake at which the
check starts to pay. -/
theorem signature_line_rises_with_cost {p k s f : ℝ} (hp : 0 < p) (hk : 0 < k) (hf : 0 < f) :
    s / (p * k) < (s + f) / (p * k) := by
  have h : 0 < p * k := mul_pos hp hk
  gcongr
  linarith

/-- **Nothing left to catch.** If no passed result is wrong, a person's check that costs anything
never pays, whatever a mistake would cost. -/
theorem signature_never_pays_without_errors {k L s : ℝ} (hs : 0 ≤ s) : ¬ s < 0 * k * L := by
  simpa using hs

/-- **A signer who would catch nothing.** If the person's check catches none of the wrong results
(`k = 0`), it never costs less than the loss it prevents, whatever a mistake would cost. -/
theorem signature_without_checking_never_pays {p L s : ℝ} (hs : 0 ≤ s) : ¬ s < p * 0 * L := by
  simpa using hs

end ResearchEvaluation
