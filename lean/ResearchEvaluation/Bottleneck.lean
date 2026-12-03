module

public import Mathlib

/-!
# Human attention sets the pace

The setting. Before AI, one usable result took one unit of time. A share `f` of that time was
work that stays at human speed: deciding what to ask, checking the answer, understanding it. The
rest, `1 - f`, was producing the result. AI makes the producing `s` times faster and leaves the
human-speed share alone.

The results. However large `s` is, usable results arrive less than `1 / f` times faster, and the
share of the remaining time that is human time climbs toward 1. Under a fixed budget, cheaper
producing buys more results while the pay for human time stays below the budget and approaches it.
-/

open Filter Topology

@[expose] public section

namespace ResearchEvaluation

/-- Time per usable result, in units of the old time, when a share `f` of the old work stays at
human speed and the rest runs `s` times faster. -/
noncomputable def timePerResult (f s : ℝ) : ℝ := f + (1 - f) / s

/-- How many times faster usable results arrive. -/
noncomputable def speedup (f s : ℝ) : ℝ := 1 / timePerResult f s

/-- The share of the time per result that is human-speed work. -/
noncomputable def humanShare (f s : ℝ) : ℝ := f / timePerResult f s

/-- With no speedup of the producing (`s = 1`), nothing changes. -/
theorem speedup_one (f : ℝ) : speedup f 1 = 1 := by
  simp [speedup, timePerResult]

/-- **The cap.** If a share `f` of the work stays at human speed, usable results arrive less than
`1 / f` times faster, however fast the rest becomes. -/
theorem speedup_lt_cap {f s : ℝ} (hf : 0 < f) (hf1 : f < 1) (hs : 0 < s) :
    speedup f s < 1 / f := by
  unfold speedup timePerResult
  have hrest : 0 < (1 - f) / s := div_pos (by linarith) hs
  exact one_div_lt_one_div_of_lt hf (by linarith)

/-- **The lever.** The smaller the human-speed share, the higher the cap. Work that makes results
quicker for a person to check and to understand lowers `f`, and so raises the cap `1 / f`. -/
theorem lower_share_higher_cap {f₁ f₂ : ℝ} (hf₁ : 0 < f₁) (hf : f₁ < f₂) : 1 / f₂ < 1 / f₁ :=
  one_div_lt_one_div_of_lt hf₁ hf

/-- The cap is approached: as the producing gets faster without bound, the speedup tends to
`1 / f`. -/
theorem speedup_tendsto_cap {f : ℝ} (hf : 0 < f) :
    Tendsto (fun s => speedup f s) atTop (𝓝 (1 / f)) := by
  unfold speedup timePerResult
  have hrest : Tendsto (fun s : ℝ => (1 - f) / s) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_id
  have htime : Tendsto (fun s : ℝ => f + (1 - f) / s) atTop (𝓝 f) := by
    simpa using tendsto_const_nhds.add hrest
  exact tendsto_const_nhds.div htime hf.ne'

/-- The faster the producing, the larger the share of time that is human-speed work. -/
theorem humanShare_strictMono {f s₁ s₂ : ℝ} (hf : 0 < f) (hf1 : f < 1) (hs₁ : 0 < s₁)
    (hs : s₁ < s₂) : humanShare f s₁ < humanShare f s₂ := by
  unfold humanShare timePerResult
  have hs₂ : 0 < s₂ := by linarith
  have h1f : 0 < 1 - f := by linarith
  have hrest : (1 - f) / s₂ < (1 - f) / s₁ := div_lt_div_of_pos_left h1f hs₁ hs
  have hpos₂ : 0 < f + (1 - f) / s₂ := by
    have : 0 < (1 - f) / s₂ := div_pos h1f hs₂
    linarith
  exact div_lt_div_of_pos_left hf hpos₂ (by linarith)

/-- As the producing gets faster without bound, the human-speed share of time tends to 1. -/
theorem humanShare_tendsto_one {f : ℝ} (hf : 0 < f) :
    Tendsto (fun s => humanShare f s) atTop (𝓝 1) := by
  unfold humanShare timePerResult
  have hrest : Tendsto (fun s : ℝ => (1 - f) / s) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_id
  have htime : Tendsto (fun s : ℝ => f + (1 - f) / s) atTop (𝓝 f) := by
    simpa using tendsto_const_nhds.add hrest
  have hshare : Tendsto (fun s : ℝ => f / (f + (1 - f) / s)) atTop (𝓝 (f / f)) :=
    tendsto_const_nhds.div htime hf.ne'
  rwa [div_self hf.ne'] at hshare

/-!
## When the human steps speed up too
-/

/-- Time per usable result when the human-speed share also gets faster, by a factor `u`, while the
rest gets `s` times faster. -/
noncomputable def timePerResultBoth (f u s : ℝ) : ℝ := f / u + (1 - f) / s

/-- **The cap when the human steps speed up too.** If the human-speed share gets `u` times faster
and the rest gets `s` times faster, usable results arrive less than `u / f` times faster. The cap
moves only with `u`, the speedup of the human steps. -/
theorem speedup_both_lt_cap {f u s : ℝ} (hf : 0 < f) (hf1 : f < 1) (hu : 0 < u) (hs : 0 < s) :
    1 / timePerResultBoth f u s < u / f := by
  unfold timePerResultBoth
  have hrest : 0 < (1 - f) / s := div_pos (by linarith) hs
  have hfu : 0 < f / u := div_pos hf hu
  calc 1 / (f / u + (1 - f) / s) < 1 / (f / u) := one_div_lt_one_div_of_lt hfu (by linarith)
    _ = u / f := one_div_div f u

/-!
## A fixed budget

A funder spends a budget `B`. Each usable result costs `h` of human time and `k` of compute.
-/

/-- Usable results bought by a budget `B` when each one costs `h` of human time and `k` of
compute. -/
noncomputable def resultsBought (B h k : ℝ) : ℝ := B / (h + k)

/-- The part of the budget paid for human time. -/
noncomputable def humanPay (B h k : ℝ) : ℝ := resultsBought B h k * h

/-- Human time caps the results a budget can buy: at most `B / h`, however cheap compute is. -/
theorem resultsBought_le_cap {B h k : ℝ} (hB : 0 ≤ B) (hh : 0 < h) (hk : 0 ≤ k) :
    resultsBought B h k ≤ B / h := by
  unfold resultsBought
  exact div_le_div_of_nonneg_left hB hh (by linarith)

/-- The pay for human time never exceeds the budget. -/
theorem humanPay_le_budget {B h k : ℝ} (hB : 0 ≤ B) (hh : 0 < h) (hk : 0 ≤ k) :
    humanPay B h k ≤ B := by
  unfold humanPay resultsBought
  have hpos : 0 < h + k := by linarith
  rw [div_mul_eq_mul_div, div_le_iff₀ hpos]
  nlinarith

/-- **Cheaper compute moves the budget toward human time.** With the budget fixed, lowering the
compute cost per result raises the pay for human time. -/
theorem humanPay_antitone_in_compute {B h k₁ k₂ : ℝ} (hB : 0 ≤ B) (hh : 0 < h) (hk₁ : 0 ≤ k₁)
    (hk : k₁ ≤ k₂) : humanPay B h k₂ ≤ humanPay B h k₁ := by
  unfold humanPay resultsBought
  have hle : B / (h + k₂) ≤ B / (h + k₁) :=
    div_le_div_of_nonneg_left hB (by linarith) (by linarith)
  exact mul_le_mul_of_nonneg_right hle hh.le

/-- Cheaper compute means strictly more of the budget is paid for human time. -/
theorem humanPay_strictAnti_in_compute {B h k₁ k₂ : ℝ} (hB : 0 < B) (hh : 0 < h) (hk₁ : 0 ≤ k₁)
    (hk : k₁ < k₂) : humanPay B h k₂ < humanPay B h k₁ := by
  unfold humanPay resultsBought
  have h1 : 0 < h + k₁ := by linarith
  have h2 : 0 < h + k₂ := by linarith
  have hlt : B / (h + k₂) < B / (h + k₁) := by
    rw [div_lt_div_iff₀ h2 h1]
    nlinarith [mul_pos hB (sub_pos.mpr hk)]
  exact mul_lt_mul_of_pos_right hlt hh

/-- When compute costs nothing, the whole budget pays for human time. -/
theorem humanPay_free_compute {B h : ℝ} (hh : 0 < h) : humanPay B h 0 = B := by
  unfold humanPay resultsBought
  field_simp
  simp

/-- **What the same budget buys after AI.** Before AI a result cost `g + h` of human time (`g`
for producing it, `h` for the human-speed work). After AI it costs `h` of human time and `k` of
compute. The same budget buys at most `(g + h) / h` times as many results. With `f = h / (g + h)`
this is the cap `1 / f` again. -/
theorem results_gain_le {B g h k : ℝ} (hB : 0 < B) (hg : 0 ≤ g) (hh : 0 < h) (hk : 0 ≤ k) :
    resultsBought B h k / resultsBought B (g + h) 0 ≤ (g + h) / h := by
  unfold resultsBought
  have hgh : 0 < g + h := by linarith
  have hhk : 0 < h + k := by linarith
  rw [add_zero, div_div_div_cancel_left₀ _ _ hB.ne']
  exact div_le_div_of_nonneg_left hgh.le hh (by linarith)

/-!
## Human hours

Before AI, `N₀` usable results each took `g + h` of human time (`g` for producing, `h` for the
human-speed work). After AI, `N₁` usable results each take `h` of human time.
-/

/-- **What human hours depend on.** Human hours after AI, divided by human hours before, equal
the growth in the number of usable results times the human-speed share `h / (g + h)`. -/
theorem humanHours_ratio (N₀ N₁ g h : ℝ) :
    (N₁ * h) / (N₀ * (g + h)) = (N₁ / N₀) * (h / (g + h)) :=
  mul_div_mul_comm N₁ h N₀ (g + h)

/-- Human hours are at least what they were exactly when the number of usable results grows by
at least `(g + h) / h`, which is `1 / f` for the human-speed share `f = h / (g + h)`. -/
theorem humanHours_kept_iff {N₀ N₁ g h : ℝ} (hN : 0 < N₀) (hh : 0 < h) :
    N₀ * (g + h) ≤ N₁ * h ↔ (g + h) / h ≤ N₁ / N₀ := by
  rw [div_le_div_iff₀ hh hN, mul_comm N₀ (g + h)]

/-- Suppose AI also shortens the human-speed work, so that a usable result needs `h'` of human
time after AI where it needed `g + h` before. Then human hours are at least what they were exactly
when the number of usable results grows by at least `(g + h) / h'`. -/
theorem humanHours_kept_iff_shortened {N₀ N₁ g h h' : ℝ} (hN : 0 < N₀) (hh' : 0 < h') :
    N₀ * (g + h) ≤ N₁ * h' ↔ (g + h) / h' ≤ N₁ / N₀ := by
  rw [div_le_div_iff₀ hh' hN, mul_comm N₀ (g + h)]

/-- That asks for more growth than `humanHours_kept_iff` does: with `h' < h` the threshold rises
from `(g + h) / h` to `(g + h) / h'`. -/
theorem shortened_steps_raise_threshold {g h h' : ℝ} (hg : 0 ≤ g) (hh' : 0 < h') (hlt : h' < h) :
    (g + h) / h < (g + h) / h' := by
  have hh : 0 < h := by linarith
  have hgh : 0 < g + h := by linarith
  rw [div_lt_div_iff₀ hh hh']
  exact mul_lt_mul_of_pos_left hlt hgh

end ResearchEvaluation
