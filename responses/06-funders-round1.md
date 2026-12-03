# Response to the round 1 review of section 6

Review: `reviews/06-funders-round1.md`, score 82.

## Wrong

1. **The prize and the cost of faking were run together.** The reviewer is right, and this changes what the section claims for universities. The white paper's fear is that knowing things is worth less to employers. In the model of section 1 that is the prize V. What AI does to unsupervised coursework is lower the cost of faking, c. The section now says so before anything else, takes the cost of faking first, and calls examinations the repair for that and only that. A new paragraph says plainly that examinations do not touch the white paper's own fear: a degree that nobody fakes is worth exactly the prize (`value_without_imitators`), so if the prize falls the degree falls with it. On whether the prize shrinks the write-up has only section 3's conditional argument, and the paragraph says we do not know how the work graduates are hired for divides between results that need a person's understanding and results with a cheap test. The section's opening now says the answer for universities is partial.
2. **Assumption and conclusion were reversed.** The reviewer is right. The model takes the cost of faking as given. "What this does not show" now says that AI having made unsupervised degrees cheap to fake is an assumption we did not measure, and that what follows from the model is only that such a degree is then worth less. The paragraph in the body is worded the same way.

## Needs a qualification

1. **Bets in a proposal are partly in the grantee's hands.** The bullet now says that at the proposal stage little is out of the bettor's hands, since the work has not been done, and that even an independent reproduction depends on how carefully the grantee works and shares materials. It gives the two ways out the reviewer names: place the bets when the work is released, or accept that the score pays for making the work reproducible as well as for foreseeing it. It now says the bets are kept out of the first decision to fund, and that a renewal that goes to the best scores is still not a reward in proportion to credit.
2. **Conditions on the answer to the third question.** The paragraph now says the answer holds in the model of section 3, with the human time per usable result fixed. It adds the two things that make the 1/f growth harder to reach. A funder that holds its budget gets there only when compute is free (`humanPay_strictAnti_in_compute`, `humanPay_free_compute`). And if AI also shortens the human steps, the growth needed is larger. That last statement is a new theorem, `hours_threshold_strictAnti` in `lean/ResearchEvaluation/Bottleneck.lean`: the threshold (g + h) / h rises as h falls. The reviewer's exact figure for it, u / f, is not stated in the text because it is not proved.
3. **The closed loop also challenges understanding.** The pointer to section 7 now says that the harder case is one where AI does the choosing as well and builds on results that no person has understood.
4. **Two overreaches on the $15 million effort.** The sentence on who is already paying now matches section 3: two AI companies, one of which released the mathematical results, have committed funding and resources. The bullet on the effort says "in funding and resources" and that two of its three funders are AI companies. The limit on the funding figures is now restricted to the national figures from [HERD].

## Wants more

1. Done. The second change now says the first two receipts are how a funder would see that the checking, replicating, formalizing and explaining was done.
2. Done. The text now says that all 31 participants were researchers, so the study's comparison is between researchers inside and outside a paper's field and does not compare trained academics with newcomers.

## Also changed

- The Lean project gained one theorem, `hours_threshold_strictAnti`, and `lean/Audit.lean` lists it. The build now checks 91 declarations.
