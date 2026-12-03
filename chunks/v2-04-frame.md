# The frame

This chunk holds the parts of the write-up that stand around the sections: the title, the abstract, the table of claims, the predictions and how they came out, the log of decisions, the standing prediction, who answers for what, and how to rerun everything. Each part is a level-2 heading below, and `loop/assemble_v2.py` puts them in their places.

## Title

The structure asks for the headline claim as one sentence, and for three options.

1. **When a machine's results can be trusted, value the result by its checks and its uses, and credit the person for the question, the signature and the use.**
2. Trusted machine results need two accounts: one for what a result is worth, one for what a person added.
3. A paper did two jobs, and trusted machine results split them: the result is worth its checks and uses, and the person is credited for asking, signing and using.

The assembled write-up uses the first. `[AUTHOR NEEDED: the author's choice among the three, or a title of the author's own. The choice changes no claim.]`

## Byline

*Written by an AI model and reviewed by a second AI model, on a question and a redirection set by the white paper's author. The part on accountability says who did what. No person's signature is on record for any result in it.*

## Abstract

If a model's results can be trusted, meaning that the share of wrong ones among those that pass its checks is known and small enough for the use, then a result can be valued by its checks and its uses with no person involved, and a person is credited for three additions: the question they registered before the answer existed, the results they signed for and what they did with them. The work is exploratory, resting on an argument, arithmetic proved in Lean and the record of one project, in which a machine checked every theorem and none of the author's 17 directions corrected a result; of its two predictions registered in advance, the one that was tested held, which was that with every proof passing the reviewer would still find prose that said more than the checked thing it cited. The claims replace a first write-up whose central problem the author set aside after it had come through 18 rounds of machine review and passed, and they have been tested only by the writing model and a second model, which filed 6 points as wrong in its 8 rounds on the plan and the three sections, all since fixed; we know of no person outside the project who has tested them. They stop holding where no check has a known miss rate, and outside formal proof we found no guardrail on research with a miss rate that is both known and low; nothing in them shows that the three additions must stay with people.

## The claims

In claim 3, p is the chance that a result is wrong after it has passed its checks, k is the share of those wrong results that a person's own check would catch, and s is what that check costs, counting the value of any right result it wrongly turns away.

| | Claim | Evidence | What would show it false | Status |
|---|---|---|---|---|
| 1 | Once a model's results can be trusted, a result should be valued by its checks and its uses, with no person required, and a person should be credited for three additions: the question, the signature and the use | The argument of the part on two accounts; [Pollack], [Rudner], [ICMJE]; this project's own record (Figure 1) | A field that acts on trusted machine results, with outcomes no worse, while no person chooses the questions, signs or decides the use | Partial. An argument and one project's record |
| 2 | "Trusted" is a number with a price. The number is the share of passed results that are wrong, and it follows from the producer's error rate and from how often the check passes wrong results and right ones. For results drawn independently and an audit that catches every wrong result it looks at, a clean run of 3N audited results is enough to rule out, at the one-in-twenty standard, that 1 result in N or more is wrong, and a clean run of 2.9·(N − 1) or fewer is not | `errorAfterCheck`, `rule_of_three`, `too_few_audits`, `rule_of_three_imperfect_audit`; [Eypasch]; [Kim-errors] | As arithmetic it cannot be false. It stops describing a real check if the audited results differ from the rest, or if the audit shares the producer's mistakes | Supported, as arithmetic. Outside formal proof we found no guardrail on research with a miss rate that is both known and low |
| 3 | A person's own check of a trusted result costs less than the loss it prevents exactly when a mistake would cost more than s / (p·k). For a given s and k that line rises as the checks improve, and the check of a person who would catch nothing never pays | `signature_pays_iff`, `signature_line_rises`, `signature_line_rises_with_cost`, `signature_without_checking_never_pays`; [Bainbridge], [Studio] | The arithmetic cannot be false. It counts expected cost only, so it is the wrong rule wherever a signature is wanted for another reason. It would say little if measured values put the line below nearly every result in a field | Supported, as arithmetic. We found no measurement of p, k or s for research results |
| 4 | A person's account can be kept in records that are slow to build. For an outcome the person cannot influence, a question earns expected credit only where the person's forecast is closer to the truth than a model's. A signer whose signed results are wrong 1 time in N or more has less than a one-in-twenty chance that a run of 3N of them, fixed in advance, drawn independently and audited without misses, comes out clean | `credit_pos_iff`, `credit_copy_zero`, `rule_of_three`; [Gordon], [Si-2025] | People's credit against a model's forecasts averaging zero or less over many questions. Signing records that do not predict later failures | Partial. The arithmetic is proved. The records are a proposal and untested |
| 5 | What people are paid for research is the spending on results times the share of a result's cost that is people's time. If buying responds no more than in proportion when results get cheaper, and that share does not rise, people's total pay cannot rise | `pay_eq_share_mul_spending`, `pay_not_rise`, `share_rises_iff`; [Bloom-Griffith], [Hall-VanReenen], [NCSES-RD], [Bloom] | The arithmetic holds in a model with one kind of result and a steady response of buying to cost. It fails as a description if cheaper results open kinds of research nobody bought before. A measured response well above proportional would make the pessimistic case moot | Supported, as arithmetic. Two studies of firms put the response at or under proportional. We found no measurement of how the people's share moves when a machine does the producing |

### Words used below

- The **first write-up** is `paper.md`, which this text replaces. The **second pass** is the work reported here, begun after the author redirected the loop.
- A **guardrail** is a check on a result that is run by something other than whatever produced the result.
- The **miss rate** of a check is the share of wrong results that it passes.
- A result is **trusted** when four things are on record: a claim in a form that can be checked, a check that does not share the producer's mistakes, a known miss rate, and a stated scope. The Methods part gives them in full.
- An **audit** takes results that passed a check, finds out by some independent means whether each is right, and counts the wrong ones.
- **p** is the share of passed results that are wrong. **k** is the share of those that a person's own check would catch. **s** is what that check costs, counting the value of any right result it wrongly turns away, and **L** is what it costs if a wrong result is used.
- The **result's account** is a record of a result: its claim, its checks and what has relied on it. The **person's account** is a record of what a person added: the questions they registered, the results they signed for and what they did with results.
- **Upkeep** is the study, training and periodic checks that keep a person able to do those three things, and what they cost.
- **ε** says how strongly buying responds to cost. The number of results bought is taken to be A·c^(−ε) when a result costs c, so at ε = 1 buying rises in proportion as the cost falls.

## Predictions registered in advance

The structure asks for predictions made before the results, with the date, the place they were recorded, the threshold and the outcome. This work has no experiment. What it has is two predictions about its own review loop, written into the plan of the second pass. The commit that added the plan, `6e6a602` of 3 December 2026, is the dated record, and no review of the second pass existed then (`chunks/v2-00-plan.md`). The first is about the four kinds of reviewer's point shown in Figure 4, below, and the second about the four kinds of direction shown in Figure 1.

A point of kind A is at the edge of a check: a sentence says more than, or something other than, the theorem, source or number it cites. Kind B is inside a check: a proof that Lean accepted, a quotation that the script passed or a number the notebook computed is itself wrong. Kind C is reasoning with no check behind it, and kind D is wording, structure or process.

| | Prediction, as registered | Threshold | Outcome |
|---|---|---|---|
| 1 | "The Lean build will pass in every review round of this plan and of the chunks `v2-01`, `v2-02` and `v2-03`. Across those reviews the reviewer will still file at least one point of kind A under "Wrong" or "Needs a qualification"." | Every build passes, and at least one point of kind A | Held. The build passed in all 8 rounds, and the reviewer filed 21 points in them. The first sorting put 11 of the 21 at kind A, and the second put 12 there (`analysis/v2-figures.ipynb`, part 7) |
| 2 | "If the author gives another direction before the second write-up is delivered, it will be about the question, about how sure is sure enough, or about the use and form of the work. It will not correct a result." | No direction that corrects a result | Untested. No direction came between the plan and this write-up |

The first prediction is a weak test. The plan said so when it was registered: "This outcome is partly in the writer's hands. The writer knows the prediction and will try to make it fail." One point of kind A in 8 rounds is a low bar, and the writer cleared it many times over without wanting to.

The plan also fixed one count before it was made. It is not a prediction made in advance, because the reviews of the first pass existed and the writer had read them. The expectation was that more than half of the points filed under "Wrong" in the first pass's 18 reviews would be of kind A, and none of kind B. The first sorting put 10 of the 12 at kind A and none at kind B. A second sorting, by a fresh run that had not seen the first, put 9 of the 12 at kind A and none at kind B (`analysis/v2-figures.ipynb`, part 6).

One thing did not go as the writer expected. The expectation of no point inside a check was written for the first pass only, and in the second pass the first sorting filed one there: the plan's theorems about a second check, which Lean had accepted and which described a narrower case than the plan claimed (`reviews/v2-00-plan-round1.md`). Both sortings filed it there, and both runs said they had also considered kind A for it.

The second pass's own mistakes were also mostly of another kind than the prediction names. The reviewer filed 6 points under "Wrong" in those 8 rounds. The first sorting puts 1 of them at kind A, 1 at kind B and 4 at kind C. The second puts 2, 1 and 3 there. The two filed against the section on tests were sentences about the project's own record: what the first write-up had proposed, and what the author had read. Lean, the quotation script and the notebook cover none of that. In this loop only the reviewer does.

The first write-up placed three bets on 3 December 2026 (`chunks/07-limits.md`). They were made under the first framing, and they stand.

| Bet | Settled by | Probability | State |
|---|---|---|---|
| By 31 December 2028, at least three journals or conferences have a stated policy of examining or interviewing some authors on their own submission before accepting it. TMLR counts as one if its policy is in force | The venues' published policies | 0.60 | Open |
| arXiv receives more than 50,000 new submissions in October 2027. It received 42,152 in October 2026 | arXiv's monthly counts [arXiv-stats] | 0.60 | Open |
| By 31 December 2028, a public paper or preprint reports how often non-authors who were trying to pass got through an automated exam on a paper | That paper | 0.70 | Open |

## Decision log

Every row comes from a dated record in this repository: a commit, a review, a milestone or a recorded direction of the author's. All dates are in 2026.

| When | What was decided or found | Record |
|---|---|---|
| 2 December | The author set the question, the two roles, a pass mark of 90, a pause after 5 failed revisions, Lean for any mathematics, and that results be easy for a person to follow | `analysis/data/v2_author_directions.csv`, rows 1 to 9; `README.md` |
| 2 December | Before the first review, the author changed the reviewing model from Opus 5.5 to Gemini 4 Neon, which comes from a different developer than the writing model | Row 10 of the same table |
| 2 to 3 December | The first pass. It took the white paper's problem as given: a paper no longer shows that its author understood it. Its answer was three receipts for each result. Nine units and the write-up passed in 18 review rounds, the write-up with a score of 97 | `paper.md`; `milestones.json`, entries 1 to 10; `reviews/paper-round1.md` |
| 3 December | The branch went once through an automated review, which found that some milestone summaries claimed more than their sections. The summaries were left as published | `reviews/branch-review-2026-12-03.md` |
| 3 December | The author set the first pass's problem aside: grant that a model's results can be trusted with guardrails, and ask how people fit in. The author also asked for the claims to come first, and asked what a result is worth by itself | `input/author-direction-2026-12-03.md`; `milestones.json`, entry 11 |
| 3 December | The second pass was planned around two accounts. Two predictions and one count were written down before any review of the second pass existed | commit `6e6a602`; `chunks/v2-00-plan.md` |
| 3 December | The reviewer found that the plan's theorems about a second check left out the rate at which it passes right results. They were restated | `reviews/v2-00-plan-round1.md`; `responses/v2-00-plan-round1.md` |
| 3 December | The reviewer found that the section on trust took an audit of passed results to measure a check's miss rate. It measures the share of passed results that are wrong, and the section was rewritten around that difference | `reviews/v2-01-trust-round1.md`; `responses/v2-01-trust-round1.md` |
| 3 December | The plan had said that the response of buying to cost was unmeasured for research. While writing the section on the two accounts the writer found two studies of firms' research under tax rules, and the claim about pay now rests on them as well as on one long series | `sources/ledger.md`, [Bloom-Griffith] and [Hall-VanReenen]; `chunks/v2-02-accounts.md` |
| 3 December | The reviewer found that the section on the two accounts named one of the author's directions as hard to sort when the sorter had listed four | `reviews/v2-02-accounts-round1.md`; `responses/v2-02-accounts-round1.md` |
| 3 December | The two runs that first sorted the reviewer's points had drawn the line between two kinds differently, so fresh runs sorted everything a second time. They gave the same kind to 64 of 68 points and to all 17 of the author's directions | `analysis/data/v2_sorter_run.md`; `analysis/v2-figures.ipynb`, part 6 |
| 3 December | The reviewer found that the section on tests described the first write-up as a system with one record, which it was not, and that it said the author had read the first write-up before redirecting it, which the record does not show. Both were corrected | `reviews/v2-03-tests-round1.md`; `responses/v2-03-tests-round1.md` |
| 3 December | The reviewer's provider refused a request partway through the first attempt to review this frame, for lack of credit, and no review was written. Credit was added and the review was run. It found that the abstract said the first write-up had passed 18 rounds of review, when 8 of the 18 had failed | `reviews/v2-04-frame-round1.md`; `responses/v2-04-frame-round1.md` |

What was tried first was the first pass. Its sections failed 8 review rounds on the way and were revised, and the finished write-up passed with nothing filed against it under "Wrong" or "Needs a qualification" (`reviews/paper-round1.md`). No check ended it. The author did, and gave the reason: "We know models are really good at science now, so we can probably take some results to be true assuming the proper guardrails are in place" (`input/author-direction-2026-12-03.md`).

## Standing prediction

These are drafts. A standing prediction commits its author, and the author has not committed to these. `[AUTHOR NEEDED: the author's commitment to the two predictions below, or changes to them. Until then they are the writing model's drafts.]`

**Draft 1. Where the check is a proof assistant, most of what is later found wrong is at its edge.** Take any set of machine-made results that was published with machine-checked proofs, and any later public account of what was found wrong with them that lists ten or more faults. Fewer than half of the faults will be inside the check, meaning that the checker accepted a proof it was built to reject. The rest will be at its edge: the checked statement was not the statement claimed, or the case at hand lay outside it. Check date: 31 December 2028. What would count against it: one such account in which half or more of the faults are inside the check. The writing model's own forecast that none turns up by then is 0.8.

**Draft 2. Nobody hands over all three additions and does as well.** By 31 December 2028 there will be no documented case of a research programme that ran for a year or more on machine-made results while no person chose its questions, signed for any result or decided any use, with outcomes no worse than those of comparable programmes in which people did. This is the test that would show claim 1 false. What would count against it: one documented case. The writing model's own forecast that none turns up by then is 0.9.

Counterexamples to either can be posted as issues on the public repository that holds this write-up. Neither draft has a baseline forecast from someone who has not seen ours, so by claim 4 they can be scored and cannot earn credit.

## Accountability

**The author** set the question, the rules of the loop and the pass mark, changed the reviewing model, asked for a public record, redirected the loop after the first write-up, and asked for this structure. Those are the 17 directions in `analysis/data/v2_author_directions.csv`. The record says that the author read the first write-up's three receipts (`input/author-direction-2026-12-03.md`). It does not say what else the author has read, and it does not record the author examining or signing any theorem, number or quotation. `[AUTHOR NEEDED: what the author has read, and whether the author signs any result of this write-up and for what use. Until then, by the write-up's own claim 1, every result in it is unsigned.]`

**The writing model** (Fable 5.2, max effort) wrote every section, every theorem and proof, the notebooks, the scripts and the ledger, and chose the sources. Separate runs of the same model sorted the reviewer's points and the author's directions by kind (`analysis/data/v2_sorter_run.md`).

**The reviewing model** (Gemini 4 Neon, xhigh effort, from a different developer) reviewed every unit and gave each a score. It is given the text, the Lean build log and the files the text relies on. It can read files and run the Lean build, and it cannot change anything (`loop/reviewer-opencode.json`). Its instructions are in `loop/reviewer-prompt.md`. We have not measured how often it misses a mistake.

**An orchestrating agent** passed the author's directions to the writing model. Rows marked "as relayed" in the table of directions are in its words. It wrote no part of the research.

The table says how each kind of statement was checked.

| Kind of statement | Checked by | What the check does not cover |
|---|---|---|
| Mathematics | Lean, with an audit that fails on an unfinished proof or an added axiom (`lean/Audit.lean`) | Whether the theorem is the statement that was wanted, and whether the prose says no more than the theorem |
| Quotations in the ledger | A script that looks for each quoted passage of 25 characters or more among the saved copies of the sources (`loop/check_quotes.py`) | Shorter quotations, whether a passage is in the source it is credited to and not another, whether the write-up quotes the ledger faithfully, and whether the source is right |
| Numbers and figures | A notebook that recomputes them from the data files (`analysis/v2-figures.ipynb`) | Whether the data and the model behind a number are the right ones |
| The match between prose and theorem, source or number, and the reasoning | The reviewing model | Not known, since we have not measured its miss rate |
| The choice of question | The author | Nothing in the loop checks it |

By the standard of claim 2 the mathematics here is trusted in a narrow sense: the proofs are checked by a program whose design is the reason to believe it. Everything else is reviewed and not trusted.

## Reproduction

All of it runs on a laptop. The times below are from one with a 14-core processor and 62 GB of memory, and none of it uses a graphics card. The mathematics needs `elan`, which fetches the version of Lean named in `lean/lean-toolchain`, and the notebook needs `uv`.

| What | Command, from the repository root | Time | What it regenerates |
|---|---|---|---|
| The mathematics | `cd lean && lake exe cache get && lake build` | 58 seconds to unpack the compiled library and 27 seconds to build, once the library has been downloaded. The download was not timed | The build log, with the line that says how many declarations were checked and on which axioms they depend |
| The numbers and Figures 1 to 4 | `cd analysis && uv run --with-requirements requirements.txt jupyter nbconvert --to notebook --execute --inplace v2-figures.ipynb` | 5 seconds, once the Python packages are installed | `analysis/v2-figures.ipynb` and the four files `analysis/figures/v2_*.png` |
| The table behind Figure 1(a) | Unpack the files as they were at commit `ba09e2f` into an empty folder with `git archive ba09e2f \| tar -x -C <folder>`. From that folder run `python3 <this repository>/loop/use_record.py out.csv paper.md chunks/v2-00-plan.md chunks/v2-01-trust.md` | Under a second | A file identical to `analysis/data/v2_theorem_uses.csv` |
| The write-up | `python3 loop/assemble_v2.py \| python3 loop/paper_v2_edits.py > paper-v2.md` | Under a second | `paper-v2.md`, from the sections in `chunks/` |
| The quotations | `python3 loop/check_quotes.py sources/ledger.md <folder of saved sources>` | Under a second | The list of quoted passages not found. The saved copies are not in the repository, because most are under copyright, so a reader has to fetch the sources first and save each as a `.txt` file |
| One review round | `loop/review.sh chunks/<chunk>.md <round> [context files]` | about ten minutes | A new review file. It needs OpenCode and a paid key, and a second run will not give the same words or the same score |

The loop is not a deterministic program. Rerunning it from the same question would give a different write-up. What can be reproduced exactly are the proofs, the numbers and the figures.
