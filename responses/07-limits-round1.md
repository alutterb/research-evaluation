# Response to the round 1 review of section 7

Review: `reviews/07-limits-round1.md`, score 84.

## Wrong

1. **Measurement 1 counted people who learn the paper as if they had passed unprepared.** The reviewer is right, and the section contradicted itself on this. Section 2's β is the chance of passing without having learned the paper. The measurement as written paid non-authors to pass with an AI and called the pass rate β, although the same section says that a person who studies a paper with an AI tutor until they can answer alone has learned it. The measurement now says that the raw count is not yet β, and gives the two ways the reviewer names to separate the cases: allow so little time that learning is out of reach, or have an expert question each person who passes and count only those who cannot answer. It adds that the time taken by those who did learn is a measure of L. The third bet keeps the event it had when it was placed, a paper that reports how often non-authors trying to pass got through. The text no longer calls that event "measurement 1". It says the bet is on the count that measurement 1 starts from, and that the count becomes β only if the study separates passing unprepared from learning.
2. **A trial of interviews was called the current filter.** The reviewer is right. The costs of the current filter are now the two the reviewer names: the share of submissions rejected without review at one journal, which went from about 6% to about 53%, and the 4.5 invitations it takes to get one review. The interviews are now described as what they were, a trial of checking understanding by hand, with the journal's own figure and its words "not scalable".
3. **The statement about human reviewers was not in the ledger.** The reviewer is right that the ledger did not support it. We had read only the abstract and the authors' summary. We have now read the paper in full, and the ledger entry for [LLM-review] says so and quotes it. The paper confirms the point in its own words: "none of the reviews underwent expert assessment". The section now quotes that.

   Reading the paper changed more than this sentence. See "Also changed".

## Needs a qualification

1. **Measurement 2.** It now says that the split of hours before AI gives f, and that the hours the human steps take per usable result afterwards show whether those steps stayed at a person's speed. If they did, the cap is 1/f. If AI made them u times faster the cap is u/f (`speedup_both_lt_cap`), and the growth needed to keep human hours is above 1/f (`shortened_steps_raise_threshold`).
2. **Credit against an AI baseline is not all of vision.** The sentence now says that it would be evidence that the part of vision a bet can test had been handed over, and that it would say nothing about deciding what the loop is for or about payoffs that take decades.
3. **The ambiguous "this".** The sentence now names what is unmeasured: how cheap it has become to produce a paper without doing the work in an experimental field, and how often the experiments behind a paper were not run.

## Wants more

1. Done. The paragraph on the weaker form now says why it is an objection. When AI takes over a human step, a usable result needs less human time, and the growth in results needed to keep human hours rises above 1/f. The theorems cited are `humanHours_kept_iff_shortened` and `shortened_steps_raise_threshold`, the two that describe AI shortening the human steps. We used them in place of `humanHours_kept_iff`, which the reviewer suggested, because that one holds the human time per result fixed.
2. Done. The paragraph on baselines now says that a bettor who can question the same model beforehand can pick the questions it gets wrong, so someone other than the bettor has to choose the questions and put them to the model.

## Also changed

- **The evidence on AI as a reviewer is now given as mixed.** The paper behind [LLM-review] says of its own models that they "were not the most expensive or largest models available". It also cites a study we had not seen: 45 scientists rated 2,960 criticisms from human and AI reviews of 82 papers, and one AI reviewer scored above each paper's top-rated human reviewer on a combined measure. That study still places AI reviewers "as complements to, not substitutes for, human reviewers". It is in the ledger as [Kim]. We read its abstract only, and the ledger says so. Section 7 now reports both studies and says that section 3's statement, that AI does not yet do the checking, is safer as a statement that it does not yet do it alone. Section 3 has passed and stays as reviewed. The same correction will be made to its paragraph in the assembled write-up.
- `sources/ledger.md`: the entry for [LLM-review] gained the passages from the full paper, and [Kim] is new. `loop/check_quotes.py` finds all the new quotations in the saved copies.
