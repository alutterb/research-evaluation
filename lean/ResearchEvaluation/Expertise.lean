module

public import Mathlib

/-!
# Where expertise still pays

The setting. A person with skill `e` works with an AI of capability `a`. An expert has skill `eH`
and a layperson has skill `eL`, with `eL ≤ eH`. The expert's edge is how much better the expert's
work is than the layperson's. Two cases:

* The AI **replaces** what the person knows: the work is as good as the better of the two,
  `max e a`. This fits a settled field, where the answers are already in what the AI learned.
* The AI **multiplies** what the person brings: the work is worth `e * a`. This fits a new field,
  where someone has to choose the question and notice a wrong turn, and the AI does the rest.

The results. In the first case the expert's edge shrinks as the AI improves and is zero once the
AI is at least as good as the expert. In the second case the edge grows in proportion to the AI.
-/

@[expose] public section

namespace ResearchEvaluation

/-- The quality of the work when the AI replaces what the person knows. -/
def outputReplace (e a : ℝ) : ℝ := max e a

/-- The quality of the work when the AI multiplies what the person brings. -/
def outputMultiply (e a : ℝ) : ℝ := e * a

/-- When the AI replaces knowledge and is at least as good as the expert, the expert and the
layperson produce the same work. -/
theorem edge_replace_zero {eL eH a : ℝ} (hle : eL ≤ eH) (ha : eH ≤ a) :
    outputReplace eH a - outputReplace eL a = 0 := by
  unfold outputReplace
  rw [max_eq_right ha, max_eq_right (le_trans hle ha)]
  ring

/-- When the AI replaces knowledge, a better AI never widens the expert's edge. -/
theorem edge_replace_antitone {eL eH a₁ a₂ : ℝ} (hle : eL ≤ eH) (ha : a₁ ≤ a₂) :
    outputReplace eH a₂ - outputReplace eL a₂ ≤ outputReplace eH a₁ - outputReplace eL a₁ := by
  unfold outputReplace
  rcases le_total eH a₁ with h1 | h1 <;> rcases le_total eL a₁ with h2 | h2 <;>
    rcases le_total eH a₂ with h3 | h3 <;> rcases le_total eL a₂ with h4 | h4 <;>
    simp only [max_eq_left, max_eq_right, h1, h2, h3, h4] <;> linarith

/-- When the AI multiplies skill, the expert's edge is the skill gap times the AI's capability. -/
theorem edge_multiply (eL eH a : ℝ) :
    outputMultiply eH a - outputMultiply eL a = (eH - eL) * a := by
  unfold outputMultiply
  ring

/-- When the AI multiplies skill, a better AI widens the expert's edge. -/
theorem edge_multiply_strictMono {eL eH a₁ a₂ : ℝ} (hlt : eL < eH) (ha : a₁ < a₂) :
    outputMultiply eH a₁ - outputMultiply eL a₁ < outputMultiply eH a₂ - outputMultiply eL a₂ := by
  rw [edge_multiply, edge_multiply]
  exact mul_lt_mul_of_pos_left ha (by linarith)

end ResearchEvaluation
