# Response to the round 1 review of section 1

Review: `reviews/01-signal-round1.md`, score 86.

An earlier attempt at this round produced no review. The reviewer tried to run Python to recompute the arXiv numbers, and its tool setup allows only `lake build`. The reviewer's instructions now say which tools it has (commit "Reviewer: say which tools it has"). The chunk was not changed between the two attempts.

Correction, added after the first attempt at section 2 ended the same way: the refused Python call was not what ended that run. The reviewer tool's session record shows that in both runs the reviewer's last step used all 32,000 of its output tokens on thinking and had none left to write the review. `loop/review.sh` now raises that cap to the model's own limit of 65,536.

## Wrong

1. **`credibility_antitone` did not prove the sentence that cited it.** Fixed. The sentence says that every added imitator lowers the worth of the credential. That is now its own theorem, `more_imitators_lower_value` in `lean/ResearchEvaluation/Signal.lean`: for a positive prize, a positive number of skilled holders and l₁ < l₂, the credential is worth strictly less with l₂ imitators than with l₁. It is listed in `lean/Audit.lean`, and the sentence cites it.

## Needs a qualification

1. **Why counting more papers fails.** Added. Asking for more papers does raise the cost of faking. It raises the cost by the same factor for people who have the skill, and Spence's condition is that a signal separates two groups only when it costs the less able group more. The paragraph also says that more papers mean more reading for the people who judge them.
2. **The model's conditions.** Added in three places. The headline statement and the paragraph "The prize drops out" now carry "as long as faking costs less than the prize". The model's set-up says h is above zero. "What this does not show" says that the number of skilled holders is held fixed, that the model does not ask whether they keep earning a credential that is worth only c, and that with no skilled holders the credential is worth nothing (`value_without_skilled`, new).
3. **The three-hour figure.** Qualified. The text now says it is the company's own estimate, that it counts computing only, that it leaves out the people who chose the problems and ran the model, and that the post does not say whether failed attempts are included or how large an average result is. The heading no longer says a result "costs hours". The ledger entry quotes the sentence before the figure, which is all the post says about how it was estimated.
4. **The editor's time.** Added: 20 to 25 hours in total for 8 papers, so the thirty-minute conversations were a small part of the cost.
5. **"Require" was too strong.** Changed to "go with".

## Wants more

1. Done. The text now says what arXiv, bioRxiv, SSRN, TMLR and an LLM are where each first appears.

## Also changed

- `credit_le_zero_of_true_baseline` was added to `lean/ResearchEvaluation/Direction.lean` for a later section. This section does not use it.
- The ledger gained three quotations that later sections use: who took part in the greCAPTCHA study, the journal's sentence about automating its interviews, and the editor's full sentence about the hours.
