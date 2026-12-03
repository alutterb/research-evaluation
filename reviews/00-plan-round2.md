
> reviewer · google/gemini-4-neon

→ Read chunks/00-plan.md
→ Read input/white-paper.md
→ Read sources/ledger.md
→ Read reviews/00-plan-round1.md
→ Read responses/00-plan-round1.md
→ Read reviews/00-plan-round2-lake-build.txt
✱ Glob "lean/**/*" 100 matches
→ Read lean/Audit.lean
→ Read lean/ResearchEvaluation.lean
→ Read lean/ResearchEvaluation/Signal.lean
→ Read lean/ResearchEvaluation/Bottleneck.lean
→ Read lean/ResearchEvaluation/Direction.lean
→ Read lean/ResearchEvaluation/Expertise.lean

$ lake build --dir=lean
ℹ [18261/18263] Replayed Audit
info: Audit.lean:46:0: axiom audit: 59 declarations checked, all depend only on [propext, Classical.choice, Quot.sound]
info: Audit.lean:53:0: 'ResearchEvaluation.credibility_antitone' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:54:0: 'ResearchEvaluation.imitation_pays_below' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:55:0: 'ResearchEvaluation.imitation_loses_above' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:56:0: 'ResearchEvaluation.value_eq_fake_cost' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:57:0: 'ResearchEvaluation.credibility_eq_cost_over_prize' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:58:0: 'ResearchEvaluation.exam_deters_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:59:0: 'ResearchEvaluation.exam_credential_value' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:60:0: 'ResearchEvaluation.exam_attempt_gains_nothing' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:61:0: 'ResearchEvaluation.learning_beats_guessing' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:64:0: 'ResearchEvaluation.speedup_lt_cap' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:65:0: 'ResearchEvaluation.speedup_tendsto_cap' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:66:0: 'ResearchEvaluation.speedup_both_lt_cap' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:67:0: 'ResearchEvaluation.humanShare_strictMono' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:68:0: 'ResearchEvaluation.humanShare_tendsto_one' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:69:0: 'ResearchEvaluation.resultsBought_le_cap' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:70:0: 'ResearchEvaluation.humanPay_le_budget' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:71:0: 'ResearchEvaluation.humanPay_antitone_in_compute' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:72:0: 'ResearchEvaluation.humanPay_free_compute' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:73:0: 'ResearchEvaluation.results_gain_le' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:74:0: 'ResearchEvaluation.humanHours_ratio' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:75:0: 'ResearchEvaluation.humanHours_kept_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:78:0: 'ResearchEvaluation.brier_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:79:0: 'ResearchEvaluation.honest_is_best' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:80:0: 'ResearchEvaluation.honest_is_uniquely_best' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:81:0: 'ResearchEvaluation.beats_consensus_iff_closer' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:84:0: 'ResearchEvaluation.edge_replace_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:85:0: 'ResearchEvaluation.edge_replace_antitone' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:86:0: 'ResearchEvaluation.edge_multiply' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:87:0: 'ResearchEvaluation.edge_multiply_strictMono' depends on axioms: [propext, Classical.choice, Quot.sound]
Build completed successfully (18263 jobs).

## Wrong
None.

## Needs a qualification
1. **Condition for `learning_beats_guessing` (line 46).** In `Signal.lean`, `learning_beats_guessing` assumes that an unprepared attempt would at least break even (`0 ≤ β * W - a`) and that learning guarantees passing at total cost `L` (yielding `W - L`); if the prize `W` is small enough and `L > a`, `W - L` can be lower than `β * W - a` (though sitting out beats both). Adding "whenever guessing would pay (and learning lets you pass)"—especially when unpacking the theorem in `02-instruments`—matches the Lean statement cleanly.
2. **Assumptions for `humanHours_kept_iff` (line 48).** In `Bottleneck.lean`, `humanHours_kept_iff` compares `N₀ * (g + h)` to `N₁ * h`, which requires AI to take over all of the producing step `g` while human time per result stays fixed at `h`, and does not hold the budget fixed (unlike the previous sentence, where `results_gain_le` caps growth at `1/f`). A short clause—"once AI takes over the producing step at fixed human time per result"—will keep the threshold and its contrast with the fixed-budget cap clear in `03-attention`.

## Wants more
None.

## Verdict
Every point from round 1 is cleanly fixed: the Amdahl prose matches `Bottleneck.lean` (strengthened with `speedup_both_lt_cap`), the signaling assumptions and source claims align with `Signal.lean` and `sources/ledger.md`, and `lake build --dir=lean` passes `Audit.lean` across all 59 declarations with only standard axioms. The two small qualifications above affect only the brief summaries of newly added theorems and are easy to make explicit in later chunks. The plan is clear, candid about its weak links, and ready to guide the rest of the write-up.

SCORE: 94
