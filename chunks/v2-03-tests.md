# Tests, limits and what changes

The five claims have been tested by the model that wrote them and by a second model. The first write-up, which they replace, passed its review and went once through an automated review of the whole branch. One person, the author, then stepped in and changed the question. We know of no person outside the project who has tested any claim. This section says what each test was and what it found, then where the claims stop holding, then what the two accounts explain and what they retire. Figure numbers are those of the assembled write-up.

## Attempts to break it

### Who tested what

**The writer.** These checks are the weakest, because the writer chooses them and shares its own mistakes.

- Before every review round the Lean project is built, with an audit that fails on an unfinished proof or an added axiom (`lean/Audit.lean`). The build passed in all 24 rounds before this section, 18 in the first pass and 6 in the second. Each round's log is kept beside its review in `reviews/`.
- A script takes each quoted passage of 25 characters or more in the ledger and looks for it in the copies of the sources that were saved when they were read (`loop/check_quotes.py`). It searches all the copies together, so it would pass a passage that is credited to the wrong source, and it skips shorter quotations. It reports 311 passages checked and 5 not found, which are four titles and one sentence that a link interrupts. The copies are not in the repository, because most are under copyright.
- Where a claim said that something is enough, the writer tried to prove that less would do. Where it said that something cannot happen, the writer tried to build a case in which it does. `too_few_audits` came from the first kind of attempt: a clean run of 3N audits is enough to rule out 1 wrong in N, and the theorem shows that a run of 2.9·(N − 1) or fewer is not. `share_rises_iff` and the made-up case in the part on pay came from the second. With buying that responds a little less than in proportion, people's total pay can still rise, if the other costs of a result fall by a larger factor than the people's time in it.
- The plan said that the response of buying to cost had not been measured for research. A search for a measurement that would contradict claim 5 found two studies of firms' research under tax rules. One estimates that a 10% fall in the cost of research "stimulates just over a 1% rise in the level of R&D in the short-run, and just under a 10% rise in R&D in the long-run" [Bloom-Griffith]. The other, a survey, concludes "that a dollar in tax credit for R&D stimulates a dollar of additional R&D" [Hall-VanReenen]. The part on pay reads that as a proportional response, or as less than proportional for a credit paid only above a base. So both put the response at or under proportional, which is where claim 5's condition holds, and the plan's sentence was too strong.
- Figures 1 and 4 rest on sorting done by separate runs of the writing model. Two further runs sorted everything again without sight of the first sorting. What they found is given below.

**The reviewer.** A second model, from a different developer, reviewed every unit before it could pass (`loop/review.sh`). It is given the text, the Lean build log and the files the text relies on. It can run the build and it cannot edit. The first pass took 18 rounds, and the second had taken 6 before this section. A different developer is no assurance of different mistakes, since "larger and more accurate models have highly correlated errors, even with distinct architectures and providers" [Kim-errors]. We have not measured the reviewer's miss rate, so by the standard of claim 2 its passes make a result reviewed and not trusted. In those 6 rounds it filed four points under "Wrong" and eleven under "Needs a qualification". These are the four.

| Round | What the reviewer found wrong | What changed |
|---|---|---|
| Plan, round 1 | The theorems about a second check gave it no rate of its own for passing right results | The theorems were restated with that rate (`second_check_helps_iff`) |
| Plan, round 1 | The plan called a series that runs from 1953 to 2023 "sixty years of funding data" | The sentence names the years |
| Trust, round 1 | An audit of results that passed a check was said to measure the check's miss rate. It measures the share of passed results that are wrong | The two were separated, and `same_share_from_different_checks` gives two different checks that leave the same share |
| Accounts, round 1 | The text said that one of the author's directions had been hard for the sorter to place. The sorter's report lists four | The text says four, and gives how far the counts in Figure 1 could move |

**One automated review of the whole branch.** After the first write-up passed, the branch went once through a separate pipeline that reviews changes before they are published. Its review filed one finding: some of the short summaries written for the public progress page claim more than the sections they summarize (`reviews/branch-review-2026-12-03.md`). Those summaries had not gone through the reviewer. They were left as published, since the author's direction for the second pass says to keep the history. The summaries of the second pass are entries 11 to 14 of `milestones.json`, and this time they are given to the reviewer with this section.

**One person.** After the first write-up had passed its review with a score of 97, the author stepped into the loop and wrote: "I don't think faking is the issue necessarily". Later, after reading the write-up's three receipts, the author asked: "what of the results in a vacuum?" (`input/author-direction-2026-12-03.md`). The record does not say what else of the first write-up the author had read. The reviewer had filed 53 points under "Wrong" and "Needs a qualification" in the first pass's 18 rounds, and none of their titles questions the choice of problem (`analysis/data/v2_review_points.csv`). The reviewer is told what the question is and is asked to check a text for correctness, sources, mathematics and clarity (`loop/reviewer-prompt.md`). So this is what the loop was built to do, and it is not a fault in the reviewer.

**Nobody outside.** We know of no reader outside the project, and nothing here has been tried in a field.

### What the attempts bear on

Each row names another way things could be, what was tried against it, and what came of it.

| Another way things could be | What was tried, and by whom | What happened |
|---|---|---|
| One account is enough: let every result carry the records of its person | The first write-up, which asked for that, and the author's reading of its three receipts | The author wrote that the receipts "help tie in ownership to the submitter", and asked about "the results in a vacuum" (`input/author-direction-2026-12-03.md`). The receipts do not say what a result is worth by itself. This is why the second pass keeps two accounts |
| A result that has passed its checks needs nothing more | Every round's Lean build, set beside what the reviewer still found (Figure 4) | With every proof accepted, the reviewer still filed points under "Wrong" in 11 of 24 rounds. On either sorting, most of those points are at the edge of a check |
| A person has to read a result for it to be right | The record of this project (Figure 1), and a second sorting of the author's directions | No direction from the author corrected a result, on either sorting. Every mistake on record was found by a machine: the second model, the writer's own checks or the automated review. This is one project, and its reviewer's miss rate is not known |
| A signature always adds safety | `signature_pays_iff`, `signature_without_checking_never_pays`, by the writer | In the model a person's check pays only above a line, and the check of a signer who would catch nothing never pays. We found no measurement of the three numbers the line needs |
| Cheaper results will mean more pay for researchers | `spending_rises_iff`, `pay_not_rise`, two tax studies and one long series, by the writer | That needs buying to respond more than in proportion, or the share of cost that is people's time to rise. The two studies put the response at or under proportional. In one of them it is far under in the short run and a little under in the long run |
| What should be credited is understanding itself | The case of understanding that nobody uses, by the writer | Not answered. By that standard the two accounts undercount understanding, and the part on the accounts says so |
| A model can ask the questions, sign and decide the use | [Si-2024] and [Si-2025], read by the writer | Not ruled out. It is the second item under "Where it fails" |

Two rows need more than a line.

**A passed check was never the end of it.** Figure 4 shows every point the reviewer filed under "Wrong" or "Needs a qualification" in the 24 rounds before this section, sorted into four kinds. A point of kind A is at the edge of a check: a sentence says more than, or something other than, the theorem, source or number it cites. Kind B is inside a check: a proof that Lean accepted, a quotation that the script passed or a number the notebook computed is itself wrong. Kind C is reasoning with no check behind it, and kind D is wording, structure or process. The sorting was done by separate runs of the writing model that were given these four definitions and the reviews and were told to read nothing else (`loop/sorter-prompt.md`, `analysis/data/v2_sorter_run.md`).

![Two stacked bar charts, one above the other, with one bar for each of 24 review rounds. The upper chart counts the points the reviewer filed under Wrong, between 0 and 3 in a round. The lower chart counts the points under Needs a qualification, between 0 and 6 in a round. Each bar is split by kind. Most of the height in both charts is kind A, at the edge of a check. Kind B, inside a check, appears once, in the first round of the second pass. Kind C, unchecked reasoning, is the second most common. A dotted line separates the 18 rounds of the first pass from the 6 rounds of the second.](../analysis/figures/v2_review_points.png)

*Figure 4. What the reviewer filed in each of the 24 review rounds before this section, by kind, as first sorted. The Lean build passed in every round. A second sorting gave 64 of the 68 points the same kind.*

In the first pass the reviewer filed 12 points under "Wrong" across 18 rounds, and the Lean build passed in all 18. The first sorting put 10 of the 12 at the edge of a check, none inside a check and 2 under wording or structure. So the mathematics was checked throughout, and what the reviewer found wrong was mostly what the prose said about checked things: a theorem cited for more than it proves, an observational study called an experiment, a fact about a source that the ledger does not hold.

The second pass had 4 points under "Wrong" in its 6 rounds before this section. The first sorting put one at the edge of a check, one inside a check and two under unchecked reasoning. The point inside a check is the plan's theorems about a second check. They were true as Lean accepted them, and they described a narrower case than the plan's sentence did. Both runs that sorted the point filed it there, and both said they had also considered the edge of a check for it. Whichever kind it is, Lean could not have caught it. Lean decides whether a proof proves its statement. Whether the statement is the one that was wanted is the question Pollack calls informal [Pollack].

All of this rests on how one model read another model's points, so a fresh run sorted all 68 points again without seeing the first sorting. The two sortings give the same kind to 64 of the 68. The four that differ all lie between the edge of a check and unchecked reasoning. That line is soft. The two runs behind the first sorting drew it differently by their own account, and the run that sorted everything again listed 17 points it found hard to place on it (`analysis/data/v2_sorter_run.md`). On the second sorting 9 of the first pass's 12 points under "Wrong" are at the edge of a check, 1 is unchecked reasoning and 2 are wording or structure. Neither sorting puts any of the 12 inside a check.

The author's 17 directions were sorted again as well, by a run that read no review. It gave every row the same kind as the first sorting: 3 about the question, 10 about the bar, 4 about use and form, and none that corrects a result. It named the same four rows as hard to place. It also noted a slight pull toward correction for one more row, the author's question about results in a vacuum (`analysis/v2-figures.ipynb`, part 6; `analysis/data/v2_sorter_run.md`).

This is what the fourth record of a trusted result, its scope, is for, and it is the work a signature names: someone has to say that the checked statement is enough for the use. In this project a second model did that comparing in every round, and no person on record did. Pollack wrote in 1997 that the informal question "cannot be answered by a machine" [Pollack]. Here a machine worked on that question in every round, and on the same question about sources and numbers, and found the mistakes of kind A in Figure 4. How many it missed we do not know.

**The first write-up passed, and its problem was then changed.** The first write-up went through 18 review rounds and finished with a score of 97. The author then set its central problem aside. This is the project's one case of a person replacing the central problem of a write-up that had passed its checks. The checks, and a second model checking the text against the question it was given, did not say that the question should be different, and nothing in the loop asked them to. It is one event. It shows that this author changed this question. It does not show that a model could not have.

## Where it fails

**Where no check has a known miss rate.** The two accounts start from a trusted result, and outside formal proof we found no guardrail on research with a miss rate that is both known and low. In one study four models reviewed articles into which flaws had been planted, and "detection rates varied from 17.0% to 60.5% across models" [LLM-review]. Where a result is only reviewed, who stands behind it is still part of the evidence that it is right. The result cannot then be valued without the person, and the two accounts cannot be fully separated. For such results the first write-up's problem, a credential that can be faked, is still the live one.

**When a model asks, signs and uses.** Nothing in the argument shows that the three additions must stay with people. In one field, natural language processing, a model's research ideas were "judged as more novel (p < 0.05) than human expert ideas" [Si-2024]. When researchers carried out ideas of both kinds, the model's ideas lost more of their scores, "closing the gap between LLM and human ideas observed at the ideation stage" [Si-2025]. The record of questions is built to measure this. If people's credit against a model's forecasts averages zero or less over many questions, the record gives them nothing for foresight. What is left is narrow: wanting an outcome, accepting a risk and carrying the consequences. One framework keeps the first with people, as judgments about "which questions matter and what findings mean for human ends" [Heidari-Mohseni]. Medical journals keep the last, since authorship "implies responsibility and accountability for published work" [ICMJE]. That is little work for each result. Where the other costs of a result stay large next to that time, the share of the cost that is people's time is small, and in the arithmetic of claim 5 people's total pay for research is that small share of the spending (`pay_eq_share_mul_spending`). If the other costs shrink as well, the share need not be small. It rises when they fall by a larger factor than the people's time does (`share_rises_iff`).

**Where the check at the edge is also a machine.** In this project a second model compared each sentence with the theorem or source behind it, and no person on record did. If that holds up elsewhere, the reading that a signature rests on goes to a machine, and the person keeps the deciding and the answering. The line of claim 3 then applies to the model's check as it does to a person's, with the model's cost in place of s and the share it catches in place of k (`signature_pays_iff`). We know neither number for this project's reviewer.

**Where nobody keeps a list of uses.** Half of the result's account is a list of what has relied on the result, and outside formal libraries no such list exists. One way to start one is for an archive to ask each submission for two lists in place of one: the earlier results it rests on, meaning it would fall if they were wrong, and the ones it only mentions. A formal library produces the first list by machine. Computational work could produce it from the code and data it loads. Elsewhere the authors would have to declare it, and a declared list is unchecked. We know of no field that has tried this. Until one does, the worth of a result outside formal fields is read from its checks alone.

**Where a signature is wanted for another reason than safety.** Claim 3 counts expected cost. Where the law or the public wants a person who can be held to account whatever the arithmetic says, the line decides nothing. Bainbridge made the point about automated plant: "the public will not accept high-risk systems with no human component" [Bainbridge]. A signature of that kind should be recorded as what it is.

**Where cheaper results open new kinds of research.** Claim 5 has one kind of result and one number for how buying responds to cost. If results that nobody could afford become worth buying, that is new buying, and the number does not describe it. The white paper's fourth answer rests on that possibility [WP]. The claim says what happens to pay for the research we already buy.

**Where understanding is wanted for itself.** The two accounts pay for understanding as upkeep and record it only when it is used. By the standard that "one indispensable aim of science is durable, collective human understanding of the world" [Heidari-Mohseni], they undercount it.

**Where the records can be gamed.** A signer can pad a record with results that were never in doubt. A forecaster can forecast outcomes they are able to bring about, and the credit theorems assume they cannot. A person can copy a better model than the baseline. The part on the accounts names all three, and none is solved here.

**As evidence, this project.** It is one project. Its reviewer has no measured miss rate, its sorter is the same model as its writer, and the record does not say what its author has read beyond the first write-up's three receipts.

## What this explains and retires

### What the two accounts explain

None of these sources was written about the two accounts, and none tests them. Each is a rule or an observation that the two accounts give a reason for.

**Why a chatbot cannot be an author when its text can be used.** The recommendations of the committee of medical journal editors say that chatbots "should not be listed as authors because they cannot be responsible for the accuracy, integrity, and originality of the work" [ICMJE]. They go on: "humans are responsible for any submitted material that included the use of AI-assisted technologies" [ICMJE], which takes for granted that such material is submitted. In the two accounts the rule is plain. The text goes on the result's account whoever wrote it. Authorship was carrying the signature, and a signature needs someone who can answer for it.

**Why a signature without a check adds no safety.** One account of mathematics made with language models says: "A ceremonial human who signs a result but cannot reconstruct its decisive transitions does not supply epistemic governance" [Studio]. In the arithmetic of claim 3 that is the case k = 0, in which a person's check never pays (`signature_without_checking_never_pays`).

**Why work can be shared with no promise behind it.** A common software license offers the work "WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED" [MIT-license]. That is an entry in a result's account with no signature. Whoever relies on it has its tests and its record of use to go on.

**Why the most automated systems may need the most training.** Bainbridge's irony was that "it is the most successful automated systems, with rare need for manual intervention, which may need the greatest investment in human operator training" [Bainbridge]. A pilot in command at a U.S. air carrier needs a proficiency check "within the preceding 12 calendar months" [CFR-121]. Both are upkeep: paying to keep a capacity that the machine's success would otherwise let lapse.

**Why money went to people after a release of machine-made results.** A formal proof can be shown correct "without any human grasping it" [Heidari-Mohseni]. One company released a set of results produced by a model, with "formalizations of many of the proofs in Lean" [OpenAI-math]. A later update to the release said: "we are contributing $5 million to a new Simons Foundation initiative to help mathematicians examine, understand, and build on results produced by AI" [OpenAI-math]. In the terms used here, examining is the work behind a signature, understanding is upkeep and building on is use. Many of the results were offered with their checks, and that money went to the person's side.

### What they retire

One thing goes from present practice.

- **The paper as the one record.** A paper reports a result and vouches for its authors. The first write-up had already taken those jobs apart. Under the premise they go to two accounts.

Three things go from the first write-up.

- **A person's records on every result.** The first write-up asked every result to carry up to three records: a checked claim, a person examined on it and a scored bet. The last two tie the result to a person. Under the premise a result is valued without them. Both are kept for the person and not for each result: the bet as the record of a question, and the exam as a periodic check on each person who signs.
- **Faking as the central problem.** The first write-up's first section argued, with a theorem, that a credential is worth what it costs to fake. That still describes credentials, and it is still the live problem where results are not trusted. It does not say what a result is worth.
- **Checking as part of the share that stays at a person's speed.** The arithmetic of the first write-up's section 3 stands. Its share of research that stays at a person's speed counted checking. The premise hands most of the checking to the guardrails, so the share is smaller, and the question of pay moves to claim 5.

One thing goes from the white paper.

- **Understanding as the first thing left for people.** The white paper wrote: "The first thing left for humans is understanding" [WP]. Under the premise a result does not need it. The people who ask, sign and use do, and it is paid for as their upkeep.

The white paper's third answer is not retired. Asked whether what is left makes up for what was outsourced, it said "Likely not" [WP], and claim 5 gives the arithmetic for that answer.

One thing goes, in part, from the framework the first write-up leaned on.

- **Understanding as a condition on each delegated task.** [Heidari-Mohseni] propose a test with two parts. The second pass keeps the part on direction: "judgments about which questions matter and what findings mean for human ends remain with accountable humans". It changes the part on understanding, "delegate a task to AI only if the scientific community can still independently understand, defend and contest the resulting claims, and retain the skills to do so in the future". The first half of that sentence becomes a matter for the use and the signature, case by case. The second half, retaining the skills, is the upkeep.

## What this section does not show

Every test here was run inside the project. The sorting behind Figures 1 and 4 was done by the writer's own model. Sorting everything twice shows that the model reads almost every point the same way a second time. It does not show that the reading is right. The explanations in the last part are readings of sources that were written for other purposes, and none of those sources tests the two accounts.
