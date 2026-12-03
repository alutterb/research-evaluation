# Response to the round 1 review of the second-pass plan

Review: `reviews/v2-00-plan-round1.md`, score 84.

## Wrong

1. **The second check had no pass rate of its own.** The reviewer is right, and the fault was in the theorems as much as in the sentence. The Lean proofs were accepted, and what they proved was true, but the statement did not model the case the plan described. `lean/ResearchEvaluation/Trust.lean` now gives the second check two numbers: m₂, the share of the first check's misses that it also misses, and r₂, the share of right results that it passes. `second_check_helps_iff` proves that it leaves no larger a share of wrong results exactly when m₂ ≤ r₂. `second_check_copy` now covers a second check that passes wrong and right results equally readily. `fewer_shared_misses_lower_error` is stated for second checks with the same r₂. The plan's sentence says the same, and adds the evidence the reviewer pointed to on right results: 75.6% of the models' reviews of published articles recommended major revision or rejection [LLM-review].
2. **Sixty years.** Fixed. The row now names the years, 1953 to 2023.

## Needs a qualification

1. **What the rule of three assumes.** Added to claims 2 and 4 and to the Math list: results drawn independently, and an audit that catches every wrong result it looks at. The case of an audit that misses some is now a theorem, `rule_of_three_imperfect_audit`, and claim 2 gives the run that is then enough (3N/a when the audit catches a share a). Claim 4 now speaks of a run fixed in advance. Claim 2 no longer says the number follows from the miss rate alone.
2. **The line rises for fixed k and s.** Added to claim 3 and to the Math list.
3. **A result comes to need fewer hours.** Added to the `Demand.lean` summary.

## Wants more

1. Taken. Claim 1's falsifier is now the field-level one alone. The cell says that a correction of a result by the author would take away this project's record as support, and would not refute the claim.
2. Taken. The last section now gives the range of the total in place of "held steady".

## Also changed

The lower bound on audits is sharper. `too_few_audits` now proves that a clean run is still more likely than one in twenty while p·n ≤ 2.9·(1 − p), which for an error share of 1 in N is every run up to 2.9·(N − 1). The earlier version stopped at about N. Claim 2 and the Math list use the new bound.

The section "Predictions registered here" is unchanged, word for word, from the version committed before this review.
