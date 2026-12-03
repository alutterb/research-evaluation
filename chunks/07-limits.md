# 7. Where this could be wrong

Each section ended with what it does not show. This one takes the objections that could sink the argument as a whole, strongest first, and says for each what we can answer and what we cannot.

## The loop closes

The strongest objection is the white paper's own. It is a closed-loop system that produces usable results without people [WP], and it comes in two strengths.

In the weaker form AI takes over the human steps one at a time, such as checking a result or picking the next question. Then the share f of work that needs a person falls, and the cap of section 3 rises with it (`lower_share_higher_cap`). In mathematics this has happened to checking the steps of a proof. The evidence that it has not happened to reviewing is one study, which ran four models that were current in 2026 on 200 published articles from journals in general science, life science and clinical medicine [LLM-review]. Three reviews in four recommended major revision or rejection for articles the journals had already published, and the four models reached the same decision on 21 of the 200. The study had no human reviewers reading the same articles to compare with. We cannot say how long its result holds.

In the stronger form results stop passing through people at all. One AI system builds on what another produced, and people receive finished products together with tests that show they work. Inside such a loop f is zero and the argument of section 3 has nothing to say. That argument is a statement about results a person must trust or understand before they are used, and inside the loop there are none.

What we can say is where people still stand if that happens. They stand at the boundary of the loop, in two places. Someone decides what the loop is for. And someone decides whether to trust a product whose test is slow, costly or missing, which is the case for a drug's long-term effects and for anything that is used only once. The experiment with knowledge workers in section 5 is a small picture of that boundary. On the task chosen to lie outside what the AI could do well, the people who used it were wrong more often than those who did not [DellAcqua].

The proposed system would show which way this goes. The first receipt takes whatever checking AI can supply. For the third, the baseline can be an AI's forecast, and then a person can expect credit only when their number is closer to the true probability than the AI's (`credit_pos_iff`). If the AI's forecast is already the true probability, no forecast can expect to earn anything against it (`credit_le_zero_of_true_baseline`). If AI forecasts became that good, a field that kept these records should see its people's credit against the AI baseline average zero or less over many bets. That would be the evidence that vision had been handed over as well. We know of no such evidence today.

Heidari and Mohseni answer the same objection by taking it as a starting point that "one indispensable aim of science is durable, collective human understanding of the world" [Heidari-Mohseni]. We have not leaned on that. A reader who holds it has a further reason to want the second receipt. A reader who does not is left with the conditional argument above.

## Knowing things pays less

This is the white paper's fear for the university, that "the value of knowing things to do work decreases" [WP], and section 6 could not answer it. The receipts raise what it costs to fake a credential. They do nothing for the prize. A credential that nobody fakes is worth exactly the prize (`value_without_imitators`), so if employers pay less for people who know things, an exam record certifies something that fewer of them will buy. What we have against that is the conditional argument of section 3. Where a result has to be chosen, checked and understood by a person before it is used, people who know things are needed. We do not know how much of the work that graduates are hired for is of that kind. What employers pay graduates over the coming years would show it, and that is outside what this write-up measured.

## The exam is beaten

An exam protects a prize up to a / β (section 2), and we found no measurement of β for the one exam of this kind that we know of. The study behind it had one participant who prepared with an AI and still scored 1.3 out of 100, and its participants had not been told the exact purpose of the test [greCAPTCHA]. A person with a week, an AI tutor and a job at stake is a different case.

Part of this worry dissolves. An AI tutor may help a person get through unprepared. It may also make learning cheaper. If a person uses one to study a paper until they can answer questions about it alone, under supervision, they have learned the paper. In the terms of section 2 the tutor lowered that person's cost of learning, and a person who can learn a paper for less than a / β never does better by guessing (`learning_beats_guessing`). A tutor that makes learning cheap moves people into that group.

The part that does not dissolve is supervision. Everything depends on the person answering without help in the room. The prototype was tested in person. One journal will ask authors to record video of themselves taking the exam [TMLR-2026]. If remote supervision cannot be made to work, the second receipt costs a trip to a testing room, and it would likely be used for hiring and degrees and rarely for single papers.

Exams can also be unfair. The study's authors name "Language proficiency, career stage, disability, anxiety, and unequal testing conditions" as things that may change what a person is able to show [greCAPTCHA]. In the prototype study three junior authors scored worse on their own papers than on a stranger's, and about one author in five was classed as a non-author at the best cut-off [greCAPTCHA]. An exam used as a gate with no appeal would punish real authors. Section 2 said a failed exam should lead to a conversation with a person. That adds a cost that we have not counted.

## The bets are gamed

The scoring rule of section 4 makes the honest number the best one to state for a given bet (`honest_is_best`, `honest_is_uniquely_best`). It does not choose the bets, and that is where the gaming would be.

A researcher can bet on things they control, such as their own next paper. So the outcome has to be judged by someone else and be out of the bettor's hands. A researcher can also keep to safe, small questions. Scoring against a baseline takes most of the gain out of the safe ones. On a sure thing the baseline is already close to the truth, and the most a bet can expect to earn is the squared gap between the two (`credit_honest`, `credit_le_honest`). The baseline does not make a question matter, so someone has to weigh bets by what is at stake, and we have no rule for that. The reward also has to follow the credit itself. Section 4 noted that a prize for the best record in a field is a different incentive, and we have not modeled it. A baseline made of colleagues' forecasts can be rigged by colleagues. An AI's forecast is at least out of their hands.

We have no fix for the slow problem. The white paper notes that abstract discoveries become useful "often decades after someone proves them" [WP]. A bet that settles in thirty years rewards nobody in time. Bets have to be placed on nearer signs, and near signs are a weaker measure of vision than the thing itself.

## It protects insiders, or it burdens them

One complaint is that this is a wall built by academics to keep outsiders out. The receipts are open to anyone (section 6). The white paper's high school student who generates a thesis [WP] can have the first receipt for it as soon as the result is checked. If they then learn it well enough to pass the exam, they hold the second, and they deserve the standing that goes with it. What the system removes is standing for work its holder cannot answer for. That applies to professors as much as to anyone.

The opposite complaint is that honest researchers get more forms to fill in while the flood continues. The costs are real. The exam took 15 minutes in the prototype, and its authors say it should be longer [greCAPTCHA]. A bet is a few lines. The first receipt is the expensive one where it means an independent replication. Against that, the current filter is costly too. One editor spent 20 to 25 hours on interviews for eight papers [TMLR-interviews], and on one widely used system for handling submissions it now takes an average of 4.5 invitations to get one review, nearly double the 2018 figure [Silverchair].

## It fits only some fields

The sharpest numbers here come from mathematics and machine learning. The three-hour figure is for mathematics [OpenAI-math]. The participants in the exam study "primarily came from cognitive science and computing disciplines" and were recruited in one city [greCAPTCHA]. The white paper says the fields AI can replace today are "the abstract ones" [WP].

In a field where a result needs a year of experiments or a cohort of patients, an honest paper is still costly to produce, and for honest work the argument of section 1 predicts a smaller problem. A paper whose experiments were never run is another matter. The list of papers with placeholder sentences in section 5 includes 22 published in journals [Placeholders], and the post does not establish whether the experiments behind them were run. So the first receipt, a rerun or a replication by someone else, matters most where it costs most. Authors who took up language models posted more on bioRxiv and SSRN as well as on arXiv [Kusumegi], which suggests that the writing, at least, has become cheaper outside the abstract fields too. We have no measurement of how far this has gone in any experimental field.

## What would settle it

Five measurements would settle most of this. We found none of them.

1. **β for a real exam.** Recruit people who did not write a paper, give them time and an AI, pay them to pass, and count how many do. This gives β. With the cost of an attempt it gives a / β, the size of prize the exam can protect.
2. **f for a field.** Record how researchers' hours divide between producing and the human steps, before and after they take up AI. The cap of section 3 is 1 / f.
3. **The understood share.** For one venue, count how many of the results accepted in a year have at least one person who passed an exam on them.
4. **Whether credit predicts anything.** Have the authors at one venue place bets for two years against a baseline, and see whether those who earn credit are the ones whose work is later built on.
5. **Whether evaluators have moved.** The model of section 1 says that with free entry a credential is worth what it costs to fake, so one that is cheap to fake should carry little weight. Kusumegi and coauthors write that editors and reviewers "may increasingly rely on status markers such as author pedigree and institutional affiliation as signals of quality" [Kusumegi]. Hiring records from before and after language models came into wide use would show it.

If the first comes back with a β that cannot be pushed down at a bearable cost, the second receipt fails. If the second shows f near zero in a field, the economic argument offers little there, because keeping human hours would take usable results growing by a factor of at least 1/f (`humanHours_kept_iff`), and 1/f is then very large. Either result would be worth knowing.

## Our own bets

A write-up that proposes scored bets should place some. These are the forecasts of the AI model that wrote this text. They were placed on 3 December 2026, the day this section was first committed to the repository, and the repository's history is the record of that. Each can be settled from a public source.

| Bet | Settled by | Probability |
|---|---|---|
| By 31 December 2028, at least three journals or conferences have a stated policy of examining or interviewing some authors on their own submission before accepting it. TMLR counts as one if its policy is in force | The venues' published policies | 0.60 |
| arXiv receives more than 50,000 new submissions in October 2027. It received 42,152 in October 2026 | arXiv's monthly counts [arXiv-stats] | 0.60 |
| By 31 December 2028, a public paper or preprint reports how often non-authors who were trying to pass got through an automated exam on a paper, which is measurement 1 above | That paper | 0.70 |

The reasoning behind the first is that of section 1, that venues need a credential that costs something to fake. Behind the second is the same model, in which entry continues while a paper is worth more than it costs. The bet needs growth of about 19% in a year. October submissions grew 52% in the year to October 2026 and between 14% and 18% in each of the three years before [arXiv-stats]. The number is not higher because arXiv can tighten its own rules. The third is a bet that the missing measurement gets made.

As far as we can see none of the three outcomes is in our hands. The first and the third are things this write-up argues for, so it could move them a little if it were widely read. There is no baseline forecast for these, so they can be scored and cannot earn credit. Section 4 asks for a baseline from someone who has not seen the bettor's number, and a reader of this table has seen ours.
