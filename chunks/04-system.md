# 4. Three receipts

A paper used to answer three questions at once. Is the result right? Does somebody understand it? Did the authors know where they were going? One document could carry all three answers because one process produced all three. AI has pulled them apart. It can deliver a correct result that nobody understands and nobody planned. An evaluator who still reads a paper as the answer to all three is being told, at most, about the first.

The proposal is to ask for the three answers separately, each as a record that someone else can check without taking the author's word. The white paper already has a name for such a record: "Math proofs will become receipts showing that a tool works" [WP]. We keep the name and ask for three receipts.

## The checked claim

The first receipt says that the result has been checked by something other than its author. What counts depends on the field.

- In mathematics and parts of computer science it is a proof that a proof assistant accepts, the software described in section 3 that checks every step of a formal proof. Lean is the one used here. The math in this write-up carries that receipt. The Lean build passes, and it would fail if a proof were unfinished or an axiom had been added (`lean/Audit.lean`).
- For computational work it is a rerun. Someone other than the authors ran the code on the data and got the reported numbers.
- For experimental work it is an independent replication, which is slow and costly.

The record holds what was claimed, how it was checked, who or what checked it, when, and where the materials are.

A formal proof leaves one gap, and the record should say whether it was closed. The proof assistant checks that a formal statement follows. In the words of Heidari and Mohseni, "formal verification shows that a formalized statement follows, given the formalization and a trusted checker" [Heidari-Mohseni]. It does not check that the formal statement says what the prose around it claims. This write-up ran into that. In the first review of its plan the Lean build passed, and the reviewer still found a sentence that claimed more than the theorem it cited (`reviews/00-plan-round1.md`). The same happened in section 1 and again in section 2 (`reviews/01-signal-round1.md`, `reviews/02-instruments-round1.md`). Comparing the statement with the claim is a separate check.

A rerun leaves a gap of the same kind. It shows that the code, run on the data, gives the reported numbers. It does not show that the code does what the paper says it does, or that the data are what the paper says they are.

So this receipt says that the claim passed the check named in the record, with the gaps that check leaves. It says nothing about a person. In formal fields a result can now arrive with this receipt and with nobody who understands it. One AI company's release of new mathematical results came with Lean proofs for many of them [OpenAI-math], and as Heidari and Mohseni put it, "Formal verification can establish that such a proof is correct without any human grasping it" [Heidari-Mohseni].

## The examined person

The second receipt says that a named person answered questions about the result under supervision, without an AI answering for them, and passed. Section 2 described the exam. The record holds who was examined, on which result, when, under what conditions and with what score.

Authors come first. A venue that asks its authors for this receipt gets what the signed statement of section 2 only claims.

Readers can earn it too. Anyone who passes the exam on a result holds the same receipt for it. In the greCAPTCHA study one participant scored nearly as well on a stranger's paper as on their own, having recognized the paper as relevant to their own research area [greCAPTCHA]. As a test of authorship that was a miss. As a record of who can answer for the result, it may be the right call.

Counting these receipts makes a distinction measurable that so far has only been argued. Heidari and Mohseni separate a *verified* finding, "a claim whose correctness has been checked by methods the community accepts", from an *understood* one, where "members of the community can explain, defend and contest it" [Heidari-Mohseni]. With receipts, every result has a number: how many people have been examined on it. A result with a checked claim and no examined person is verified and, as far as the record shows, not understood. A field can then watch one figure, the share of its checked results that at least one person has been examined on. Heidari and Mohseni warn that it can fall: "If AI output grows faster than human capacity to absorb it, the share of verified findings that are understood will fall" [Heidari-Mohseni]. As far as we know, no field counts it today.

Two side effects would follow. A clear paper would collect more of these receipts than an obscure one that interests as many people, because more of its readers could pass an exam on it. And understanding someone else's result would earn credit, where at present careful reading earns little that anyone records.

What this receipt costs to fake was worked out in section 2. It is a / β, the cost of an attempt divided by the chance of passing unprepared. A person who can learn the result for less than that never does better by guessing, and keeping out the people who cannot takes an exam whose a / β is at least the prize.

## The scored bet

The third receipt is for vision, which the white paper says "still falls mostly to humans" [WP]. It is also the hardest of the three to see.

When the work is released the researcher writes down three things: something that will later be known to be true or false, a date by which it will be known, and a probability. For example:

- "An independent group will reproduce the main result by the end of 2028. Probability 0.8."
- "This method will be part of at least one system in production use by 2030. Probability 0.3."
- "The conjecture in section 5 will be settled by 2031. Probability 0.5."

When the date comes the bet is charged the squared error. A bet placed at probability q is charged (1 − q)² if the thing happened and q² if it did not. Forecasters call this the Brier score [Gneiting-Raftery], and a lower charge is better.

The rule is chosen for one property, proved in `lean/ResearchEvaluation/Direction.lean`. Suppose the researcher really believes the probability is p and writes down q instead. The expected charge goes up by exactly (q − p)² (`brier_gap`). So the best number to write is the one you believe (`honest_is_best`), and no other number does as well (`honest_is_uniquely_best`). Statisticians call a rule with this property strictly proper [Gneiting-Raftery]. Overclaiming in an abstract is free today. Under this rule it has a price.

A raw score would reward betting on sure things. So credit is given against a *baseline*: a forecast for the same bet made at the same time by someone else who has not seen the researcher's number, such as the average forecast of other researchers in the field or the forecast of an AI model. The credit is the baseline's charge minus the researcher's. Write p for the true chance of the outcome, q for the researcher's number and c for the baseline. Three facts about the credit a researcher can expect follow.

- It is positive exactly when the researcher's number is closer to the true probability than the baseline is (`credit_pos_iff`).
- Copying the baseline earns zero (`credit_copy_zero`). If the baseline is the best available AI forecast, a person cannot earn credit by asking that AI. The receipt measures what the person adds to the machine.
- A researcher who knows p and writes it down can expect to earn (c − p)² (`credit_honest`), and nobody can expect to earn more on that bet (`credit_le_honest`). The credit is largest where the baseline is most wrong.

The credit is a plain difference on purpose. A common way to score forecasts against a reference divides by the reference's score, and that form is "generally improper, even if the underlying scoring rule S is proper" [Gneiting-Raftery], which means it can pay a forecaster to shade the number. With the difference, the honest number stays the best one, as the last fact says.

That last fact is what makes this a measure of vision. Carlini writes that "the magnitude of your contribution is judged, in a very real sense, by counting the months between when you publish, and when the next person would have" [Carlini]. A bet scored against the field's forecast pays for something close to that: seeing what the others did not yet see.

There is evidence that researchers' forecasts carry information. Four projects asked researchers to forecast which published findings in the social and behavioural sciences would replicate, before the replications were known. Each project ran a survey and then a prediction market among the researchers. In the market they traded contracts that "paid one token if a finding was replicated, and zero tokens if it was not replicated", so a contract's price reads, with some caveats, "as a collective forecast of the probability of a study replicating" [Gordon]. A final price of 0.50 or more was counted as a forecast that the finding would replicate. Pooled over 103 findings, the markets called the outcome correctly 73% of the time and the surveys 66% [Gordon]. The forecasters were also overconfident: the average market price was 0.627, and 49% of the findings replicated. A scoring rule charges for exactly that.

Two existing practices are bets with parts missing. The vision statement that TMLR will collect from each author [TMLR-2026] has no date, no probability and no score. Adding them turns two sentences an AI can write into a record that can be scored. A referee report is the other. A reviewer who writes "the main claim will hold up under replication, probability 0.6" has made a bet, and a reviewer's record of scored bets would give credit for work that is now largely unpaid and unseen. Section 3 argued that this attention is the scarce input.

## Who would use them, and how

| | Today | With receipts |
|---|---|---|
| A journal or conference | Accepts or rejects a paper | Records which receipts each result has: whether the claim was checked, which authors were examined, what bets were placed |
| A hiring or promotion committee | Counts papers and weighs venues | Looks at no more than three works the candidate chooses [Simons-TCS], each with its receipts. The candidate's talk and questions are the exam. For people with enough years, the record of scored bets |
| A funder | Counts papers per grant | Counts checked results and the people examined on them, students included, and scores the bets the proposal made |

A result's record could be as short as this.

```
Result      Every added imitator lowers the worth of a credential (more_imitators_lower_value)
Checked     Lean 4 proof, builds with no added axioms. Statement compared
            with the prose by an AI reviewer (reviews/01-signal-round2.md)
Understood  no person examined yet
Bets        none placed
```

This is the true record of one result in this write-up. It was produced by one AI model and reviewed by another. By the standard proposed here it is verified and not understood, until its author or a reader is examined on it.

## What this does not show

As far as we know, nobody has run the three receipts together. The second has one prototype study. The third has never been tried in this form. The evidence that researchers' forecasts carry information is about whether findings in the social and behavioural sciences would replicate, which is far from forecasting what a line of research leads to.

A bet needs an outcome that someone can judge, and a judge. Much of what makes research valuable is hard to pin down that way. The system can only score what can be settled, so bets have to be chosen with that in mind, and some good work will have none.

The honesty result is about a bettor who is rewarded in proportion to the credit. A prize for the best record in a field is a different reward, and we have not modeled what it does to the numbers people write.

The honesty result and the three facts about credit also take the chance of the outcome as fixed and out of the bettor's hands, and they take the baseline as set without sight of the researcher's number. Two of the example bets above can fail the first condition. A researcher can work to get their own method into production, and can settle their own conjecture, even in private before placing the bet. Where the bettor can move the outcome, the score pays for moving it as well as for foreseeing it.

One bet says little. A forecast of 0.7 should fail three times in ten. A record of bets takes years to mean anything, so for people early in a career the first two receipts have to carry the weight.

Any measure that is rewarded invites gaming. These three were chosen so that the cheap way to game each is to do the thing: check the claim, learn the paper, write down what you believe. We have shown that only in small models. For the exam it holds only for people who can learn the paper cheaply, or once the exam is strong enough to keep everyone else out (section 2).
