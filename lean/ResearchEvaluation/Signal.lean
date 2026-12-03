module

public import Mathlib

/-!
# A credential is worth what it costs to fake

The setting. A prize worth `V` (a job, a grant, a reputation) goes to whoever holds a credential,
to the extent that the credential is believed. `h` people who have the skill hold it. `l` people
who lack the skill hold it too, and each of them paid `c` to fake it. Someone who sees the
credential cannot tell the two groups apart, so they believe the holder is skilled with
probability `h / (h + l)`.

The result. Imitators keep entering while the credential is worth more than `c`. They stop when
it is worth exactly `c`. So the worth of a credential is the cost of faking it, and the share of
its holders who are real is `c / V`.
-/

@[expose] public section

namespace ResearchEvaluation

/-- The probability that a holder of the credential has the skill, when `h` skilled people and
`l` imitators hold it. -/
noncomputable def credibility (h l : ℝ) : ℝ := h / (h + l)

/-- What the credential is worth to a holder: the prize `V` times the credential's credibility. -/
noncomputable def credentialValue (V h l : ℝ) : ℝ := credibility h l * V

/-- The number of imitators at which one more imitator would gain nothing. -/
noncomputable def breakEvenImitators (V c h : ℝ) : ℝ := h * (V - c) / c

/-- Every imitator lowers the credibility of the credential, for the skilled holders too. -/
theorem credibility_antitone {h l₁ l₂ : ℝ} (hh : 0 < h) (hl₁ : 0 ≤ l₁) (hl : l₁ ≤ l₂) :
    credibility h l₂ ≤ credibility h l₁ := by
  unfold credibility
  exact div_le_div_of_nonneg_left hh.le (by linarith) (by linarith)

/-- While there are fewer imitators than the break-even number, the credential is worth more than
it costs to fake, so faking pays and more imitators enter. -/
theorem imitation_pays_below {V c h l : ℝ} (hh : 0 < h) (hc : 0 < c) (hl : 0 ≤ l)
    (hlt : l < breakEvenImitators V c h) : c < credentialValue V h l := by
  unfold breakEvenImitators at hlt
  unfold credentialValue credibility
  have hpos : 0 < h + l := by linarith
  rw [lt_div_iff₀ hc] at hlt
  rw [div_mul_eq_mul_div, lt_div_iff₀ hpos]
  nlinarith

/-- Once there are more imitators than the break-even number, the credential is worth less than
it costs to fake, so faking loses money and imitators leave. -/
theorem imitation_loses_above {V c h l : ℝ} (hh : 0 < h) (hc : 0 < c) (hl : 0 ≤ l)
    (hgt : breakEvenImitators V c h < l) : credentialValue V h l < c := by
  unfold breakEvenImitators at hgt
  unfold credentialValue credibility
  have hpos : 0 < h + l := by linarith
  rw [div_lt_iff₀ hc] at hgt
  rw [div_mul_eq_mul_div, div_lt_iff₀ hpos]
  nlinarith

/-- **A credential is worth what it costs to fake.** At the break-even number of imitators, the
value of the credential equals the cost `c` of faking it. -/
theorem value_eq_fake_cost {V c h : ℝ} (hh : 0 < h) (hc : 0 < c) (hcV : c < V) :
    credentialValue V h (breakEvenImitators V c h) = c := by
  unfold credentialValue credibility breakEvenImitators
  have hV : 0 < V := by linarith
  have hsum : h + h * (V - c) / c = h * V / c := by
    field_simp
    ring
  rw [hsum]
  field_simp

/-- At the break-even number of imitators, the share of holders who really have the skill is the
cost of faking divided by the prize. A bigger prize or a cheaper fake means a less believable
credential. -/
theorem credibility_eq_cost_over_prize {V c h : ℝ} (hh : 0 < h) (hc : 0 < c) (hcV : c < V) :
    credibility h (breakEvenImitators V c h) = c / V := by
  have hV : 0 < V := by linarith
  have hval := value_eq_fake_cost hh hc hcV
  unfold credentialValue at hval
  rw [eq_div_iff hV.ne']
  exact hval

/-- **What an imperfect exam can protect.** Someone who lacks the skill passes the exam with
probability `β` and pays `a` for the attempt. Trying is not worth it exactly when the prize is at
most `a / β`. -/
theorem exam_deters_iff {V a β : ℝ} (hβ : 0 < β) : β * V ≤ a ↔ V ≤ a / β := by
  rw [le_div_iff₀ hβ, mul_comm]

end ResearchEvaluation
