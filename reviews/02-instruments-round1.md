
> reviewer · google/gemini-4-neon

→ Read chunks/02-instruments.md
→ Read reviews/02-instruments-round1-lake-build.txt
→ Read chunks/00-plan.md
→ Read chunks/01-signal.md
→ Read input/white-paper.md
✱ Glob "lean/**/*" 100 matches
→ Read sources/ledger.md
→ Read lean/ResearchEvaluation/Signal.lean
→ Read lean/Audit.lean

$ lake build --dir=lean
ℹ [18261/18263] Replayed Audit
info: Audit.lean:46:0: axiom audit: 80 declarations checked, all depend only on [propext, Classical.choice, Quot.sound]
info: Audit.lean:53:0: 'ResearchEvaluation.credibility_antitone' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:54:0: 'ResearchEvaluation.more_imitators_lower_value' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:55:0: 'ResearchEvaluation.value_without_skilled' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:56:0: 'ResearchEvaluation.value_without_imitators' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:57:0: 'ResearchEvaluation.more_prize_more_imitators' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:58:0: 'ResearchEvaluation.imitation_pays_below' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:59:0: 'ResearchEvaluation.imitation_loses_above' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:60:0: 'ResearchEvaluation.value_eq_fake_cost' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:61:0: 'ResearchEvaluation.credibility_eq_cost_over_prize' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:62:0: 'ResearchEvaluation.exam_deters_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:63:0: 'ResearchEvaluation.exam_credential_value' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:64:0: 'ResearchEvaluation.exam_attempt_gains_nothing' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:65:0: 'ResearchEvaluation.learning_beats_guessing' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:66:0: 'ResearchEvaluation.protected_prize_grows' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:69:0: 'ResearchEvaluation.speedup_lt_cap' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:70:0: 'ResearchEvaluation.lower_share_higher_cap' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:71:0: 'ResearchEvaluation.speedup_tendsto_cap' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:72:0: 'ResearchEvaluation.speedup_both_lt_cap' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:73:0: 'ResearchEvaluation.humanShare_strictMono' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:74:0: 'ResearchEvaluation.humanShare_tendsto_one' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:75:0: 'ResearchEvaluation.resultsBought_le_cap' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:76:0: 'ResearchEvaluation.humanPay_le_budget' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:77:0: 'ResearchEvaluation.humanPay_antitone_in_compute' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:78:0: 'ResearchEvaluation.humanPay_strictAnti_in_compute' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:79:0: 'ResearchEvaluation.humanPay_free_compute' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:80:0: 'ResearchEvaluation.results_gain_le' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:81:0: 'ResearchEvaluation.humanHours_ratio' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:82:0: 'ResearchEvaluation.humanHours_kept_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:85:0: 'ResearchEvaluation.brier_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:86:0: 'ResearchEvaluation.honest_is_best' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:87:0: 'ResearchEvaluation.honest_is_uniquely_best' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:88:0: 'ResearchEvaluation.beats_consensus_iff_closer' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:89:0: 'ResearchEvaluation.credit_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:90:0: 'ResearchEvaluation.credit_pos_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:91:0: 'ResearchEvaluation.credit_copy_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:92:0: 'ResearchEvaluation.credit_honest' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:93:0: 'ResearchEvaluation.credit_le_honest' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:94:0: 'ResearchEvaluation.credit_le_zero_of_true_baseline' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:97:0: 'ResearchEvaluation.edge_replace_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:98:0: 'ResearchEvaluation.edge_replace_antitone' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:99:0: 'ResearchEvaluation.edge_multiply' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:100:0: 'ResearchEvaluation.edge_multiply_strictMono' depends on axioms: [propext, Classical.choice, Quot.sound]
Build completed successfully (18263 jobs).

✱ Grep "greCAPTCHA|exam|TMLR|STOC|256|Simons" in analysis/figures.ipynb · 10 matches
→ Read analysis/figures.ipynb [limit=100, offset=900]
## Wrong
1. **The `learning_beats_guessing` takeaway jumps from one person with low learning cost $L$ to everyone at the venue (lines 49–51).** The theorem proves that *a person* whose learning cost $L$ is below $a / \beta$ never prefers to guess. From that, the prose concludes "nobody is left who prefers to guess," "In the model, everyone who then passes has learned it," and "This changes what a venue should aim for. It does not need an exam that no outsider can pass. It needs guessing to be a worse deal than learning the paper." That fails as soon as potential examinees have different learning costs. For an outsider who lacks the background to learn the paper cheaply—such as the white paper's high schooler generating a math thesis—$L$ exceeds both $a / \beta$ and the prize $V$. When $a / \beta < V < L$, learning pays less than nothing while guessing still pays $\beta W - a > 0$, so outsiders keep guessing and dilute the credential down to $a / \beta$ just as in `exam_credential_value`. The learning condition ($L < a / \beta$) turns capable insiders (like a researcher who used AI to draft a paper in their field) from guessers into learners; stopping high-$L$ outsiders from guessing still requires the deterrence condition ($a / \beta \ge V$).

## Needs a qualification
1. **A submission cap of five does not cost both groups something on every paper (line 16, line 23).** Saying the cap costs "One of the slots, the same for everyone" and "costs something" about the same for both groups ignores that a cap of five imposes no cost at all on anyone submitting five or fewer papers, and binds a spammer trying to submit dozens of papers more than a researcher writing two. The Spence conclusion still holds *within* the cap: every person gets the same five slots regardless of understanding, so the cap limits volume per author without separating fakers from authors who understand on papers 1 through 5.
2. **Rejection for unclear exposition vs. polished prose (line 15).** `[Simons-TCS]` Action 3.4 targets "poor exposition," which in theoretical computer science includes the clarity of proofs and technical arguments, whereas `[Kusumegi]` measured text readability and "polished prose." The cost to a faker is close to nothing only insofar as reviewers judge prose polish rather than whether the underlying technical exposition makes sense.
3. **"90% of pairings" for AUC is slightly ambiguous (line 33).** Because each participant took two exams, "pairings" can be read as within-person pairs (each researcher's own paper against their own unfamiliar paper). ROC AUC compares *all* own-paper scores against *all* unfamiliar-paper scores across the dataset (counting ties as half). Adding "across all own-paper against unfamiliar-paper pairings" removes the ambiguity, and spelling out AUC once (or calling it a separation score) would keep every abbreviation defined before use.
4. **Effect of author false failures on the Learning model (line 49 vs. line 55).** Line 49 explicitly assumes a prepared person always passes, and line 55 reports that greCAPTCHA misclassified about 20% of actual authors as non-authors. A brief note connecting the two—that a realistic false-fail rate lowers the payoff of learning and tightens how strong the exam has to be before learning beats guessing—would keep the two sections aligned (staying in prose unless a matching Lean lemma is added).

## Wants more
1. **Score scale for greCAPTCHA (lines 33–35).** The raw scores (49.7, 27.2, 1.3, 51, 50.6, 53.1) have no stated maximum, so a reader cannot tell whether 50 is near perfect or half credit. Add the scale if the paper states it.
2. **Sample scope in "What this does not show" (lines 55–63).** The 31 participants in `[greCAPTCHA]` were mostly PhD students from cognitive science and computing in Pittsburgh, which is worth a clause alongside the other study limits.
3. **White paper paraphrase (line 51).** Line 51 says "The white paper names understanding as what is left for people [WP]," whereas `[WP]` names understanding and vision. Calling it "one of the two things left for people" is slightly more faithful.

## Verdict
The chunk is clear, well-structured, and carefully checked against the ledger and the passing Lean build, with a very useful comparison table and a candid "What this does not show" section. It needs one substantive fix: the Learning subsection overstates what `learning_beats_guessing` gives a venue by treating a single-person condition ($L < a / \beta$) as enough to stop outsiders whose learning cost is much higher, when stopping them still requires deterrence ($a / \beta \ge V$). Tightening that argument along with the small qualifications on the submission cap, exposition vs. prose, and AUC pairings will put the chunk in strong shape to pass.

SCORE: 84
