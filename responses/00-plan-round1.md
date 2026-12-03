# Response to the round 1 review of the plan

Review: `reviews/00-plan-round1.md`, score 86.

## Wrong

1. **The Amdahl prose did not match the theorems.** Fixed. The paragraph now states the case the theorems prove: the human steps stay at human speed, the speedup is below 1/f, and the human share climbs toward 1 as the rest gets faster. The reviewer's other case is now a theorem as well. If the human steps get u times faster, the cap is u/f (`speedup_both_lt_cap`, added to `lean/ResearchEvaluation/Bottleneck.lean`).

## Needs a qualification

1. **Signaling hypotheses.** Added. The paragraph now says the prize is paid in proportion to the chance that a holder is skilled, that the skilled people already hold the credential, and that faking costs less than the prize. The Math list repeats the last condition.
2. **Interviews are not cheap by hand.** Added. The table row now says the journal interviews a subset, and gives the 25 to 30 hours for 10 papers.
3. **The three-hour figure.** Replaced with the source's own words, the average, and what it was an average over.
4. **Where AI supplies a checked claim alone.** Added: formal and computational fields. Elsewhere it supplies only the manuscript.
5. **Fixed human time per result.** Added to the budget statement.

## Wants more

1. AUC is now explained where it first appears.
2. The Spence sentence now names both groups.

## Also changed

Three theorems that later chunks need were added while the Lean files were open: `learning_beats_guessing` and `exam_credential_value` in `Signal.lean`, and `humanHours_kept_iff` in `Bottleneck.lean`. The Math list names the first and the last.
