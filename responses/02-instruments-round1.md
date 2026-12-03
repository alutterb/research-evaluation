# Response to the round 1 review of section 2

Review: `reviews/02-instruments-round1.md`, score 84.

An earlier attempt at this round produced no review, for the reason given in `responses/01-signal-round1.md`: the reviewer used its whole output allowance on thinking and wrote nothing. The chunk was not changed between the two attempts.

## Wrong

1. **The learning result was proved for one person and stated for everyone.** The reviewer is right, and the fix changes the section's advice.
   - The learning paragraph now speaks of one person's L. It concludes only that a person who can learn the paper for less than a / β never prefers to guess.
   - The reviewer's counterexample is now a theorem, `costly_learner_guesses` in `lean/ResearchEvaluation/Signal.lean`. For a person whose learning cost is at least what the credential is worth, learning gains nothing, and while the credential is worth more than a / β an unprepared attempt gains something. The text uses the white paper's high school student as the example.
   - `prefers_learning_iff` (new) gives the exact line for people in between: learning first is better than an unprepared attempt exactly when L is below (1 − β) · W + a.
   - The text now says which result does which job. The learning result covers people who can learn the paper cheaply. For people who would need more than the whole prize to learn it, deterrence is still needed, and that takes a / β at least as large as the prize.
   - The advice to a venue changed with it. The old text said a venue needs guessing to be a worse deal than learning. The new text says it needs a / β at or above the prize, and then says what a weaker exam still does: with free entry the credential is worth a / β, and everyone who can learn the paper for less than that learns it.
   - The section's second paragraph now asks its second question of one person at a time.
   - The comment above `learning_beats_guessing` in the Lean file no longer says "Nobody is left who prefers to guess".

## Needs a qualification

1. **The cap of five.** Changed in the table and in the paragraph after it. The cap costs nothing for an author's first five papers and stops only the sixth and later. Inside it every author has the same five slots whether or not they understand their papers, which is why it cannot tell the two groups apart.
2. **Exposition is more than polished prose.** The row is now "Rejection for poor exposition", the working group's own words. Its cost column says the cost is close to nothing for the prose, and more where reviewers judge whether the technical argument can be followed.
3. **What the AUC compares.** The text spells the abbreviation out and says the pairings are every own-paper score against every unfamiliar-paper score, across all the participants, with a tie counted as half. The ledger now quotes the paper's own description of the number, and has a checked reference for what such a number means, [Hanley-McNeil], of which only the abstract was read.
4. **Authors who fail by mistake.** Added as a theorem and a paragraph. If a person who has learned the paper passes with probability γ, at least as large as β, the learning result holds with γ · a / β in place of a / β (`learning_beats_guessing_with_failures`, new). The text gives the size in the section's running example: with one prepared person in five failed, five days become four. "What this does not show" ties the prototype's 20% to this.

## Wants more

1. Done. Scores run from 0 to 100, and the ledger quotes the table caption that says so.
2. Done. "What this does not show" now says that the participants were recruited from institutions in one city, came mostly from cognitive science and computing, and were mostly PhD students.
3. Done. The text now says understanding is one of the two things the white paper names.

## Also changed

- "What this does not show" said that the prototype's paper reports no value for β. It now says the paper gives no number for β and that the one error rate it states runs the other way. The paper's figure shows a curve of error rates across cut-offs, and its text states only the one.
- The sentence about the five-day example said that anyone who can learn the paper in under five days does better by learning it. The theorem gives less than that, so the sentence now says such a person never does better by guessing.
- `analysis/figures.ipynb` gained the line for the four-day figure, and a cell with the year-on-year growth in arXiv's October submissions, which a forecast in section 7 uses.
- The ledger gained [Gneiting-Raftery], which section 4 cites for the scoring rule. This section does not use it.
