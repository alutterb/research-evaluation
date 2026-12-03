# Response to the round 1 review of the section on trust

Review: `reviews/v2-01-trust-round1.md`, score 86.

## Wrong

1. **An audit of passed results does not measure the miss rate.** The reviewer is right, and the mistake was in the reasoning and in no theorem. The section now separates two ways of getting the number. One measures its parts, and the miss rate can only be measured on results known to be wrong. The other, which the section now calls an audit, counts the wrong results among those that passed, and gives the share of passed results that are wrong for that producer, guardrail and kind of case. The reviewer's example is now a theorem, `same_share_from_different_checks` in `lean/ResearchEvaluation/Trust.lean`: a check that passes everything on a producer wrong 1 time in 100, and a check that misses a tenth on a producer wrong 10 times in 109, both leave 1 passed result in 100 wrong. The third record in the list of guardrails says the same. The rule of three is also stated for a miss rate measured on results known to be wrong.

## Needs a qualification

1. **The producer has to stay the same too.** Added. The price is now paid once for a producer, a guardrail and a kind of case, and the paragraph says that a new model owes the audit again. The limits at the end of the section repeat it.
2. **Detection of a flaw is not an editorial decision.** Added: the miss rates are those obtained "if a review that does not detect the flaw is counted as a pass".
3. **Right results wrongly turned away.** Added after the rule: it takes the person's check to turn away no right result, and the value of any it does turn away is a further cost that puts the line higher. The second half is a new theorem, `signature_line_rises_with_cost`.
4. **"A model from another maker".** Replaced in the list by "another model whose mistakes have been shown to differ from the producer's". The plan's list keeps the older wording, since the plan stays as it passed.

## Wants more

1. Taken. The sentence under the table now names the second, third and fourth columns.
2. Taken. The note in Figure 2 sits higher and clear of the dotted line.

## Also changed

"Half as sharp an audit needs twice the run" said more than `rule_of_three_imperfect_audit` proves, which is that the longer run is enough. The sentence now says that the run that is enough is twice as long.
