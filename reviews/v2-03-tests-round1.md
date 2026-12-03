
> reviewer · google/gemini-4-neon

→ Read analysis/figures/v2_review_points.png
→ Read loop/check_quotes.py
→ Read reviews/v2-00-plan-round1.md
→ Read loop/review.sh
→ Read reviews/v2-01-trust-round1.md
→ Read loop/reviewer-prompt.md
→ Read reviews/v2-02-accounts-round1.md

$ lake build --dir=lean
ℹ [18265/18267] Replayed Audit
info: Audit.lean:46:0: axiom audit: 165 declarations checked, all depend only on [propext, Classical.choice, Quot.sound]
info: Audit.lean:53:0: 'ResearchEvaluation.credibility_antitone' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:54:0: 'ResearchEvaluation.more_imitators_lower_value' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:55:0: 'ResearchEvaluation.value_without_skilled' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:56:0: 'ResearchEvaluation.value_without_imitators' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:57:0: 'ResearchEvaluation.more_prize_more_imitators' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:58:0: 'ResearchEvaluation.imitation_pays_below' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:59:0: 'ResearchEvaluation.imitation_loses_above' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:60:0: 'ResearchEvaluation.value_eq_fake_cost' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:61:0: 'ResearchEvaluation.credibility_eq_cost_over_prize' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:62:0: 'ResearchEvaluation.deterring_count_costs_skilled' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:63:0: 'ResearchEvaluation.exam_deters_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:64:0: 'ResearchEvaluation.exam_credential_value' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:65:0: 'ResearchEvaluation.exam_attempt_gains_nothing' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:66:0: 'ResearchEvaluation.learning_beats_guessing' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:67:0: 'ResearchEvaluation.costly_learner_guesses' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:68:0: 'ResearchEvaluation.prefers_learning_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:69:0: 'ResearchEvaluation.learning_beats_guessing_with_failures' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:70:0: 'ResearchEvaluation.protected_prize_grows' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:73:0: 'ResearchEvaluation.speedup_lt_cap' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:74:0: 'ResearchEvaluation.lower_share_higher_cap' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:75:0: 'ResearchEvaluation.speedup_tendsto_cap' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:76:0: 'ResearchEvaluation.speedup_both_lt_cap' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:77:0: 'ResearchEvaluation.humanShare_strictMono' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:78:0: 'ResearchEvaluation.humanShare_tendsto_one' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:79:0: 'ResearchEvaluation.resultsBought_le_cap' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:80:0: 'ResearchEvaluation.humanPay_le_budget' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:81:0: 'ResearchEvaluation.humanPay_antitone_in_compute' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:82:0: 'ResearchEvaluation.humanPay_strictAnti_in_compute' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:83:0: 'ResearchEvaluation.humanPay_free_compute' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:84:0: 'ResearchEvaluation.results_gain_le' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:85:0: 'ResearchEvaluation.humanHours_ratio' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:86:0: 'ResearchEvaluation.humanHours_kept_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:87:0: 'ResearchEvaluation.humanHours_kept_iff_shortened' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:88:0: 'ResearchEvaluation.shortened_steps_raise_threshold' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:91:0: 'ResearchEvaluation.brier_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:92:0: 'ResearchEvaluation.honest_is_best' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:93:0: 'ResearchEvaluation.honest_is_uniquely_best' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:94:0: 'ResearchEvaluation.beats_consensus_iff_closer' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:95:0: 'ResearchEvaluation.credit_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:96:0: 'ResearchEvaluation.credit_pos_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:97:0: 'ResearchEvaluation.credit_copy_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:98:0: 'ResearchEvaluation.credit_honest' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:99:0: 'ResearchEvaluation.credit_le_honest' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:100:0: 'ResearchEvaluation.credit_le_zero_of_true_baseline' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:103:0: 'ResearchEvaluation.edge_replace_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:104:0: 'ResearchEvaluation.edge_replace_antitone' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:105:0: 'ResearchEvaluation.edge_multiply' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:106:0: 'ResearchEvaluation.edge_multiply_strictMono' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:109:0: 'ResearchEvaluation.check_helps_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:110:0: 'ResearchEvaluation.errorAfterCheck_mono_miss' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:111:0: 'ResearchEvaluation.errorAfterCheck_no_miss' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:112:0: 'ResearchEvaluation.miss_rate_needed_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:113:0: 'ResearchEvaluation.same_share_from_different_checks' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:114:0: 'ResearchEvaluation.second_check_helps_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:115:0: 'ResearchEvaluation.second_check_copy' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:116:0: 'ResearchEvaluation.fewer_shared_misses_lower_error' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:117:0: 'ResearchEvaluation.clean_run_le_exp' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:118:0: 'ResearchEvaluation.rule_of_three' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:119:0: 'ResearchEvaluation.rule_of_three_imperfect_audit' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:120:0: 'ResearchEvaluation.too_few_audits' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:121:0: 'ResearchEvaluation.signature_pays_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:122:0: 'ResearchEvaluation.signature_line_rises' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:123:0: 'ResearchEvaluation.signature_line_rises_with_cost' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:124:0: 'ResearchEvaluation.signature_never_pays_without_errors' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:125:0: 'ResearchEvaluation.signature_without_checking_never_pays' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:128:0: 'ResearchEvaluation.spending_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:129:0: 'ResearchEvaluation.resultsDemanded_fixed' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:130:0: 'ResearchEvaluation.spending_falls' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:131:0: 'ResearchEvaluation.spending_kept' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:132:0: 'ResearchEvaluation.spending_rises' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:133:0: 'ResearchEvaluation.spending_rises_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:134:0: 'ResearchEvaluation.below_proportional_of_outlay_kept_above_base' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
info: Audit.lean:135:0: 'ResearchEvaluation.humanHours_rise_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:136:0: 'ResearchEvaluation.humanHours_kept' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:137:0: 'ResearchEvaluation.humanHours_fall' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:138:0: 'ResearchEvaluation.hoursAtCost_rise_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:139:0: 'ResearchEvaluation.hoursAtCost_rise_of_cheaper' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:140:0: 'ResearchEvaluation.pay_eq_share_mul_spending' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:141:0: 'ResearchEvaluation.pay_not_rise' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:142:0: 'ResearchEvaluation.pay_not_rise_from_full_share' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:143:0: 'ResearchEvaluation.share_rises_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
Build completed successfully (18267 jobs).

✱ Glob "*" in reviews · 50 matches
→ Read reviews/paper-round1.md
→ Read reviews/v2-00-plan-round2.md
→ Read reviews/v2-01-trust-round2.md
→ Read reviews/v2-02-accounts-round2.md
→ Read lean/Audit.lean
→ Read chunks/08-frame.md
→ Read reviews/08-frame-round1.md
→ Read README.md
→ Read paper.md [offset=1, limit=120]
## Wrong
1. **Lines 38 and 104–106 mischaracterize the first write-up (`paper.md`) as keeping "the paper as the one record" and crediting whoever submits a checked result.** Lines 104–106 list "**The paper as the one record**" as one of four things retired *from the first write-up*, and line 38 describes the first write-up as *"that system"* for *"One record is enough: check the result and credit whoever submits it."* In fact, `paper.md` (titled *Three receipts*) already retired the paper as one record (*"A paper used to vouch for all three at once. AI has pulled them apart, and we ask for a separate record of each"*) and required a supervised exam rather than crediting whoever submitted a checked result. What the second pass retires from the first write-up is tying every result's receipts to a person (one bundled account per submitted result rather than separate accounts for results and people); *"the paper as the one record"* is retired from existing practice, not from `paper.md`.
2. **Lines 3, 28, and 38 assert that the author read the first write-up before redirecting it, contradicting line 84 and going past `input/author-direction-2026-12-03.md`.** Line 28 states that *"The author read the first write-up after it had passed its review with a score of 97, and wrote: 'I don't think faking is the issue necessarily' (`input/author-direction-2026-12-03.md`)"*, and line 3 states that the first write-up was *"read once ... by one person, the author. That reading changed the question."* Yet `input/author-direction-2026-12-03.md` records only that the author stepped in after `paper.md` passed review and later checked its three receipts—exactly as line 84 states (*"the record does not say what its author has read beyond the first write-up's three receipts"*). Align lines 3, 28, and 38 with line 84 (stating that the author stepped in after `paper.md` passed and read its three receipts), and add *"on record"* to *"no person"* on lines 62 and 72 for the same reason.

## Needs a qualification
1. **Line 70 (`pay_eq_share_mul_spending`): little human work per result makes the human share of cost small only if other costs stay large next to it.** Line 70 moves from *"That is little work for each result"* (small `h`) to *"the share of a result's cost that is people's time would then be small"* (`w·h / c`). In `Demand.lean`, `w·h / c = w·h / (w·h + m)` depends on human time cost *relative* to non-human costs `m`, not on `h` alone: if compute and checking costs are also tiny, the human share stays large and pay moves with total spending via `ε` instead. Add the condition (*"where the other costs of a result stay large next to that time"*, or note both cases).
2. **Line 64: narrow "the one time in the project that a person added something no check had asked for."** In `analysis/data/v2_author_directions.csv`, all 17 author directions—including the original question, switching reviewers, adding the public progress page, choosing the claim-first structure, and both steps of the redirect—were added without any check asking for them. Narrow line 64 to *"the one time after a write-up had passed all its checks that a person replaced the central problem"* (or similar).
3. **Line 12: state what `loop/check_quotes.py` actually checks.** The script skips quoted passages shorter than 25 characters and searches across one concatenated corpus of all saved source texts rather than verifying each quote specifically against its own source. Saying *"each quoted passage of at least 25 characters in the ledger across the saved copies of the sources"* matches `loop/check_quotes.py`.
4. **Line 60: cite `analysis/data/v2_sorter_run.md` for the "slight pull toward correction" on row 17.** `analysis/v2-figures.ipynb`, part 6 verifies the 17-of-17 match and mentions the four hard-to-place rows, but the slight pull toward correction on row 17 ("results in a vacuum") appears only in `analysis/data/v2_sorter_run.md` (*Lesser doubts*). Cite both files on line 60.

## Wants more
1. **Lines 14 and 42: align the summary of `[Bloom-Griffith]` and `[Hall-VanReenen]` with the short-run and incremental-credit caveats.** Saying *"at or under proportional (a little under in the long run)"* reflects `[Bloom-Griffith]`'s short-run estimate (~0.1) and `[Hall-VanReenen]` under an incremental credit (`below_proportional_of_outlay_kept_above_base`), both already detailed in `v2-02-accounts.md`.
2. **Line 123: "reads almost every point the same way a second time."** Four of the 68 review points shifted between kind A and kind C on the second sort, so adding *"almost every"* aligns line 123 with lines 52 and 58.

## Verdict
This is a candid, clear section that stays tightly on the second-pass question, checks out across all 24 review rounds, Figure 4 (`analysis/figures/v2_review_points.png`), both independent repeat sortings, all ledger quotations, `milestones.json` entries 11–14 (which accurately match their sections without overclaiming), and `lake build --dir=lean` (165 declarations audited on Lean's three standard axioms). It needs a revision pass to fix the mischaracterization of the first write-up on lines 38 and 104–106 and the contradiction between lines 3/28 and line 84 over what the author read, alongside the four short qualifications on lines 12, 60, 64, and 70. Once those are corrected, the section will be in strong shape.

SCORE: 85
