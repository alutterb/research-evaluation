module

public import Mathlib

/-!
# Scoring a bet

The setting. A researcher states a probability `q` for a yes-or-no outcome, for example "this
result will be used by another group within three years". Suppose the outcome really has
probability `p`. When the outcome is known, the forecast is charged the squared error: `(1 - q)²`
if the outcome happened and `q²` if it did not. This is the Brier score, and a lower charge is
better.

The results. The expected charge for stating `q` exceeds the expected charge for stating the true
`p` by exactly `(q - p)²`. So the best forecast to state is the one you believe, and a forecaster
beats the consensus exactly when they are closer to the truth than the consensus is.
-/

@[expose] public section

namespace ResearchEvaluation

/-- The expected squared-error charge for stating probability `q` when the outcome has
probability `p`. -/
def expectedBrier (p q : ℝ) : ℝ := p * (1 - q) ^ 2 + (1 - p) * q ^ 2

/-- **The gap.** Stating `q` instead of the true probability `p` costs exactly `(q - p)²` in
expectation. -/
theorem brier_gap (p q : ℝ) : expectedBrier p q - expectedBrier p p = (q - p) ^ 2 := by
  unfold expectedBrier
  ring

/-- No stated probability does better in expectation than the true one. -/
theorem honest_is_best (p q : ℝ) : expectedBrier p p ≤ expectedBrier p q := by
  have h := brier_gap p q
  nlinarith [sq_nonneg (q - p)]

/-- Only the true probability does that well. Shading a forecast in either direction costs. -/
theorem honest_is_uniquely_best (p q : ℝ) : expectedBrier p q = expectedBrier p p ↔ q = p := by
  have h := brier_gap p q
  constructor
  · intro heq
    have hsq : (q - p) ^ 2 = 0 := by linarith
    have : q - p = 0 := by simpa using hsq
    linarith
  · intro heq
    rw [heq]

/-- **Credit for being ahead of the consensus.** A forecast `q` has a lower expected charge than
the consensus forecast `c` exactly when `q` is closer to the true probability than `c` is. -/
theorem beats_consensus_iff_closer (p q c : ℝ) :
    expectedBrier p q < expectedBrier p c ↔ |q - p| < |c - p| := by
  have hq := brier_gap p q
  have hc := brier_gap p c
  rw [← sq_lt_sq]
  constructor <;> intro h <;> linarith

/-- Someone who knows the true probability gains on the consensus by the squared distance between
the two. They gain nothing where the consensus is already right. -/
theorem informed_gain (p c : ℝ) : expectedBrier p c - expectedBrier p p = (c - p) ^ 2 :=
  brier_gap p c

/-!
## Credit against a baseline

A raw score rewards betting on sure things. So a bet is compared with a baseline forecast `c` for
the same outcome, made at the same time by someone else: the field's average forecast, or an AI
model's. The credit is the baseline's charge minus the researcher's.
-/

/-- Expected credit for a forecast `q` against a baseline forecast `c`, when the outcome has
probability `p`: how much lower the expected charge is than the baseline's. -/
def expectedCredit (p q c : ℝ) : ℝ := expectedBrier p c - expectedBrier p q

/-- Expected credit is how much closer to the truth the forecast is than the baseline, in squared
distance. -/
theorem credit_eq (p q c : ℝ) : expectedCredit p q c = (c - p) ^ 2 - (q - p) ^ 2 := by
  unfold expectedCredit expectedBrier
  ring

/-- Expected credit is positive exactly when the forecast is closer to the true probability than
the baseline is. -/
theorem credit_pos_iff (p q c : ℝ) : 0 < expectedCredit p q c ↔ |q - p| < |c - p| := by
  unfold expectedCredit
  rw [sub_pos]
  exact beats_consensus_iff_closer p q c

/-- Copying the baseline earns nothing. -/
theorem credit_copy_zero (p c : ℝ) : expectedCredit p c c = 0 := by
  unfold expectedCredit
  ring

/-- Someone who states the true probability earns the squared distance between the baseline and
the truth. -/
theorem credit_honest (p c : ℝ) : expectedCredit p p c = (c - p) ^ 2 := by
  rw [credit_eq]
  ring

/-- If the baseline forecast is already the true probability, no forecast can expect positive
credit against it. -/
theorem credit_le_zero_of_true_baseline (p q : ℝ) : expectedCredit p q p ≤ 0 := by
  rw [credit_eq]
  nlinarith [sq_nonneg (q - p)]

/-- No stated probability earns more expected credit than the true one. -/
theorem credit_le_honest (p q c : ℝ) : expectedCredit p q c ≤ expectedCredit p p c := by
  rw [credit_eq, credit_eq]
  nlinarith [sq_nonneg (q - p)]

end ResearchEvaluation
