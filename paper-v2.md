# When a machine's results can be trusted, value the result by its checks and its uses, and credit the person for the question, the signature and the use.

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

## The finding

A paper did two jobs. It carried a result to whoever might use it, and it gave a person credit. One document could do both for as long as every result had a person who made it. Once a model's results can be trusted, that stops. A model can produce a result that is right, checked and useful, and that no person made, understood or can answer for. The author named this case after reading the first write-up's three receipts: "what of the results in a vacuum? Generated by an AI, they still might be extremely useful, regardless if the person understood them or not" (`input/author-direction-2026-12-03.md`).

A system with one record has two ways to handle such a result, and both are bad. It can turn the result away because nobody stands behind it, and lose something useful. Or it can file the result under a person's name, and credit that person for work a model did. The first write-up did not face the choice. It asked for three receipts with each result: a checked claim, a supervised exam and a dated forecast. In the author's reading they "help tie in ownership to the submitter". They do not say what a result is worth when nobody understood it.

The second pass keeps two records in place of one. The *result's account* says how far a result can be relied on and what has relied on it. The *person's account* says what a person added that the model and its guardrails did not supply. This part gives the evidence for the five claims in order, starting with the first, that the two should be kept apart. The theorems named in it are in `Trust.lean`, `Direction.lean` and `Demand.lean`, in `lean/ResearchEvaluation/`.

### What the premise leaves to people

The premise gives the model and its guardrails everything between a question and a checked answer. What it leaves lies on three sides of that stretch. Before it, somebody decides which question is worth an answer. At its end, somebody decides that the answer is sure enough to act on. After it, somebody acts. We call these the three *additions*.

- **The question.** A request for a result, written down before the answer exists, with what the person expects to follow from it.
- **The signature.** A named person's statement that a result is sure enough for a stated use, with that person answering for it if it is not.
- **The use.** What a person did with a result: built on it, decided by it, taught it.

No guardrail settles any of the three, because none of them is about an answer being right. Which questions matter is a judgment about what people want. One recent framework for science with AI keeps that judgment with people: "judgments about which questions matter and what findings mean for human ends remain with accountable humans" [Heidari-Mohseni]. How sure is sure enough depends on how serious a mistake would be [Rudner], and taking on that risk is the act of a person or an institution. Medical journals already hold this line for authors. A chatbot cannot be one, because chatbots "cannot be responsible for the accuracy, integrity, and originality of the work" [ICMJE]. What to do with an answer is a decision, and its consequences land on somebody.

Understanding is not one of the three. The white paper put it first among what is left for people [WP], and the first write-up built an exam around it. Under the premise its job changes. A result does not need it, as the white paper itself says of the people who use results: "A mechanical engineer doesn't need to know the derivations behind the physics they use to build machines" [WP]. A person needs it, in order to do the three additions well. When someone who does not understand a field checks a result, they catch little, which is the case of k near zero under claim 3, below. And what a person can do with a new result depends on what they already know. One account of how firms innovate says that the ability "to recognize the value of new, external information, assimilate it, and apply it to commercial ends" is "largely a function of the firm's level of prior related knowledge" [Cohen-Levinthal]. So the two accounts treat understanding as a capacity that has to be kept up. They do not ask for it result by result.

### The result's account

An entry in the result's account holds three things: the claim in a form that can be checked, the record of its checks with their miss rates and scope, and a list of what has relied on it since. The first two give the chance that the result is wrong, as the part on claim 2 sets out below. The third shows what it has been good for.

Nothing on the entry requires a person. A result that nobody signed goes in, marked as unsigned, and whoever relies on it does so at their own risk. Open-source software has long been shared on those terms. A common license offers the work "WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED" [MIT-license]. When a person does check a result, as an auditor or before signing, that check goes on the entry like any other, with the share of wrong results it catches. Who answers for the verdict is recorded on the person's account.

This is our answer to the author's question about a result on its own. Its worth is set by two things on its entry: how likely it is to be right, and what is done with it. Whether anybody understood it is not on the entry. The white paper expected the federal government to see it the same way: "Math proofs will become receipts showing that a tool works, and as long as the tools produce results, I doubt the government will care about the why" [WP].

The weak half of the entry is the list of uses. As far as we know, no field of research keeps one outside formal mathematics. A citation records that a paper was mentioned, and does not say whether the later work rests on it. In a formal library every proof names what it rests on, so the list can be read off.

### One project's two accounts

This project is small enough to show both accounts whole, and Figure 1 does.

![Two bar charts side by side. The left chart is titled the result's account, the project's 84 theorems. Its bars read: checked by Lean 84, used by another theorem 20, named in a text that passed review 71, neither used nor named 6, read or signed by a person on record none. The right chart is titled the person's account, the author's 17 directions. Its bars read: about the question 3, about the bar, meaning who checks, by what test and what passes, 10, about use and form 4, correcting a result none.](analysis/figures/v2_two_accounts.png)

*Figure 1. One project's two accounts, as they stood on 3 December 2026. (a) What the record says of each of the project's 84 theorems. (b) The author's 17 directions, sorted by kind by a separate run of the writing model, which listed four of them as hard to place. The figure describes one project and tests nothing.*

On the result's side are the project's 84 theorems, as they stood when the section on trust passed review (`analysis/data/v2_theorem_uses.csv`). Lean checked every one (`reviews/v2-01-trust-round2-lake-build.txt`). 20 are named in the statement or proof of another of the project's theorems. 71 are named in a text that had passed review by then: the first write-up, the plan of the second pass or the section on trust (`chunks/v2-01-trust.md`). 6 are neither, so their entries show a check and no use. The repository records no person reading or signing any of the 84. `[AUTHOR NEEDED: whether the author has read or examined any of the theorems. The repository does not say, and only the author knows.]` The 18 definitions are left out of the count, because a definition is not a claim that can be wrong. The three theorems added later, for the section on the two accounts (`chunks/v2-02-accounts.md`), came after the count.

On the person's side are the 17 directions the author gave between the start of the project and the plan of this pass (`analysis/data/v2_author_directions.csv`). A separate run of the writing model sorted them. It was given the instructions in `loop/sorter-prompt.md`, the directions and the project's review files, and not the plan or this text (`analysis/data/v2_sorter_run.md`). 3 are about the question. 10 are about the bar: who or what checks the work, by what test, and what counts as passing. 4 are about use and form. None corrects a result.

The sorter listed four of the 17 rows as hard to place, and for each it named the other kind it had considered (`analysis/data/v2_sorter_run.md`). Moved to those other kinds, one at a time or together, the four rows would put the counts anywhere from 2 to 4 for the question, 8 to 10 for the bar, 3 to 6 for use and form, and 0 or 1 for a correction (`analysis/v2-figures.ipynb`, part 5). Three of the four lie between the question, the bar and use. The fourth is the one that matters most here. The direction that restarted the project begins "I don't think faking is the issue necessarily". The sorter filed it under the question and named correction as the other kind it considered. Filed that way there would be one correction, and it would correct the first write-up's choice of problem. No direction says that a theorem, a number or a quotation is wrong.

Setting the bar is a decision of the same kind as a signature. Both say how sure is sure enough. A signature says it for one result and one use. The author said it for the whole loop, mostly at the start: a separate reviewer, a score of 90 to pass, and Lean for any mathematics. The author has signed no single result.

So in this project no result needed a person's reading in order to be checked, or to be used in either of the two ways the left panel counts. Nothing the person added was a result. The direction that restarted the project came after the first write-up had passed its review (`reviews/paper-round1.md`), so the checks had passed a write-up whose choice of problem the author then changed.

Figure 1 describes one project and tests nothing. The writer had read all 17 directions before proposing the two accounts, and chose what to count. The directions are few, and the author has not yet said what they read. The sorting was done by the same model that writes this text, which makes it a weak check on the writer, since a result is trusted only when its check does not share the producer's mistakes. One of the reviews the sorter read also says that a direction correcting a result would count against the plan (`reviews/v2-00-plan-round1.md`), so the sorter could have known what the writer hoped for. The figure shows that the two accounts can be kept, and what they look like when they are. It does not show that they come apart this cleanly anywhere else.

### Where the two accounts disagree

The author called the result in a vacuum "the tricky thing to consider". It is one of four cases in which the two accounts say different things.

**A useful result with nobody to credit.** A model turns out a checked result, perhaps as one run in ten thousand, and an engineer later builds on it. The result's account takes it in full. The engineer's account gains a use. If someone asked for the result in writing beforehand, their account holds the question. The credit that a paper used to give its author for producing the result goes to nobody. The result is in use either way.

**A signature that adds cost and no safety.** A rule that every result must carry a person's signature treats the signature as free. Claim 3 prices it, and the part on that claim below gives the details. Let p be the share of wrong results among those that passed their checks, k the share of those that the person's own check catches, s the cost of that check and L the loss from acting on a wrong result. For p and k above zero, the check costs less than the loss it prevents exactly when L is above s / (p·k) (`signature_pays_iff`). The check of a signer who would catch nothing never costs less than the loss it prevents, whatever a mistake would cost (`signature_without_checking_never_pays`). So the result's account does not ask for a signature at the door. A signature is asked for by a use, where a mistake would cost more than that line, or where somebody has to be answerable whatever the arithmetic says. The second reason is a real one, and it is not about safety. The record should say which of the two a signature is for.

**A good question whose answer pays off decades later.** The white paper notes that abstract results become useful "often decades after someone proves them" [WP]. The question goes on the person's account on the day it is registered, with a forecast. The forecast is scored when its outcome is known. The uses come later and are added to the result's entry, and each can be traced back to the question that asked for the result. Without a dated question, nobody could show decades on that they asked first.

**Understanding that nobody uses.** A person works through a machine-made result until they could derive it again. They register no question, sign nothing and build nothing. Neither account records it. This is where the second pass breaks most sharply with the white paper's first answer, and it is where the proposal is weakest. One view holds that understanding is an aim of science in itself: "one indispensable aim of science is durable, collective human understanding of the world, pursued in service of human ends and values" [Heidari-Mohseni]. A system that records understanding only when it is used will undercount it by that standard. Our reply is narrow. The accounts pay for understanding as upkeep, in the amount needed to keep signers able to catch something. A society that wants more understanding than that has to pay for it as such.

### Trust is a number

Say a share e of what a model produces is wrong. Say the check passes a wrong result with chance m, the miss rate, and passes a right result with chance r. Out of all results, a share e·m are wrong and pass, and a share (1 − e)·r are right and pass. The share of passed results that are wrong is therefore

e·m / (e·m + (1 − e)·r).

In Lean this is the definition `errorAfterCheck`. Three facts about it are proved, for e strictly between 0 and 1 and r above 0.

- The check leaves no larger a share of wrong results than it started with exactly when m is at most r, which is when it passes wrong results no more often than right ones (`check_helps_iff`).
- A lower miss rate never leaves a larger share of wrong results (`errorAfterCheck_mono_miss`).
- A check that misses nothing leaves none (`errorAfterCheck_no_miss`).

A result is trusted only when its check does not share the producer's mistakes, and that condition enters through m. The miss rate that counts is the one on this producer's wrong results, and a check that makes the producer's own mistakes passes exactly those. A study of over 350 language models shows it happening. On the multiple-choice questions of one leaderboard, "pairs of models agree on average about 60% of the time when both models are incorrect (choosing between incorrect answers uniformly at random would lead to an agreement rate of 1/3)" [Kim-errors]. The study then let one model's answers stand in for the right answers when grading the others, and "each judge systematically inflates the accuracy of models that are less accurate than itself, due to correlated errors (the judge marks incorrect answers as correct if both models agree on the incorrect answer)" [Kim-errors]. Grading multiple-choice answers is a far simpler check than reviewing a paper, and the study does not cover reviews. Its advice is the subject of the part on price, below: "it is important to calibrate error metrics for each model-judge pair using ground-truth data" [Kim-errors].

The formula also says how good a check has to be. The share of passed results that are wrong is at most a target δ exactly when e·m·(1 − δ) ≤ δ·(1 − e)·r (`miss_rate_needed_iff`). Some made-up numbers show the size of this. Suppose one output in ten is wrong and the check passes every right one. To leave 1 passed result in 100 wrong, the check may miss at most 9.09% of the wrong ones. To leave 1 in 1,000, at most 0.90%. If three outputs in ten are wrong, those limits fall to 2.36% and 0.23% (`analysis/v2-figures.ipynb`, part 1).

The record cannot supply the target δ. It depends on the use: "How sure we need to be before we accept a hypothesis will depend on how serious a mistake would be" [Rudner]. Choosing it is left to a person. It is what a signature says.

**A second check.** Put a second check behind the first. It sees only what the first one passed. Say it passes a share m₂ of the wrong results that the first check missed, and a share r₂ of the right results that the first check passed. A wrong result then gets through both with chance m₁·m₂, and a right one with chance r₁·r₂. Suppose again that e is strictly between 0 and 1, that the first check let some wrong results through, and that each check passes some right ones. Then the second check leaves no larger a share of wrong results exactly when m₂ is at most r₂ (`second_check_helps_iff`). A second check that passes the first check's misses at the same rate as right results, whatever that rate is above zero, leaves the share where it was (`second_check_copy`). Of two second checks that pass right results equally often, the one that shares fewer of the first check's misses leaves no larger a share of wrong results (`fewer_shared_misses_lower_error`).

A second check can therefore make things worse. Take outputs of which half are wrong, and a first check that passes every right result and half of the wrong ones. One third of what passes is wrong. Add a second check that passes half of those misses and only a quarter of the right results. Now half of what passes is wrong (`analysis/v2-figures.ipynb`, part 1). This second check turned away right results more often than wrong ones, and that is all it takes.

So a second check is judged on two numbers. For a second model, the measurements we found give reason to worry about each. On shared misses, the study above found that "larger and more accurate models have highly correlated errors, even with distinct architectures and providers" [Kim-errors], so a checking model from another maker is no assurance of different mistakes. On right results, four models reviewed 200 articles that journals had already published, and 75.6% of their reviews recommended major revision or rejection. The rate ran from 17.5% for one model to 100% for another [LLM-review]. That study took publication as its sign that an article was sound. No expert reviewed the articles again, and the authors say so: "our gold standard rests on the assumption that papers published in the included journals are of sufficient quality" [LLM-review].

**What the number is about.** It is about the statement that was checked. A machine-checked proof makes the limit plain. Pollack separates two questions about such a proof. One is "deciding whether the putative formal proof is really a derivation in the given formal system (a formal question)". The other is "deciding if what it proves really has the informal meaning claimed for it (an informal question)" [Pollack]. A proof checker answers the first, and for that question its miss rate is taken to be close to zero. Of the second Pollack writes: "This is an informal question; it cannot be answered by a machine" [Pollack]. A trusted result's record states its scope, which statement was checked and on what kind of case, to keep the two apart.

This project ran into the gap while the second pass was being planned. An earlier version of the second-check theorem used one pass rate for right results with and without the second check, as if a second check never turned a right result away. Lean accepted its proof. The reviewer then pointed out that a second check has a pass rate of its own, and gave the example above, in which the conclusion reverses (`reviews/v2-00-plan-round1.md`). The theorem was true. It did not say what the plan claimed for it.

### The number has a price

The number has to come from somewhere. Where it cannot be argued from how the check is built, it has to be measured, and there are two ways to do that.

One is to measure its parts. The miss rate m is a share of the wrong results, so it can only be measured on results known to be wrong: results with planted flaws, or a sample whose truth was found some other way before the check ran. The producer's error rate e and the check's pass rate r on right results have to be measured as well.

The other is to measure the number itself. Take results that passed the check, find out by some independent means whether each is right, and count the wrong ones. We call this an *audit*. An audit does not give the miss rate. A check that passes everything, on a producer that is wrong 1 time in 100, leaves 1 passed result in 100 wrong. So does a check that misses only a tenth of the wrong results and passes every right one, on a producer that is wrong 10 times in 109 (`same_share_from_different_checks`). What the audit gives is the share of passed results that are wrong, for that producer, that guardrail and that kind of case. That share is what someone relying on a result needs.

The arithmetic of a clean audit is short. Take an audit that catches every wrong result it looks at. If a share p of passed results are wrong, then n of them drawn independently are all right with chance (1 − p)ⁿ. That chance is at most exp(−p·n) (`clean_run_le_exp`). We say that a clean run of n *rules out* an error share p when that chance is below one in twenty. This is the usual 95% convention and nothing more. The chance is below one in twenty as soon as p·n reaches 3 (`rule_of_three`), and it is still above one in twenty while p·n is at most 2.9·(1 − p) (`too_few_audits`). Medicine uses the rule of three for adverse events that have not yet occurred: "maximum risk = 3/n (for n > 30)" [Eypasch].

Turned around, this prices the premise. To rule out that 1 passed result in N or more is wrong, a clean run of 3N audited results is enough, and a clean run of 2.9·(N − 1) or fewer is not. If the audit itself catches a wrong result only with chance a, each audited result is found wrong with chance p·a, and a clean run of 3N/a is enough (`rule_of_three_imperfect_audit`). For an audit that catches half of the wrong results, that run is twice as long (`analysis/v2-figures.ipynb`, part 2).

| To rule out 1 wrong in | A clean run of this length is not enough | Shortest clean run that is enough | A clean run of 3N |
|---|---|---|---|
| 20 | 55 | 59 | 60 |
| 100 | 287 | 299 | 300 |
| 1,000 | 2,897 | 2,995 | 3,000 |

The second and fourth columns are what the two theorems give. The third is computed directly (`analysis/v2-figures.ipynb`, part 2).

The same arithmetic prices the first way. If a check catches every one of n results known to be wrong, drawn independently, that rules out a miss rate of 3/n or more (`rule_of_three`, with the miss rate in place of p).

The price is paid once for a producer, a guardrail and a kind of case. While all three stay the same, every later result that passes inherits the number. That is what makes the premise affordable. Auditing 300 results to trust one more would make no sense. Auditing 300 to trust the next hundred thousand does. A new model is a new producer. Its error rate is its own, and so is the way its mistakes line up with the check, so the audit is owed again.

The audit needs a source of truth that does not share the guardrail's mistakes. For a proof it can be a proof checker. For an empirical claim it can be a replication, or what happens later. Where none of these exists it is a person. This is one place where people fit under the premise: as the independent standard that a guardrail is measured against.

The number holds for the kind of case that was audited and for no other. A field experiment with 758 knowledge workers shows how sharp that edge can be. On tasks chosen to be within the reach of the AI, those who used it did better. On one task chosen to be outside it, they "were 19% less likely to produce correct solutions compared with those without AI" [DellAcqua]. A clean record on one kind of task says little about the next kind, and the record does not say where one kind ends.

In the sources we checked, few guardrails on research have paid this price. The one measured miss rate we found for models reviewing papers is not encouraging. Four models reviewed published articles into which flaws had been planted, and "detection rates varied from 17.0% to 60.5% across models" [LLM-review]. If a review that does not detect the flaw is counted as a pass, those are miss rates between 39.5% and 83.0%. Put into the formula, with every sound article passed, which is generous to the check, such a check takes a set of articles of which 30% are wrong to one of which between 14.5% and 26.2% are wrong (`analysis/v2-figures.ipynb`, part 1; the 30% is made up). Three cautions apply. The flaws were planted. Whether a review caught one was itself judged by a model. And the study says its models "were not the most expensive or largest models available" [LLM-review]. In a second study, 45 scientists rated the criticisms made by human and AI reviewers of 82 papers, and a reviewing agent scored above each paper's top-rated human reviewer on a composite measure. The same study found that "AI reviewers overlap far more than humans do (21% vs. 3% for cross-reviewer pairs)" [Kim], so a second AI reviewer repeats more of what the first one said. Neither study gives a miss rate for the strongest models on errors that were not planted.

This loop is no exception. Its reviewer has no measured miss rate. The first write-up passed with a score of 97, and by the standard of claim 2 that makes it a reviewed result and not a trusted one. Its theorems are in a different position. As formal statements they are trusted, because Lean checked them. What they mean is left to the reader, as with every formal proof.

### Where a person's own check is worth its cost

Now suppose the guardrails are in place and a result has passed. Should a person also check it before it is used?

Let p be the chance that the result is wrong after its checks, which is the number of claim 2. Let L be what it costs if a wrong result is used. A person's own check costs s, mostly in their time, and catches a share k of the wrong results. Checking then prevents an expected loss of p·k·L. For p and k above zero, the check costs less than the loss it prevents exactly when

L > s / (p·k)

(`signature_pays_iff`). The rule takes the person's check to turn away no right result. If it sometimes does, the value of what it wrongly turns away is a further cost of checking. Counted into s, that cost leaves the rule as it is and puts the line higher (`signature_line_rises_with_cost`).

That line is far out. If 1 trusted result in 100 is wrong and the person would catch half of those, the check pays only when a mistake costs more than 200 times the check. If the check is a week of an expert's time, a mistake has to cost nearly four years of it. At 1 wrong in 1,000, with a person who would catch one in ten, the multiple is 10,000 (`analysis/v2-figures.ipynb`, part 3).

![Three straight lines sloping down on logarithmic axes. The horizontal axis is the chance that a result is wrong after its checks, from 1 in 10,000 to 3 in 10. The vertical axis is the cost of a mistake in units of the cost of the person's check, from 3 to 200,000. The lines are for a person who would catch 10 percent, 50 percent and 90 percent of the wrong results, with the 10 percent line highest. Above a line the person's check costs less than the loss it prevents, and below it the check costs more. An arrow pointing left is labelled better checks move a result this way.](analysis/figures/v2_signature_line.png)

*Figure 2. Where a person's own check of a trusted result is worth its cost. Each line is L / s = 1 / (p·k) for one value of k. The numbers are not measurements.*

Three things follow.

**Better guardrails call for fewer second looks.** For a given s and k, the line rises as p falls (`signature_line_rises`), so fewer results lie above it. If no passed result is wrong, no check by a person pays, whatever a mistake would cost (`signature_never_pays_without_errors`). The formal part of a machine-checked proof is close to that end. By this arithmetic, rereading the steps of a proof that Lean accepted is not worth a person's time.

**A person who would catch nothing adds nothing by checking.** With k at zero, no cost of a mistake makes the check pay (`signature_without_checking_never_pays`). One writer on mathematics after language models calls this person ceremonial: "A ceremonial human who signs a result but cannot reconstruct its decisive transitions does not supply epistemic governance" [Studio]. It is also the usual position of someone set to watch a machine that does the job better than they do. Bainbridge described it in 1983 for the operators of automated plant: "the automatic control system has been put in because it can do the job better than the operator, but yet the operator is being asked to monitor that it is working effectively" [Bainbridge].

**A person's check is worth most where the guardrail did not look.** Here k is the share of the guardrail's misses that the person catches. By the logic of the second check, it is highest where the person's mistakes differ most from the guardrail's. The guardrail's own record names two such places. One is whether the checked statement says what was meant, which no machine check answers [Pollack]. The other is whether the case at hand lies inside the scope that was audited. Both are small jobs next to rechecking the result. For a formal proof, Pollack lists what has to be read: "only the outstanding assumptions, the formal statement of the theorem, and the definitions used hereditarily in stating the formal theorem must be read" [Pollack]. This third point is an argument from the model. We found no measurement of where people catch the most.

### Keeping the capacity up

The three additions need a person who still understands the field, and a reliable machine takes away the practice that kept the understanding ready. Bainbridge made the point about the operators of automated plant: "efficient retrieval of knowledge from long-term memory depends on frequency of use" [Bainbridge]. The paper's conclusion runs against intuition: "it is the most successful automated systems, with rare need for manual intervention, which may need the greatest investment in human operator training" [Bainbridge]. The account of firms quoted above gives the same warning about expertise that is let go: "lack of investment in an area of expertise early on may foreclose the future development of a technical capability in that area" [Cohen-Levinthal].

Two studies outside research show the effect going each way. At four endoscopy centres in Poland, doctors found adenomas in 28.4% of the colonoscopies they did without AI in the three months before their centres began to use AI, and in 22.4% in the three months after [Budzyn]. Its authors write that "Continuous exposure to AI might reduce the ADR of standard non-AI assisted colonoscopy", where ADR is that detection rate. Among professional Go players the opposite was seen: "humans began to make significantly better decisions following the advent of superhuman AI" [Shin]. Both studies compare a time before with a time after, and neither is an experiment or about science. Together they say that working beside a strong machine can wear a skill down or build it up, and that which one happens has to be measured.

Aviation measures it on a schedule. A pilot in command at a U.S. air carrier must have completed "A proficiency check within the preceding 12 calendar months in the aircraft type in which the person is to serve" [CFR-121]. The first write-up's supervised exam fits this job. It stops being a condition on each result and becomes a periodic check on each person who signs, in the kind of result they sign for. An exam built from wrong results of the kind that pass the guardrails would also measure k, the share of those that a signer catches. An exam built from easier errors would overstate it. We found no measurement of k for research results.

### Records that are slow to build

The white paper says where prestige came from: "Prestige from academics partially comes from their ability to do things which the layperson or even other academics cannot do" [WP]. Under the premise, producing a right result is no longer such a thing. Two records on the person's account could be. Each is a count of checked cases, and the cases arrive one at a time.

**A record of questions.** With each question the person registers a forecast: a probability that a stated outcome will follow, for example that another group will use the result within three years. A model's forecast of the same outcome is recorded beside it as the baseline. When the outcome is known, each forecast is charged its squared error, and the person's credit is the baseline's charge minus their own. Take an outcome that the person cannot influence. The expected credit is positive exactly when the person's forecast is closer to the true probability than the baseline's (`credit_pos_iff`). Repeating the baseline's forecast has an expected credit of exactly zero (`credit_copy_zero`). No forecast expects more credit than the true probability itself (`credit_le_honest`). Where the baseline's forecast is already the true probability, no forecast can expect to earn anything (`credit_le_zero_of_true_baseline`).

So over many forecasts the record rewards what the person saw that the baseline model did not. That holds only if the baseline is as good a model as the person could have consulted, since otherwise copying a better model would earn credit. The record covers outcomes that can be stated and scored, which is a part of what the white paper calls vision and not the whole of it. Its slowness is not a theorem. It comes from waiting for outcomes. One lucky forecast can earn credit, so a record of a few forecasts says little, and we have not worked out how many it takes.

Researchers can forecast some research outcomes. In the social and behavioural sciences, prediction markets among researchers called the outcomes of direct replications "with 73% accuracy (n = 103)" [Gordon]. The forecasters were also overconfident: "the actual replication rate was 49%" against an average market price of 0.627 [Gordon]. Whether people can beat a current model at this is not known. In one field, natural language processing, a model's research ideas were "judged as more novel (p < 0.05) than human expert ideas while being judged slightly weaker on feasibility" [Si-2024]. When 43 researchers then carried out ideas of both kinds, "the scores of the LLM-generated ideas decrease significantly more than expert-written ideas on all evaluation metrics" [Si-2025]. The lead the model's ideas had when first judged shrank once the work was done, and judging before the work is done is what this record scores. We found no study that compares people's forecasts of research outcomes with a model's, which is the comparison the record needs.

**A record of signatures.** Each signature names a result and a use, and some signed results are audited later. The arithmetic of a clean audit applies to the signer. Take a run of signed results that is fixed in advance, drawn independently and audited without misses. If the signer's signed results are wrong 1 time in N or more, a run of 3N comes out clean with a chance below one in twenty (`rule_of_three`). For 1 wrong in 100, a clean run of 300 audited signatures is enough to rule that out by this standard, and a clean run of 287 is not (`too_few_audits`).

A signature record can be padded. Someone who signs only results that were already nearly certain collects a clean record and has added nothing, in the same way that repeating the baseline forecast earns nothing. So the record has to be read against the result's account, which gives the chance that each signed result was wrong before the signature. A signer's record means something to the degree that their signed results fail less often than that.

Both records are untested proposals. The theorems show two things about them. The first cannot be built by repeating the baseline model, and the second takes about 300 audited cases to rule out 1 wrong in 100. Whether a hiring committee would read either as prestige is not something a theorem can show.

### What people are paid

Say a result costs c in all, people and machines together, and takes h hours of a person's time at wage w. Say the number of results bought is A·c^(−ε). The number ε measures how strongly buying responds to cost: when a result gets one percent cheaper, about ε percent more are bought. At a given wage, what people are paid in total is then

(w·h / c) × (spending on results)

(`pay_eq_share_mul_spending`). The first factor is the share of a result's cost that is people's time. It is at most one, because the cost of a result includes the people's time in it.

When results get cheaper, spending on them rises exactly when ε is above 1 (`spending_rises_iff`). Suppose a result gets no dearer, ε is at most 1 and the wage is unchanged. If the share that is people's time does not rise, people's total pay does not rise (`pay_not_rise`). So in that case total pay can rise only where the share rises. The share rises exactly when the other costs of a result fall by a larger factor than the people's time in it (`share_rises_iff`).

A made-up case shows both outcomes. Say a result becomes ten times cheaper and ε is 0.9, so that spending on results falls to 79% of what it was. If the result now takes a fifth of the human time it did, the share that is people's time has doubled, and total pay at the same wage rises to 159%. That needs people's time to have been at most half the cost to begin with. If the result takes a twentieth of the human time, the share has halved, and total pay falls to 40% (`analysis/v2-figures.ipynb`, part 4). In general the hours of human work rise exactly when h / h′ < (c / c′)^ε, with h′ and c′ the new time and cost (`hoursAtCost_rise_iff`). The number of results bought has to grow by a larger factor than the time per result shrinks.

Where people's time is already the whole cost of a result, the share has no room to rise. Total pay at an unchanged wage then cannot rise with ε at most 1, whatever the machines cost, as long as a result ends up no dearer than before (`pay_not_rise_from_full_share`). We take mathematics to be close to that case, since a proof needs little besides people's time. The white paper puts mathematics among the first fields to be replaced: "The fields AI can replace today are the abstract ones, like math and to an extent, machine learning" [WP]. Where most of the cost of a result is equipment, materials and trials, there is room on paper. We found no evidence on whether a machine would cut those costs by a larger factor than it cuts the people's time.

What is known about ε comes from two places, and neither is a measurement for research results as such.

The first is how firms respond when tax rules make research cheaper. A study of nine OECD countries from 1979 to 1997 estimated "that a 10% fall in the cost of R&D stimulates just over a 1% rise in the level of R&D in the short-run, and just under a 10% rise in R&D in the long-run" [Bloom-Griffith]. An earlier survey of such studies concluded "that a dollar in tax credit for R&D stimulates a dollar of additional R&D" [Hall-VanReenen]. Read into the model, with the amount of research done standing for the number of results bought, the first is ε a little under 1 in the long run. The second is ε = 1 for a credit that lowers the cost of all of a firm's research alike. If each dollar of such a credit brings one more dollar of research, the firm's own spending stays the same as its cost falls, and in the model that happens only at ε = 1 (`spending_kept`, `spending_falls`, `spending_rises`). A credit paid only on spending above a base leaves part of the firm's outlay at the old cost, and the same finding then puts ε below 1 (`below_proportional_of_outlay_kept_above_base`). The abstract does not say which kinds of credit the surveyed studies covered. These are firms, and falls in cost of the size a tax rule makes. We read only the abstracts of the two papers.

The second is one long series.

![Two line charts. The left chart shows United States spending on research and development as a percentage of GDP from 1953 to 2023. The total rises from 1.3 percent to about 2.8 percent by 1964, dips to 2.1 percent in 1978 and ends near 3.4 percent. The federal part peaks near 1.9 percent in 1964 and falls to about 0.6 percent. The business part rises from about 0.6 percent to about 2.6 percent. Other sources stay below 0.25 percent. The right chart shows the total since 1957 as a solid line between 2 and 3.5 percent, with three curves that start from the 1957 value: a curve for epsilon 0.5 that climbs to about 12 percent by 2022, a flat line for epsilon 1 at about 2.1 percent, and a curve for epsilon 1.5 that falls to about 0.4 percent.](analysis/figures/v2_rd_share_of_gdp.png)

*Figure 3. (a) U.S. spending on research and development as a share of GDP, by who paid [NCSES-RD]. (b) The total since 1957, beside what the model gives if the cost of a result doubled every 13 years [Bloom], for three values of ε. Panel (b) is a rough reading and not a measurement of ε.*

Panel (a) of Figure 3 shows U.S. spending on research and development as a share of GDP from 1953 to 2023 [NCSES-RD]. From 1957 on the total stayed between 2.07% and 3.43%. Over the same decades results got dearer. On one estimate, "the United States must double the amount of research effort every 13 years to offset the increased difficulty of finding new ideas" [Bloom]. Read as a price, that makes a result 32 times dearer in 2022 than in 1957, while the share of income spent on results went from 2.09% to 3.43%. Panel (b) sets what happened beside what the model gives for three values of ε. It takes the scale of buying, A, to grow in step with GDP, so that spending as a share of GDP moves as c^(1 − ε). With ε = 0.5 the share would have reached 11.8% of GDP. With ε = 1.5 it would have fallen to 0.37%. A value of 0.86 carries the 1957 share to the 2022 share (`analysis/v2-figures.ipynb`, part 4).

That reading is rough, for four reasons. The 13 years is an average for the whole economy since the 1930s, carried here to 2022. A result in [Bloom] is growth in productivity, which is one kind of result. One series cannot separate a response to cost from a change in how much of its income a country wants to spend on research. And the series covers decades in which results got dearer, so using it for a time when they get cheaper assumes that buying responds the same way in both directions. With those cautions, both readings point to a response near proportional or a little under it.

If that holds as results get cheaper, spending on results does not grow, and under a response below proportional it shrinks (`spending_kept`, `spending_falls`). People's total pay then rises only where the share that is people's time rises. The white paper's third answer stands on that reading. Asked whether what is left for people makes up for what was outsourced, it said "Likely not" [WP]. The model has one kind of result. That is its limit, and it is also where the white paper looks for the way out. Its answer to its fourth question, which it takes from a model, is "the emergence of entirely new categories of research that were previously economically infeasible" [WP]. New kinds of result would be new buying that one value of ε does not describe. Manufacturing has gone through both phases. There, "Demand was highly elastic at first and then became inelastic", and employment grew "for over a century" before technology reduced it [Bessen]. In the terms used here, elastic is ε above 1 and inelastic is ε below 1. The same abstract reports "a simple model of demand that accurately predicts the rise and fall of employment in the textile, steel and automotive industries" [Bessen].

Figure 3 also shows who has been paying. The federal part of the total fell from 67% in 1964 to 18% in 2022, and the business part rose from 0.86% of GDP to 2.59% over the same years [NCSES-RD]. In fiscal year 2024 universities got 55% of their research money from the federal government [HERD]. On this series the growth has been in the part paid by business.

### What each institution would do

This is the system the two accounts add up to, in outline.

- **A journal or archive** keeps the result's account. Each entry has the claim, its checks with their miss rates and scope, and the list of what has relied on it. Results that nobody signed are taken and marked as unsigned.
- **A hiring or promotion committee** reads the person's account: the questions a person registered and how their forecasts scored against a model's, the results they signed and how those held up against the chance of error before signing, what they built or taught, and whether their upkeep is current.
- **A funder** buys results by the result's account. It pays people for the three additions. It also pays for two things that no single result pays for: the audits that give guardrails their numbers, and the upkeep that keeps signers able to catch something.

### What the finding does not show

As far as we know no field keeps these two accounts, so claim 1 rests on an argument and on the record of one project. Outside formal libraries we know of no list of uses. The part on where the claims fail gives one way to start one.

The two records behind claim 4 have not been tried. We found no study comparing people's forecasts of research outcomes with a model's, and we know of no audited record of signatures in research.

Claim 5 is arithmetic about a model with one kind of result, one wage and one number for how buying responds to cost. The two readings of that number come from firms' research under tax rules and from one national series, and neither measures it for research results as such. The share of a result's cost that is people's time has not been measured for any field that we found.

A model may come to ask the questions, sign and decide the use as well. The part of the write-up on where the claims fail takes that up.

The rule of claim 3 counts expected cost and nothing else. A signature also does a second thing, which is to put a name on a result so that somebody answers for it. The part on where the two accounts disagree takes that up. Where a mistake cannot be priced, as with harm to people, L has no number and the rule gives no answer.

We found no measurement of p, k or s for research results. Figure 2 gives the shape of the trade and no threshold for any field. The audit arithmetic assumes that the audited results are drawn independently, come from the same producer and are of the same kind as the rest. An audit of easy cases says nothing about hard ones, and an audit of one model says nothing about the next.

The premise covers little today. Mathematics checked by a proof assistant is the clearest case. One company's release of results produced by a model came with "formalizations of many of the proofs in Lean" [OpenAI-math]. Outside formal proof, the sources we checked give no guardrail on research with a miss rate that is both known and low. The rest of this write-up is conditional on the premise, as the author asked.

## Methods: what "trusted" means

The author asks us to grant something: "we can probably take some results to be true assuming the proper guardrails are in place" (`input/author-direction-2026-12-03.md`). This part says what the write-up takes that to mean.

The difficulty is that nobody may have read the result. Trust in a paper has rested on people: its authors, and the referees who read it. A result that a model produced and a machine checked has neither. What it has is a record of checks, and a record of checks can show that errors are rare. It cannot show that there are none. So this write-up takes "can be taken as true" to mean one thing: among results that passed the same checks, the share that are wrong is known, and it is small enough for the use at hand.

A *guardrail* is a check on a result that is run by something other than whatever produced the result. We call a result *trusted* when four things are on record.

1. **A claim in a form that can be checked.** A formal statement, code and data that can be rerun, or a prediction with a date and a threshold. A claim that can only be read and judged gives a check nothing to hold on to.
2. **A check that does not share the producer's mistakes.** A proof checker, a rerun on other data, a replication, a person, or another model whose mistakes have been shown to differ from the producer's.
3. **A known miss rate.** The *miss rate* of a check is the share of wrong results that it passes. It is known either because the check has been tried on results known to be wrong, or because it follows from how the check is built. A proof checker is of the second kind. It is "a formal object that is much smaller and easier to understand than almost any non-trivial formal proof" [Pollack]. Where the miss rate is not known by itself, a count of the wrong results among those that passed can stand in for it, as the part on price explains.
4. **A stated scope.** The record says which statement was checked and on what kind of case. "True" then means true as stated.

None of the four names a person, and none asks whether anybody understood the result. The author's second direction was about exactly such results: "Generated by an AI, they still might be extremely useful, regardless if the person understood them or not" (`input/author-direction-2026-12-03.md`). A definition of trust that required a reader would rule that case out before anyone could look at it.

## Predictions registered in advance

The claim-first structure that the author asked for calls for predictions made before the results, with the date, the place they were recorded, the threshold and the outcome. This work has no experiment. What it has is two predictions about its own review loop, written into the plan of the second pass. The commit that added the plan, `6e6a602` of 3 December 2026, is the dated record, and no review of the second pass existed then (`chunks/v2-00-plan.md`). The first is about the four kinds of reviewer's point shown in Figure 4, below, and the second about the four kinds of direction shown in Figure 1.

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

## Attempts to break it

The five claims have been tested by the model that wrote them and by a second model. The first write-up, which they replace, passed its review and went once through an automated review of the whole branch. One person, the author, then stepped in and changed the question. We know of no person outside the project who has tested any claim.

### Who tested what

**The writer.** These checks are the weakest, because the writer chooses them and shares its own mistakes.

- Before every review round the Lean project is built, with an audit that fails on an unfinished proof or an added axiom (`lean/Audit.lean`). The build passed in all 24 rounds before this part was written, 18 in the first pass and 6 in the second. Each round's log is kept beside its review in `reviews/`.
- A script takes each quoted passage of 25 characters or more in the ledger and looks for it in the copies of the sources that were saved when they were read (`loop/check_quotes.py`). It searches all the copies together, so it would pass a passage that is credited to the wrong source, and it skips shorter quotations. It reports 311 passages checked and 5 not found, which are four titles and one sentence that a link interrupts. The copies are not in the repository, because most are under copyright.
- Where a claim said that something is enough, the writer tried to prove that less would do. Where it said that something cannot happen, the writer tried to build a case in which it does. `too_few_audits` came from the first kind of attempt: a clean run of 3N audits is enough to rule out 1 wrong in N, and the theorem shows that a run of 2.9·(N − 1) or fewer is not. `share_rises_iff` and the made-up case in the part on pay came from the second. With buying that responds a little less than in proportion, people's total pay can still rise, if the other costs of a result fall by a larger factor than the people's time in it.
- The plan said that the response of buying to cost had not been measured for research. A search for a measurement that would contradict claim 5 found two studies of firms' research under tax rules. One estimates that a 10% fall in the cost of research "stimulates just over a 1% rise in the level of R&D in the short-run, and just under a 10% rise in R&D in the long-run" [Bloom-Griffith]. The other, a survey, concludes "that a dollar in tax credit for R&D stimulates a dollar of additional R&D" [Hall-VanReenen]. The part on pay reads that as a proportional response, or as less than proportional for a credit paid only above a base. So both put the response at or under proportional, which is where claim 5's condition holds, and the plan's sentence was too strong.
- Figures 1 and 4 rest on sorting done by separate runs of the writing model. Two further runs sorted everything again without sight of the first sorting. What they found is given below.

**The reviewer.** A second model, from a different developer, reviewed every unit before it could pass (`loop/review.sh`). It is given the text, the Lean build log and the files the text relies on. It can run the build and it cannot edit. The first pass took 18 rounds, and the second had taken 6 before this part was written. A different developer is no assurance of different mistakes, since "larger and more accurate models have highly correlated errors, even with distinct architectures and providers" [Kim-errors]. We have not measured the reviewer's miss rate, so by the standard of claim 2 its passes make a result reviewed and not trusted. In those 6 rounds it filed four points under "Wrong" and eleven under "Needs a qualification". These are the four.

| Round | What the reviewer found wrong | What changed |
|---|---|---|
| Plan, round 1 | The theorems about a second check gave it no rate of its own for passing right results | The theorems were restated with that rate (`second_check_helps_iff`) |
| Plan, round 1 | The plan called a series that runs from 1953 to 2023 "sixty years of funding data" | The sentence names the years |
| Trust, round 1 | An audit of results that passed a check was said to measure the check's miss rate. It measures the share of passed results that are wrong | The two were separated, and `same_share_from_different_checks` gives two different checks that leave the same share |
| Accounts, round 1 | The text said that one of the author's directions had been hard for the sorter to place. The sorter's report lists four | The text says four, and gives how far the counts in Figure 1 could move |

**One automated review of the whole branch.** After the first write-up passed, the branch went once through a separate pipeline that reviews changes before they are published. Its review filed one finding: some of the short summaries written for the public progress page claim more than the sections they summarize (`reviews/branch-review-2026-12-03.md`). Those summaries had not gone through the reviewer. They were left as published, since the author's direction for the second pass says to keep the history. The summaries written for the second pass before this write-up was put together are entries 11 to 16 of `milestones.json`, and this time the reviewer was given them.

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

**A passed check was never the end of it.** Figure 4 shows every point the reviewer filed under "Wrong" or "Needs a qualification" in the 24 rounds before this part was written, sorted into the four kinds defined in the part on predictions: at the edge of a check (A), inside a check (B), reasoning with no check behind it (C), and wording, structure or process (D). The sorting was done by separate runs of the writing model that were given the four definitions and the reviews and were told to read nothing else (`loop/sorter-prompt.md`, `analysis/data/v2_sorter_run.md`).

![Two stacked bar charts, one above the other, with one bar for each of 24 review rounds. The upper chart counts the points the reviewer filed under Wrong, between 0 and 3 in a round. The lower chart counts the points under Needs a qualification, between 0 and 6 in a round. Each bar is split by kind. Most of the height in both charts is kind A, at the edge of a check. Kind B, inside a check, appears once, in the first round of the second pass. Kind C, unchecked reasoning, is the second most common. A dotted line separates the 18 rounds of the first pass from the 6 rounds of the second.](analysis/figures/v2_review_points.png)

*Figure 4. What the reviewer filed in each of the 24 review rounds before this part was written, by kind, as first sorted. The Lean build passed in every round. A second sorting gave 64 of the 68 points the same kind.*

In the first pass the reviewer filed 12 points under "Wrong" across 18 rounds, and the Lean build passed in all 18. The first sorting put 10 of the 12 at the edge of a check, none inside a check and 2 under wording or structure. So the mathematics was checked throughout, and what the reviewer found wrong was mostly what the prose said about checked things: a theorem cited for more than it proves, an observational study called an experiment, a fact about a source that the ledger does not hold.

The second pass had 4 points under "Wrong" in its 6 rounds before this part was written. The first sorting put one at the edge of a check, one inside a check and two under unchecked reasoning. The point inside a check is the plan's theorems about a second check. They were true as Lean accepted them, and they described a narrower case than the plan's sentence did. Both runs that sorted the point filed it there, and both said they had also considered the edge of a check for it. Whichever kind it is, Lean could not have caught it. Lean decides whether a proof proves its statement. Whether the statement is the one that was wanted is the question Pollack calls informal [Pollack].

All of this rests on how one model read another model's points, so a fresh run sorted all 68 points again without seeing the first sorting. The two sortings give the same kind to 64 of the 68. The four that differ all lie between the edge of a check and unchecked reasoning. That line is soft. The two runs behind the first sorting drew it differently by their own account, and the run that sorted everything again listed 17 points it found hard to place on it (`analysis/data/v2_sorter_run.md`). On the second sorting 9 of the first pass's 12 points under "Wrong" are at the edge of a check, 1 is unchecked reasoning and 2 are wording or structure. Neither sorting puts any of the 12 inside a check.

The author's 17 directions were sorted again as well, by a run that read no review. It gave every row the same kind as the first sorting: 3 about the question, 10 about the bar, 4 about use and form, and none that corrects a result. It named the same four rows as hard to place. It also noted a slight pull toward correction for one more row, the author's question about results in a vacuum (`analysis/v2-figures.ipynb`, part 6; `analysis/data/v2_sorter_run.md`).

This is what the fourth record of a trusted result, its scope, is for, and it is the work a signature names: someone has to say that the checked statement is enough for the use. In this project a second model did that comparing in every round, and no person on record did. Pollack wrote in 1997 that the informal question "cannot be answered by a machine" [Pollack]. Here a machine worked on that question in every round, and on the same question about sources and numbers, and found the mistakes of kind A in Figure 4. How many it missed we do not know.

**The first write-up passed, and its problem was then changed.** The first write-up went through 18 review rounds and finished with a score of 97. The author then set its central problem aside. This is the project's one case of a person replacing the central problem of a write-up that had passed its checks. The checks, and a second model checking the text against the question it was given, did not say that the question should be different, and nothing in the loop asked them to. It is one event. It shows that this author changed this question. It does not show that a model could not have.

## Where it fails

**Where no check has a known miss rate.** The two accounts start from a trusted result, and outside formal proof we found no guardrail on research with a miss rate that is both known and low. In one study four models reviewed articles into which flaws had been planted, and "detection rates varied from 17.0% to 60.5% across models" [LLM-review]. Where a result is only reviewed, who stands behind it is still part of the evidence that it is right. The result cannot then be valued without the person, and the two accounts cannot be fully separated. For such results the first write-up's problem, a credential that can be faked, is still the live one.

**When a model asks, signs and uses.** Nothing in the argument shows that the three additions must stay with people. In one field, natural language processing, a model's research ideas were "judged as more novel (p < 0.05) than human expert ideas" [Si-2024]. When researchers carried out ideas of both kinds, the model's ideas lost more of their scores, "closing the gap between LLM and human ideas observed at the ideation stage" [Si-2025]. The record of questions is built to measure this. If people's credit against a model's forecasts averages zero or less over many questions, the record gives them nothing for foresight. What is left is narrow: wanting an outcome, accepting a risk and carrying the consequences. One framework keeps the first with people, as judgments about "which questions matter and what findings mean for human ends" [Heidari-Mohseni]. Medical journals keep the last, since authorship "implies responsibility and accountability for published work" [ICMJE]. That is little work for each result. Where the other costs of a result stay large next to that time, the share of the cost that is people's time is small, and in the arithmetic of claim 5 people's total pay for research is that small share of the spending (`pay_eq_share_mul_spending`). If the other costs shrink as well, the share need not be small. It rises when they fall by a larger factor than the people's time does (`share_rises_iff`).

**Where the check at the edge is also a machine.** In this project a second model compared each sentence with the theorem or source behind it, and no person on record did. If that holds up elsewhere, the reading that a signature rests on goes to a machine, and the person keeps the deciding and the answering. The line of claim 3 then applies to the model's check as it does to a person's, with the model's cost in place of s and the share it catches in place of k (`signature_pays_iff`). We know neither number for this project's reviewer.

**Where nobody keeps a list of uses.** Half of the result's account is a list of what has relied on the result, and outside formal libraries we know of no such list. One way to start one is for an archive to ask each submission for two lists in place of one: the earlier results it rests on, meaning it would fall if they were wrong, and the ones it only mentions. A formal library produces the first list by machine. Computational work could produce it from the code and data it loads. Elsewhere the authors would have to declare it, and a declared list is unchecked. We know of no field that has tried this. Until one does, the worth of a result outside formal fields is read from its checks alone.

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

### What these tests do not show

Every test here was run inside the project. The sorting behind Figures 1 and 4 was done by the writer's own model. Sorting everything twice shows that the model reads almost every point the same way a second time. It does not show that the reading is right. The explanations under "What the two accounts explain" are readings of sources that were written for other purposes, and none of those sources tests the two accounts.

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
| 3 December | The reviewer's provider refused a request partway through the first attempt to review the unit that holds this write-up's opening and closing parts (`chunks/v2-04-frame.md`), for lack of credit, and no review was written. Credit was added and the review was run. It found that the abstract said the first write-up had passed 18 rounds of review, when 8 of the 18 had failed | `reviews/v2-04-frame-round1.md`; `responses/v2-04-frame-round1.md` |

What was tried first was the first pass. Its sections failed 8 review rounds on the way and were revised, and the finished write-up passed with nothing filed against it under "Wrong" or "Needs a qualification" (`reviews/paper-round1.md`). No check ended it. The author did, and gave the reason: "We know models are really good at science now, so we can probably take some results to be true assuming the proper guardrails are in place" (`input/author-direction-2026-12-03.md`).

## Standing prediction

These are drafts. A standing prediction commits its author, and the author has not committed to these. `[AUTHOR NEEDED: the author's commitment to the two predictions below, or changes to them. Until then they are the writing model's drafts.]`

**Draft 1. Where the check is a proof assistant, most of what is later found wrong is at its edge.** Take any set of machine-made results that was published with machine-checked proofs, and any later public account of what was found wrong with them that lists ten or more faults. Fewer than half of the faults will be inside the check, meaning that the checker accepted a proof it was built to reject. The rest will be at its edge: the checked statement was not the statement claimed, or the case at hand lay outside it. Check date: 31 December 2028. What would count against it: one such account in which half or more of the faults are inside the check. The writing model's own forecast that none turns up by then is 0.8.

**Draft 2. Nobody hands over all three additions and does as well.** By 31 December 2028 there will be no documented case of a research programme that ran for a year or more on machine-made results while no person chose its questions, signed for any result or decided any use, with outcomes no worse than those of comparable programmes in which people did. This is the test that would show claim 1 false. What would count against it: one documented case. The writing model's own forecast that none turns up by then is 0.9.

Counterexamples to either can be posted as issues on the public repository that holds this write-up. Neither draft has a baseline forecast from someone who has not seen ours, so by claim 4 they can be scored and cannot earn credit.

## Accountability

**The author** set the question, the rules of the loop and the pass mark, changed the reviewing model, asked for a public record, redirected the loop after the first write-up, and asked for this structure. Those are the 17 directions in `analysis/data/v2_author_directions.csv`. The record says that the author read the first write-up's three receipts (`input/author-direction-2026-12-03.md`). It does not say what else the author has read, and it does not record the author examining or signing any theorem, number or quotation. `[AUTHOR NEEDED: what the author has read, and whether the author signs any result of this write-up and for what use. Until then, by the write-up's own claim 1, every result in it is unsigned.]` The title is the first of three options offered to the author in `chunks/v2-04-frame.md`. `[AUTHOR NEEDED: the author's choice among the three, or a title of the author's own. The choice changes no claim.]`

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

## References

The exact words relied on from each source are in `sources/ledger.md`.

- **[WP]** "Erosion of Academic Prestige", `input/white-paper.md` in this repo. Read in full.
- **[Heidari-Mohseni]** Hoda Heidari, Aydin Mohseni. "Why and How to Do Science When AI Is Better at It: A Framework Grounded in Human Understanding and Direction." arXiv:2610.36116v3, 6 November 2026. https://arxiv.org/abs/2610.36116
- **[Studio]** Oliver López Corona. "From Authorial Mathematics to Studio Mathematics: Ecobiontic Forms of Proof after Large Language Models." arXiv:2608.22194, 23 August 2026. https://arxiv.org/abs/2608.22194
- **[OpenAI-math]** OpenAI. "Sharing AI progress in mathematics." 6 October 2026, updated 15 October 2026. https://openai.com/index/sharing-ai-progress-in-mathematics/
- **[LLM-review]** Bastien Le Guellec, Su Hwan Kim, Raphael Bentegeac, Aghiles Hamroun. "Major Revision, Minor Accountability: LLMs as Reviewers of Published Articles in Top-Tier Journals." arXiv:2610.31414, 22 October 2026. https://arxiv.org/abs/2610.31414. Authors' summary: Le Guellec and Kim, "Down the rabbit hole of LLM peer review", 11 November 2026, https://radiologyai.substack.com/p/down-the-rabbit-hole-of-llm-peer
- **[Kim]** Seungone Kim, Dongkeun Yoon, Kiril Gashteovski and 55 others, the last of them Graham Neubig. "On the limits and opportunities of AI reviewers: Reviewing the reviews of Nature-family papers with 45 expert scientists." arXiv:2605.20668, 20 May 2026. https://arxiv.org/abs/2605.20668
- **[arXiv-stats]** arXiv. Monthly submissions, CSV at https://arxiv.org/stats/get_monthly_submissions (page: https://arxiv.org/stats/monthly_submissions).
- **[DellAcqua]** Fabrizio Dell'Acqua, Edward McFowland III, Ethan Mollick, Hila Lifshitz-Assaf, Katherine C. Kellogg, Saran Rajendran, Lisa Krayer, François Candelon, Karim R. Lakhani. "Navigating the Jagged Technological Frontier: Field Experimental Evidence of the Effects of Artificial Intelligence on Knowledge Worker Productivity and Quality." Harvard Business School Working Paper 24-013, September 2023. https://www.hbs.edu/faculty/Pages/item.aspx?num=64700
- **[Gordon]** Michael Gordon, Domenico Viganola, Anna Dreber, Magnus Johannesson, Thomas Pfeiffer. "Predicting replicability—Analysis of survey and prediction market data from large-scale forecasting projects." PLOS ONE 16(4):e0248780, 2021. https://doi.org/10.1371/journal.pone.0248780
- **[HERD]** National Center for Science and Engineering Statistics. "Universities Report 8.1% Growth in R&D Expenditures in FY 2024, Reaching Over $117 Billion." NSF 26-305. https://ncses.nsf.gov/pubs/nsf26305
- **[Pollack]** Robert Pollack. "How to Believe a Machine-Checked Proof." BRICS Report Series RS-97-18, University of Aarhus, July 1997. https://www.brics.dk/RS/97/18/BRICS-RS-97-18.pdf
- **[Rudner]** Richard Rudner. "The Scientist Qua Scientist Makes Value Judgments." Philosophy of Science 20(1):1–6, January 1953. https://doi.org/10.1086/287231 (copy read: https://www.inters.org/files/scientist-qua-scientist.pdf)
- **[Eypasch]** E. Eypasch, R. Lefering, C. K. Kum, H. Troidl. "Probability of adverse events that have not yet occurred: a statistical reminder." BMJ 311(7005):619–620, 1995. https://doi.org/10.1136/bmj.311.7005.619 (abstract read at https://pmc.ncbi.nlm.nih.gov/articles/PMC2550668/)
- **[Kim-errors]** Elliot Kim, Avi Garg, Kenny Peng, Nikhil Garg. "Correlated Errors in Large Language Models." arXiv:2506.07962, 9 June 2025. https://arxiv.org/abs/2506.07962. The arXiv record says "Accepted to ICML 2025".
- **[ICMJE]** International Committee of Medical Journal Editors. "Defining the Role of Authors and Contributors." Section II.A of the Recommendations for the Conduct, Reporting, Editing, and Publication of Scholarly Work in Medical Journals. https://www.icmje.org/recommendations/browse/roles-and-responsibilities/defining-the-role-of-authors-and-contributors.html
- **[MIT-license]** Open Source Initiative. "The MIT License." https://opensource.org/license/mit
- **[Bainbridge]** Lisanne Bainbridge. "Ironies of Automation." Automatica 19(6):775–779, 1983. https://doi.org/10.1016/0005-1098(83)90046-8 (copy read: https://ckrybus.com/static/papers/Bainbridge_1983_Automatica.pdf)
- **[Budzyn]** K. Budzyń, M. Romańczyk and 19 others, the last of them Y. Mori. "Endoscopist deskilling risk after exposure to artificial intelligence in colonoscopy: a multicentre, observational study." Lancet Gastroenterology & Hepatology 10(10):896–903, October 2025. https://doi.org/10.1016/S2468-1253(25)00133-5
- **[Shin]** Minkyu Shin, Jin Kim, Bas van Opheusden, Thomas L. Griffiths. "Superhuman artificial intelligence can improve human decision-making by increasing novelty." Proceedings of the National Academy of Sciences 120(12):e2214840120, 2023. https://doi.org/10.1073/pnas.2214840120
- **[CFR-121]** Code of Federal Regulations, title 14, part 121, sections 121.1 and 121.441, as in force on 1 January 2026. https://www.ecfr.gov/current/title-14/section-121.441
- **[Si-2024]** Chenglei Si, Diyi Yang, Tatsunori Hashimoto. "Can LLMs Generate Novel Research Ideas? A Large-Scale Human Study with 100+ NLP Researchers." arXiv:2409.04109, 6 September 2024. https://arxiv.org/abs/2409.04109
- **[Si-2025]** Chenglei Si, Tatsunori Hashimoto, Diyi Yang. "The Ideation-Execution Gap: Execution Outcomes of LLM-Generated versus Human Research Ideas." arXiv:2506.20803, 25 June 2025. https://arxiv.org/abs/2506.20803
- **[NCSES-RD]** National Center for Science and Engineering Statistics. "Long-Term Trends Show Decline in Federally Funded R&D as a Share of GDP while Business-Funded R&D Share Increases." NSF 25-334, 24 April 2025. https://ncses.nsf.gov/pubs/nsf25334
- **[Bloom]** Nicholas Bloom, Charles I. Jones, John Van Reenen, Michael Webb. "Are Ideas Getting Harder to Find?" American Economic Review 110(4):1104–1144, 2020. https://doi.org/10.1257/aer.20180338 (copy read: https://web.stanford.edu/~chadj/IdeaPF.pdf)
- **[Bessen]** James Bessen. "AI and Jobs: the role of demand." NBER Working Paper 24235, January 2018. https://www.nber.org/papers/w24235
- **[Bloom-Griffith]** Nicholas Bloom, Rachel Griffith, John Van Reenen. "Do R&D tax credits work? Evidence from a panel of countries 1979–1997." Journal of Public Economics 85(1):1–31, 2002. https://doi.org/10.1016/S0047-2727(01)00086-X
- **[Hall-VanReenen]** Bronwyn H. Hall, John Van Reenen. "How effective are fiscal incentives for R&D? A review of the evidence." Research Policy 29(4–5):449–469, 2000. https://doi.org/10.1016/S0048-7333(99)00085-2
- **[Cohen-Levinthal]** Wesley M. Cohen, Daniel A. Levinthal. "Absorptive Capacity: A New Perspective on Learning and Innovation." Administrative Science Quarterly 35(1), from page 128, March 1990. https://doi.org/10.2307/2393553
