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

/-- Every added imitator strictly lowers what the credential is worth, for the skilled holders
too. -/
theorem more_imitators_lower_value {V h l₁ l₂ : ℝ} (hV : 0 < V) (hh : 0 < h) (hl₁ : 0 ≤ l₁)
    (hl : l₁ < l₂) : credentialValue V h l₂ < credentialValue V h l₁ := by
  unfold credentialValue credibility
  have h1 : 0 < h + l₁ := by linarith
  have h2 : 0 < h + l₂ := by linarith
  have hshare : h / (h + l₂) < h / (h + l₁) := by
    rw [div_lt_div_iff₀ h2 h1]
    nlinarith [mul_pos hh (sub_pos.mpr hl)]
  exact mul_lt_mul_of_pos_right hshare hV

/-- If no holder has the skill, the credential is worth nothing. -/
theorem value_without_skilled (V l : ℝ) : credentialValue V 0 l = 0 := by
  unfold credentialValue credibility
  simp

/-- With no imitators the credential is worth the whole prize. -/
theorem value_without_imitators {V h : ℝ} (hh : 0 < h) : credentialValue V h 0 = V := by
  unfold credentialValue credibility
  rw [add_zero, div_self hh.ne', one_mul]

/-- A bigger prize brings in more imitators before entry stops. -/
theorem more_prize_more_imitators {V₁ V₂ c h : ℝ} (hh : 0 < h) (hc : 0 < c) (hV : V₁ < V₂) :
    breakEvenImitators V₁ c h < breakEvenImitators V₂ c h := by
  unfold breakEvenImitators
  have hnum : h * (V₁ - c) < h * (V₂ - c) := mul_lt_mul_of_pos_left (by linarith) hh
  exact div_lt_div_of_pos_right hnum hc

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

/-- **Asking for more papers.** Say one paper costs an imitator `cf` and costs a person with the
skill `cs`. If the number `n` of papers asked for is high enough that faking them costs at least
the prize, then a person with the skill spends at least the fraction `cs / cf` of the prize on
them. When the two costs are close, that is nearly the whole prize. -/
theorem deterring_count_costs_skilled {V cs cf n : ℝ} (hcf : 0 < cf) (hcs : 0 ≤ cs)
    (hdeter : V ≤ n * cf) : V * (cs / cf) ≤ n * cs := by
  have h : n * cs = n * cf * (cs / cf) := by field_simp
  rw [h]
  exact mul_le_mul_of_nonneg_right hdeter (div_nonneg hcs hcf.le)

/-- **What an imperfect exam can protect.** Someone who lacks the skill passes the exam with
probability `β` and pays `a` for the attempt. Trying is not worth it exactly when the prize is at
most `a / β`. -/
theorem exam_deters_iff {V a β : ℝ} (hβ : 0 < β) : β * V ≤ a ↔ V ≤ a / β := by
  rw [le_div_iff₀ hβ, mul_comm]

/-- **An exam as a credential.** Suppose the only way to get the credential without the skill is
an exam that passes an unprepared person with probability `β` and costs `a` per attempt. Then
imitators enter until an attempt gains nothing, and the credential is worth `a / β`. -/
theorem exam_credential_value {V a β h : ℝ} (hh : 0 < h) (ha : 0 < a) (hβ : 0 < β)
    (hV : a / β < V) :
    credentialValue V h (breakEvenImitators V (a / β) h) = a / β :=
  value_eq_fake_cost hh (div_pos ha hβ) hV

/-- At that point one attempt at the exam gains an unprepared person nothing on average. -/
theorem exam_attempt_gains_nothing {V a β h : ℝ} (hh : 0 < h) (ha : 0 < a) (hβ : 0 < β)
    (hV : a / β < V) :
    β * credentialValue V h (breakEvenImitators V (a / β) h) - a = 0 := by
  rw [exam_credential_value hh ha hβ hV]
  field_simp
  ring

/-- **When learning beats guessing.** Let the credential be worth `W` to a holder. An unprepared
attempt gains `β * W - a` on average. Learning the material first costs one person `L` and then
passes, so it gains that person `W - L`. If their `L` is less than `a / β`, then whenever an
unprepared attempt would at least break even, learning first does strictly better. So a person
who can learn for less than `a / β` never prefers to guess. This is about one person: someone
with a larger `L` may still guess, which is the next theorem. -/
theorem learning_beats_guessing {W L a β : ℝ} (hβ : 0 < β) (hβ1 : β ≤ 1) (hL : L < a / β)
    (hgain : 0 ≤ β * W - a) : β * W - a < W - L := by
  have hW : a / β ≤ W := by
    rw [div_le_iff₀ hβ]
    linarith [mul_comm β W]
  have ha : β * (a / β) = a := by field_simp
  nlinarith [mul_nonneg (sub_nonneg.mpr hβ1) (sub_nonneg.mpr hW)]

/-- **Who still guesses.** Take a person for whom learning costs at least what the credential is
worth. Learning gains them nothing. While the credential is worth more than `a / β`, an
unprepared attempt gains them something. So such a person guesses, and keeping them out takes an
exam whose `a / β` is at least the prize (`exam_deters_iff`). -/
theorem costly_learner_guesses {W L a β : ℝ} (hβ : 0 < β) (hW : a / β < W) (hL : W ≤ L) :
    W - L ≤ 0 ∧ 0 < β * W - a := by
  rw [div_lt_iff₀ hβ] at hW
  constructor <;> linarith [mul_comm β W]

/-- The exact line between the two cases: a person does better by learning first than by an
unprepared attempt exactly when their learning cost is below `(1 - β) * W + a`. -/
theorem prefers_learning_iff (W L a β : ℝ) : β * W - a < W - L ↔ L < (1 - β) * W + a := by
  have h : (1 - β) * W = W - β * W := by ring
  rw [h]
  constructor <;> intro h' <;> linarith

/-- **When the exam also fails people who have learned.** Let a person who has learned the
material pass with probability `γ`, at least as large as the chance `β` of passing unprepared.
Learning first then gains `γ * W - L`. The result above holds with `γ * (a / β)` in place of
`a / β`. The more often the exam fails prepared people, the cheaper learning has to be before it
beats guessing. -/
theorem learning_beats_guessing_with_failures {W L a β γ : ℝ} (hβ : 0 < β) (hβγ : β ≤ γ)
    (hL : L < γ * (a / β)) (hgain : 0 ≤ β * W - a) : β * W - a < γ * W - L := by
  have hW : a / β ≤ W := by
    rw [div_le_iff₀ hβ]
    linarith [mul_comm β W]
  have ha : β * (a / β) = a := by field_simp
  nlinarith [mul_nonneg (sub_nonneg.mpr hβγ) (sub_nonneg.mpr hW)]

/-- **More questions protect a bigger prize.** In the simplest case an unprepared person must get
every question right and gets each one right with probability `p`, so `k` questions are passed
with probability `p ^ k`. Each added question multiplies the prize the exam can protect, `a / β`,
by `1 / p`. -/
theorem protected_prize_grows {a p : ℝ} (hp : 0 < p) (k : ℕ) :
    a / p ^ (k + 1) = a / p ^ k * (1 / p) := by
  rw [pow_succ]
  field_simp

end ResearchEvaluation
