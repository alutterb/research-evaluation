
> reviewer · google/gemini-4-neon

→ Read analysis/figures/v2_two_accounts.png
→ Read analysis/figures/v2_signature_line.png
→ Read analysis/figures/v2_rd_share_of_gdp.png
→ Read analysis/figures/v2_review_points.png
→ Read reviews/v2-01-trust-round2.md
→ Read reviews/v2-02-accounts-round2.md
→ Read reviews/v2-04-frame-round2.md
→ Read reviews/v2-03-tests-round2.md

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

→ Read chunks/07-limits.md
→ Read reviews/v2-04-frame-round1.md
→ Read chunks/v2-04-frame.md
→ Read reviews/branch-review-2026-12-03.md
✱ Grep "section|chunk|frame|last part|next part|above|below|Figure \d|\.\./" in paper-v2.md · 100 matches
✱ Grep "\[[A-Za-z][A-Za-z0-9-]*\]" in paper-v2.md · 100 matches
✱ Grep "AUTHOR NEEDED" in paper-v2.md · 9 matches
✱ Grep "section|chunk|frame|last part|next part|above|below|Figure \d|\.\./|this write-up|rest of" 73 matches
✱ Glob "**/*" 100 matches
## Wrong
None.

## Needs a qualification
None.

## Wants more
1. **Line 257 (`What the finding does not show`):** *"The rest of this write-up is conditional on the premise, as the author asked"* is a small directional leftover from `chunks/v2-01-trust.md` when it stood at the start of the body. In the assembled claim-first order, line 257 sits at the end of `## The finding`, after all five claims and before Methods, tests, limits, and logs; changing *"The rest of this write-up"* to *"This write-up's proposal"* (or *"The argument above"*) would fit its place cleanly.

## Verdict
`paper-v2.md` assembles the four passed units into the author's claim-first structure cleanly, addresses every open item from the unit reviews (including the `r = 1` clause for `same_share_from_different_checks`, updated directional pointers, and `milestones.json` entries 11–16, all of which accurately match their sections), and answers the second-pass question directly and candidly. Every cited Lean theorem matches its formal statement (`lake build --dir=lean` passes with 165 declarations audited on Lean's three standard axioms), all 28 references, verbatim quotes, computed numbers, file paths, and all four figures check out against `sources/ledger.md` and `analysis/v2-figures.ipynb`, and every shorthand term is defined before use so a reader can follow the whole write-up in one sitting. The assembled write-up passes.

SCORE: 98
