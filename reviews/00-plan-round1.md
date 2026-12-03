
> reviewer · google/gemini-4-neon

→ Read chunks/00-plan.md
→ Read input/white-paper.md
→ Read sources/ledger.md
→ Read reviews/00-plan-round1-lake-build.txt
✱ Glob "**/*" 100 matches
→ Read lean/Audit.lean
→ Read lean/ResearchEvaluation.lean
→ Read lean/ResearchEvaluation/Signal.lean
→ Read lean/ResearchEvaluation/Bottleneck.lean
→ Read lean/ResearchEvaluation/Direction.lean
→ Read lean/ResearchEvaluation/Expertise.lean
→ Read README.md
→ Read analysis/data/arxiv_monthly_submissions.csv [offset=1, limit=50]

$ lake build --dir=lean
ℹ [18261/18263] Replayed Audit
info: Audit.lean:46:0: axiom audit: 45 declarations checked, all depend only on [propext, Classical.choice, Quot.sound]
info: Audit.lean:53:0: 'ResearchEvaluation.credibility_antitone' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:54:0: 'ResearchEvaluation.imitation_pays_below' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:55:0: 'ResearchEvaluation.imitation_loses_above' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:56:0: 'ResearchEvaluation.value_eq_fake_cost' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:57:0: 'ResearchEvaluation.credibility_eq_cost_over_prize' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:58:0: 'ResearchEvaluation.exam_deters_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:61:0: 'ResearchEvaluation.speedup_lt_cap' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:62:0: 'ResearchEvaluation.speedup_tendsto_cap' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:63:0: 'ResearchEvaluation.humanShare_strictMono' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:64:0: 'ResearchEvaluation.humanShare_tendsto_one' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:65:0: 'ResearchEvaluation.resultsBought_le_cap' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:66:0: 'ResearchEvaluation.humanPay_le_budget' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:67:0: 'ResearchEvaluation.humanPay_antitone_in_compute' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:68:0: 'ResearchEvaluation.humanPay_free_compute' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:69:0: 'ResearchEvaluation.results_gain_le' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:72:0: 'ResearchEvaluation.brier_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:73:0: 'ResearchEvaluation.honest_is_best' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:74:0: 'ResearchEvaluation.honest_is_uniquely_best' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:75:0: 'ResearchEvaluation.beats_consensus_iff_closer' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:78:0: 'ResearchEvaluation.edge_replace_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:79:0: 'ResearchEvaluation.edge_replace_antitone' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:80:0: 'ResearchEvaluation.edge_multiply' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:81:0: 'ResearchEvaluation.edge_multiply_strictMono' depends on axioms: [propext, Classical.choice, Quot.sound]
Build completed successfully (18263 jobs).

→ Read analysis/data/arxiv_monthly_submissions.csv [limit=60, offset=375]
## Wrong
1. **The Amdahl prose does not match the Lean theorems it cites (line 17).** Line 17 assumes AI "does not speed up those other steps nearly as much," then claims that if a share `f` is of that kind, "however fast the rest becomes, usable science speeds up by less than 1/f, and nearly all of the remaining time is human time," citing `speedup_lt_cap` and `humanShare_tendsto_one`. Both clauses miss the Lean theorems: if AI speeds up the human steps by even a small factor `s_h > 1` (say `2x` vs. `100x`), speedup can approach `s_h / f` and exceed `1/f`; `speedup_lt_cap` assumes the share `f` stays completely at human speed (`s_h = 1`, as line 47 states correctly). Likewise, "nearly all of the remaining time is human time" holds only as the speedup of the rest grows without bound (`humanShare_tendsto_one`), not for every finite speedup. Match line 17 to line 47 (or note that if human steps speed up by `s_h`, the cap scales to `s_h / f`).

## Needs a qualification
1. **Missing hypotheses and dilution mechanism in the signaling claims (lines 15, 45).** Line 45 omits the Lean hypothesis `0 < c < V` required by `value_eq_fake_cost` and `credibility_eq_cost_over_prize` (if `c ≥ V`, no imitators enter, the credential stays worth `V`, and `c / V` is not a valid share when `c > V`). Line 15 says the prize "goes to whoever shows the credential," omitting that `Signal.lean` pays the prize in proportion to credibility `h / (h + l)`—which is why imitators lower the value at all—and assumes `h > 0` real holders remain in the pool (which requires holding the credential to cost them no more than `c`, or they exit too). Fix by adding "when faking costs less than the prize" in line 45 and stating in line 15 that the payout scales with the chance a holder is skilled while skilled holders stay in the pool.
2. **Manual interviews in `[TMLR-2026]` are cited under "at low cost" (line 35).** In the ledger, `[TMLR-2026]` explicitly states that manual interviews took 25–30 hours for 10 papers, "which is not scalable," which is why TMLR restricts them to a triaged subset. Add "for a triaged subset (since manual interviews alone are not scalable)" so the row does not overstate `[TMLR-2026]`.
3. **Compute figure from `[OpenAI-math]` omits both the average and the unit (line 15).** "Down to about three hours of compute" is ambiguous without the unit and broader than the source, which reports that the *average* result in OpenAI's math release from an internal model used "the equivalent compute of roughly three hours of ChatGPT Pro thinking." Add "averaged roughly three hours of ChatGPT Pro-equivalent compute for OpenAI's released math results."
4. **Scope of "AI now supplies the first one alone" (line 27).** Receipt 1 ("a checked claim") includes independent reruns and replications as well as proof assistants. AI can supply a checked claim alone in formal and computational fields (such as Lean math), not in empirical fields that require physical replication, where AI currently supplies only an unchecked manuscript. Add "in formal and computational fields" (or note that elsewhere AI supplies only the paper).
5. **Fixed human-time cost per result in the budget theorems (line 48).** `humanPay_antitone_in_compute` and `results_gain_le` hold the human-time cost per result `h` fixed. Adding "for a fixed human-time cost per result" keeps this consistent with line 17, which also highlights work that lowers `h` (under which results bought can rise past `1/f`).

## Wants more
1. **Define `AUC` before using it (line 35).** A reader coming straight from the white paper may not know what "AUC 0.90" measures; a short gloss (e.g., a 90% chance of scoring an author above a non-author, where 50% is chance) makes the table immediately readable.
2. **Clarify the group antecedent in the Spence sentence (line 15).** Line 15 refers to "the second group from copying the first" after naming only "the group that lacks the quality" (and in `[Spence]`, group 1 is the low-productivity group copying group 2). Saying "the group that lacks the quality from copying the one that has it" avoids ambiguity.

## Verdict
This is a strong, clear plan: the central thesis is sharp, the three-receipt system extends the white paper cleanly, the evidence table is candid about what is weak or unmeasured, and the Lean project builds cleanly under `Audit.lean` with no extra axioms. It needs one short pass to fix the mismatch between line 17 and the Amdahl Lean theorems (`speedup_lt_cap`, `humanShare_tendsto_one`) and to add the small qualifying clauses on `Signal.lean`, `[TMLR-2026]`, and `[OpenAI-math]`. Once those are tightened, the plan is ready to guide the rest of the write-up.

SCORE: 86
