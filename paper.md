# Three receipts: evaluating research when results are cheap and understanding is not

*Written by an AI model and reviewed by a second AI model, on a question set by the white paper's author. [How this was made](#how-this-was-made) gives the details.*

## Abstract

The white paper this write-up answers starts from the observation that "AI can now generate scientific manuscripts" [WP]. In mathematics one company reports new results, many with machine-checked proofs, and estimates that an average one took the computing of about three hours of thinking by its ChatGPT Pro product [OpenAI-math]. So a paper no longer shows, as it once did, that its author understood the work. The white paper asks what is then left of academic prestige and who will pay for it. Our answer to both is that AI made results cheap and left human understanding expensive, so a field should evaluate and pay for what is still expensive.

Two small models carry the argument, and every statement in them is proved in Lean 4, a proof assistant, which is software that checks each step of a proof. In the first, a credential that outsiders are free to fake for a cost c ends up worth exactly c, however far the prize attached to it is above c. In the second, a share f of research is steps that stay at a person's speed: choosing, checking and understanding. Usable results then arrive less than 1/f times faster however fast the producing becomes. If each result needs a fixed amount of human time at an unchanged wage, then as computing gets cheaper more of a fixed budget is paid to people.

We propose that every result carry up to three records: a claim that was checked, a person who passed a supervised exam on it, and a dated forecast that is scored later. In the one study of such an exam that we found, 31 researchers were each examined for 15 minutes on a paper of their own and for 15 minutes on an unfamiliar one. Across all pairings of an own-paper score with an unfamiliar-paper score, the own-paper score was the higher one in 90%, counting a tie as half [greCAPTCHA], [Hanley-McNeil]. The answer on who pays is partial for universities. Supervised exams protect a degree against faking, and they do nothing if employers come to pay less for what graduates know. We also found no measurement of two quantities the argument depends on, the share f and the rate at which unprepared people pass the exam, and we say what measuring them would settle.

## Introduction

Before the forklift, a heavy box on a high shelf showed that someone strong had put it there. The white paper uses that picture for research [WP]. A paper used to show that someone who understood a field had written it. Now, the white paper says, "a high schooler today can generate a math PhD thesis as good as a decent one from 2022" [WP]. The box on the shelf no longer says who lifted it. The white paper puts the academic's question this way: "how do I provide economic value and prestige beyond what a layperson or hobbyist can?" [WP].

The usual replies do little. Where AI can produce a paper, asking for more papers does not help. Each added one costs an imitator no more than it costs an expert, and it adds work for the people who judge them. Asking authors to sign that they understand their paper costs them a click. A ban on AI rests on what authors say about how a paper was made, and "a false claim that a result is understood can be caught, whereas a self-report about process cannot" [Heidari-Mohseni].

The way out starts from the warehouse. The forklift made lifting cheap. It did not make it cheap to know which box goes where, or whether the shelf will hold, and with more boxes moving, those are what the warehouse waits on. This is an analogy, and the sections that follow do the work. In research the part that became cheap is producing a result. The parts that have stayed expensive so far are choosing what to ask, checking the answer, and understanding it well enough to use it. Our claim is that standing can be made to rest on those parts, and that a funder who wants results it can use has a reason to pay for them.

Take standing first. In a small model, a credential that anyone is free to fake at a cost below the prize ends up worth exactly that cost (section 1). What has been measured points the same way. Submissions to arXiv, a public archive where researchers post their papers, were 2.40 times as many in October 2026 as in October 2022 [arXiv-stats]. When one of a journal's editors asked to interview the authors of ten papers that were about to be rejected without review, the authors of three "were unable to answer basic questions about the paper" [TMLR-interviews]. So the test for any fix is what it costs a person who lacks the understanding (section 2). Several of the fixes now being tried cost such a person close to nothing. A supervised exam on the paper can be made costly to get through unprepared. Once an attempt costs more than it can be expected to win, nobody gains by guessing, and the only way left to gain from the exam is to understand the paper.

Then money. If the steps that need a person are a share f of the work and stay at a person's speed, usable results arrive less than 1/f times faster however fast the rest becomes. If each result needs a fixed amount of human time at an unchanged wage, a fixed budget buys up to 1/f times as many of them, and as computing gets cheaper more of that budget goes to people (section 3). Whether the hours of human work are kept depends on whether funders spend the saving on more results.

The steps that stayed expensive are three: checking, understanding and choosing. A paper used to vouch for all three at once. AI has pulled them apart, and we ask for a separate record of each (section 4).

| The question | The receipt | What stands behind it |
|---|---|---|
| Is the result right? | A checked claim | A proof assistant, a rerun by someone else, or a replication |
| Does a person understand it? | An examined person | A supervised exam on the result, open to authors and readers |
| Did they see where it leads? | A scored bet | A dated forecast with a probability, scored against another forecast, from peers or an AI, when the date comes |

For a researcher this comes down to a few working habits (section 5). For the two funders the white paper names it gives a reason to pay, and for universities that reason is partial (section 6). As far as we know, nobody has run this system. We found no measurement of two numbers it depends on, the share f and the rate at which unprepared people pass the exam, and the strongest objection is that AI will take over the human steps as well. Section 7 says what would settle these and places three bets of our own.

## 1. A paper is worth what it costs to fake

A research paper used to do two jobs. It reported a result, and it showed that its authors knew the field well enough to get that result. Standing came from the second job. A hiring committee reads a list of papers as a record of what a person can do, and so does a grant panel. That reading rested on one fact: someone who did not understand the field could not produce the paper. The fact no longer holds.

Two words first. A *credential* is anything a person shows to others to win a prize such as a job, a grant or a reputation. To *fake* a credential is to obtain it without the skill it is taken to show. Faking in this sense does not need a false result. A correct paper that an AI wrote for someone who cannot explain it is a true result and a faked credential.

### What has been measured

**There are many more papers.** arXiv publishes its count of new submissions for every month [arXiv-stats]. In October 2022, a month before ChatGPT was released [ChatGPT-release], the count was 17,551. In October 2026 it was 42,152, which is 2.40 times as many. From 2012 to 2022 the yearly total grew by 8.2% a year on average. Had that rate continued, January to November 2026 would have brought about 234,000 submissions. It brought 354,714, which is 52% more. The notebook `analysis/figures.ipynb` reruns these numbers and draws Figure 1.

![Line chart of new arXiv submissions per month from January 2010 to November 2026. The monthly count rises steadily from about 5 thousand in 2010 to about 15 thousand in 2022, then climbs much faster to about 42 thousand in late 2026. A dashed line continuing the 2012 to 2022 growth rate reaches only about 22 thousand by late 2026. A dotted vertical line marks the release of ChatGPT on 30 November 2022.](analysis/figures/arxiv_submissions.png)

*Figure 1. New arXiv submissions per month. The thin line is each month and the thick line is the average of the twelve months up to that point. The dashed line carries the 2012 to 2022 growth rate forward from 2022.*

The count cannot say why it rose. arXiv also grows when fields grow and when new fields start to use it. The last three months of the series sit far above everything before them, so we checked that the comparison does not rest on them alone: January to August 2026 is 26.8% above the same months of 2025.

A study of authors gets closer to the cause. Kusumegi and coauthors built a detector for abstracts written with a large language model (an LLM, the kind of AI behind ChatGPT) and marked each author as an adopter from the first paper that tripped it. They then compared how many papers adopters submitted before and after that point with similar authors who never tripped it, leaving out the core AI fields. Adoption went with a rise in output of 36.2% on arXiv, 52.9% on bioRxiv, a similar archive for biology, and 59.8% on SSRN, one for the social sciences [Kusumegi]. The authors say that this is an association, that their detector is imperfect, and that people who take up LLMs may differ from those who do not.

**Polish stopped tracking quality.** The same study measured something closer to the credential itself. It scored each paper's writing complexity with a standard readability formula built from sentence length and syllables per word. As a stand-in for quality it used whether a preprint posted since 2023 had been published in a peer-reviewed venue by June 2024. For papers written without an LLM, more complex writing went with a better chance of being published. For LLM-assisted papers the relation reversed, and more complex writing went with a worse chance [Kusumegi]. Their reading is the one we take up below: "As the effort required to produce polished prose declines, so too does its utility as a signal of an author's command of a topic". Complex prose used to go with command of a topic, and an LLM now supplies it to anyone who asks. The window closes in June 2024, so this is evidence from the first year and a half of these tools.

**Some authors cannot explain their own papers.** In August 2026 one of the editors-in-chief of the machine learning journal TMLR (Transactions on Machine Learning Research) asked to interview the authors of 10 submissions that were about to be rejected without review [TMLR-interviews]. One paper was withdrawn, one set of authors was unavailable and one did not show up. For three papers the authors "were unable to answer basic questions about the paper". For three more they handled the high-level ideas and struggled with technical details. One set of authors answered everything, though the editor found a major flaw in that paper. The same post reports that the journal's share of papers rejected without review went from about 6% in 2023 to about 53%. Ten papers picked informally from the rejection pile cannot say how common this is among all submissions. They show that it happens, and that an editor could find it in a conversation of about thirty minutes. The editor reports 20 to 25 hours of work in total for 8 papers, so the conversations themselves were a small part of the cost.

**In one field the computing for a new result takes hours.** In October 2026 OpenAI released a set of new mathematical results from an internal model, many with machine-checked proofs, and wrote that "the average result used the equivalent compute of roughly three hours of ChatGPT Pro thinking" [OpenAI-math]. This is the company's own estimate and it counts computing only. It leaves out the people who chose the problems and ran the model. The post does not say whether it includes attempts that failed, or how large an average result is. It is also mathematics only, from a model internal to one company. With those limits, it is the one number we have for what the producing of a new result now costs.

### Why a signal fails when it gets cheap

The key idea is fifty years old. Spence asked how an employer can learn something it cannot see, such as a worker's ability, from something it can see, such as a degree. His answer was that the degree tells the two groups apart only when it costs the less able group more: "the reason it is able to do so is that the cost of the signal is negatively correlated with the unseen characteristic that is valuable to employers" [Spence]. He also said what happens otherwise: "When signaling costs are the same one can never prevent group 1 from imitating group 2 behavior when it is to their advantage to do so" [Spence]. Group 1 is the less able group.

A paper was such a signal. Writing one cost a person who understood the field months, and it cost a person who did not understand the field more than they could pay. AI has pulled the second cost down toward the first.

Spence's lecture does not say how much the signal is then worth. One more step does, and it is the ordinary one that anything worth more than it costs gets copied. We wrote it as a small model and proved each statement in Lean (`lean/ResearchEvaluation/Signal.lean`).

Suppose a holder of the credential who has the skill is worth V to an employer, and a holder who lacks it is worth nothing. Some number h of holders have the skill, with h above zero. There are also l imitators, who each paid c to fake the credential, with c above zero and below V. The employer cannot tell holders apart, so it pays every holder the average worth. That average is V times the share of holders who are real, V · h / (h + l). This is what the credential is worth to whoever holds it.

Take V = 100, c = 20 and h = 10. With no imitators the credential is worth 100. An outsider can get it for 20, so outsiders come in. With 10 imitators half the holders are real and the credential is worth 50, still more than 20, so more come in. With 40 imitators one holder in five is real and the credential is worth 20. Now faking gains nothing and entry stops. Past 40 it would be worth less than it costs, and some would leave (Figure 2).

![Curve showing the worth of a credential falling from 100 with no imitators to about 9 with 100 imitators. A dashed horizontal line at 20 marks the cost of faking. The two cross at 40 imitators, marked as the point where imitators stop. Left of that point is labelled faking pays, more enter. Right of it is labelled faking loses, some leave.](analysis/figures/credential_value.png)

*Figure 2. The worked example. The solid line is what the credential is worth as imitators enter. The dashed line is what it costs to fake. The numbers are made up to draw the theorem.*

The general statements are these.

- With no imitators the credential is worth V (`value_without_imitators`).
- While there are fewer imitators than h · (V − c) / c, the credential is worth more than c and faking pays (`imitation_pays_below`). With more than that, it is worth less than c (`imitation_loses_above`).
- At that number the credential is worth exactly c (`value_eq_fake_cost`). **A credential is worth what it costs to fake**, as long as faking costs less than the prize.
- At that number the share of holders who are real is c / V (`credibility_eq_cost_over_prize`).
- Every added imitator lowers the worth of the credential, for the skilled holders as well (`more_imitators_lower_value`).

### What this gives

The prize drops out. As long as faking costs less than the prize, the worth of the credential at rest does not depend on V or on how many skilled people hold it. A bigger prize brings in more imitators (`more_prize_more_imitators`) until the credential is worth c again. So a field cannot restore the standing of its papers by attaching bigger rewards to them.

The most valuable credentials become the least believable. The share of real holders is c / V, so for a given cost of faking, the larger the prize, the smaller that share. This is the white paper's worry about prestige [WP] in one fraction.

The people who lose are the ones who have the skill. Before imitation their credential was worth V. Afterwards it is worth c, and their skill is what it was.

The only repair is on the cost side, and it has to be the right cost. Asking for more papers does raise the cost of faking, since ten papers cost an imitator ten times what one does. It raises the cost by the same factor for a person who has the skill, and Spence's condition is that a signal tells two groups apart only when it costs the less able group more. If a paper still costs an imitator a little more than it costs a person with the skill, asking for enough papers can keep imitators out, at a price. Say faking a paper costs 10 and writing one with the skill costs 9. Keeping every imitator out takes a count high enough that faking costs at least the whole prize, and any such count makes a skilled author spend at least nine tenths of the prize (`deterring_count_costs_skilled`). More papers also mean more reading for the people who judge them. What helps is a credential that stays expensive for a person who lacks the skill and is cheap for a person who has it. The best case is one where the cheapest way to get the credential is to acquire the skill, because then the people who "fake" it have stopped being imitators.

### What this does not show

The model is small. It has one prize, one cost of faking that is the same for every imitator, and an employer who can see nothing except the credential. Real evaluators also see who a person trained with and where they work. Kusumegi and coauthors write that evaluators may come to rely more on exactly those things, "status markers such as author pedigree and institutional affiliation" [Kusumegi], as the paper tells them less. If so, the cost falls on people who have the skill and lack the pedigree. That prediction is theirs and has not been measured.

The model also assumes that imitators can enter freely. It says where entry stops and nothing about how fast it gets there.

It holds the number of skilled holders fixed, and it needs at least one. It does not ask whether skilled people keep earning a credential once it is worth only c. If they all stopped, every holder would be an imitator and the credential would be worth nothing (`value_without_skilled`).

The measurements above fit the model. More credentials are being issued, an old marker of quality has stopped working, and some holders cannot back the credential up. None of the studies measured a cost of faking or a prize, so they do not test it. And the three-hour figure is for mathematics. In fields where a result needs an experiment or new data, the cost of a paper without understanding is higher, and we do not know by how much.

## 2. What the fixes cost to fake

Fields have started to react. In the last four months of 2026 a working group of theoretical computer scientists and the editors of the machine learning journal TMLR each published a list of changes, and STOC 2027, a conference in theoretical computer science, adopted several of the first group's [Simons-TCS], [TMLR-2026]. Read as a list they look unrelated: a checkbox, a video, a cap on submissions, an interview. It is hard to say which of them will work.

Section 1 gives one question to put to each. What does it cost a person who lacks the understanding to get through? If the answer is close to nothing, the fix leaves the credential worth close to nothing. For the fixes that do cost something there is a second question, and its answer differs from person to person. Is it cheaper for this person to gain the understanding than to get through without it? For the people for whom it is, the fix does more than filter them out, because they now learn.

### The fixes, one by one

The costs in the third column are our reading of how each fix works. Two rows rest on measurements, the editor's interviews and the software exam, and the text after the table describes both.

| Fix | Where | Cost to someone who lacks the understanding | What it is good for |
|---|---|---|---|
| A signed statement that the authors understand the work and have verified it | Adopted for the STOC 2027 conference [Simons-TCS] | A click | It puts a claim on record that an exam can test later. Alone it stops only people who will not sign a false statement |
| A sentence or two from each author on how the paper fits their research vision | TMLR, from January 2027 [TMLR-2026] | Two sentences an AI can write | It becomes a signal only if it is dated and later compared with what happened (section 4) |
| Rejection for poor exposition | Adopted for STOC 2027 [Simons-TCS] | Close to nothing for the prose, since an LLM supplies polished writing [Kusumegi]. More where reviewers judge whether the technical argument can be followed | It saves readers' time, which section 3 argues is the scarce thing |
| A cap on submissions per author, with five recommended | Adopted for STOC 2027 [Simons-TCS] | Nothing for an author's first five papers. It stops only the sixth and later | It limits how many papers one author can send, and so the load on reviewers. Inside the cap every author has the same five slots whether or not they understand their papers, so it cannot tell the two groups apart |
| A talk video with each submission | Adopted for STOC 2027 [Simons-TCS] | An hour or two reading out a script | More than a click, and nobody asks a follow-up question |
| A machine-checked proof | Suggested for theory papers at TMLR [TMLR-2026] | Falling. One AI company released new results with Lean proofs for many of them [OpenAI-math] | It shows the result holds. It says nothing about a person |
| Judging a candidate on at most three works, in depth | Supported by more than 100 faculty [Simons-TCS] | Whatever the depth check costs | It drops the count of papers, the cheapest thing to inflate. The work is done by the depth check |
| An interview with an editor | Tried on 10 papers at TMLR [TMLR-interviews] | Answering follow-up questions live | It found authors who could not answer, at about 3 hours of an editor's time per paper |
| A supervised exam on the paper, written and graded by software | Prototype with 31 people [greCAPTCHA]; TMLR, from January 2027 [TMLR-2026] | Passing by luck, or learning the paper | The one fix here that can be both cheap to run and costly to fake |

Three things stand out. The fixes that cost a faker close to nothing (the statement, the vision sentences, polished prose) are still worth having for other reasons, and the table says what those are. The video costs something, and the cost is about the same whether or not the person understands the paper. The cap binds only an author who sends more than five papers, and inside it everyone has the same five slots. By Spence's condition a requirement that costs both groups the same cannot tell them apart. Only the last three rows can ask the person a question they cannot prepare a script for. The row on three works does so only if the depth check is done by live questioning, and the working group's proposal leaves the method open.

That is an old idea. Heidari and Mohseni point out that "understanding is tested where it is already tested, in qualifying examinations, job talks, grant panels and replies to reviewers: whether someone used AI matters less than whether they can answer for the work without it" [Heidari-Mohseni]. A thesis defense works the same way. The new part is doing it for every paper, which an editor cannot do by hand. One TMLR editor-in-chief spent "20 to 25 hours in total across two weeks for 8 papers" [TMLR-interviews], and everyone who does that journal's editorial work is an unpaid volunteer [TMLR-interviews].

### The exam that has been tested

greCAPTCHA is software that reads a manuscript, writes questions about it with a grading rubric for each, and grades the answers against the rubrics [greCAPTCHA]. Three kinds of question ask for written answers: why a choice in the paper was made, what background it relies on, how it could fail. A fourth kind is multiple choice, where the person picks the one correct option about the manuscript from several incorrect ones. The person has the paper open while answering, and the questions are written so that the answer cannot be looked up in it.

Its authors tested it on 31 researchers, most of them PhD students. Each came to a one-hour session and answered eight questions in 15 minutes about one of their own papers, and eight more about a paper they had not written, which had been emailed to them the day before. The sessions were in person and proctored.

Scores run from 0 to 100. The mean was 49.7 on a participant's own paper and 27.2 on the unfamiliar one. The paper summarizes the separation with one number, the AUC (the area under the receiver operating characteristic curve), which was 0.90. The number has a plain reading. Take every pairing of an own-paper score with an unfamiliar-paper score, across all the participants. The own-paper score was the higher one in 90% of those pairings, counting a tie as half, and a test that told nothing would give 50% [Hanley-McNeil]. Without the multiple-choice questions the AUC rises to 0.934, and the multiple-choice questions alone reach 0.595. Written answers are what separate the two groups.

Two participants show the range. One used an AI to walk through the unfamiliar paper beforehand and still scored 1.3 on it against 51 on their own. Another recognized the unfamiliar paper as close to their own research and, after five minutes of preparation, scored 50.6 against 53.1 on their own. As a test of authorship the second case is a miss. As a test of whether a person understands a result it may well be correct, since the paper was in that person's own area.

### What an exam can protect

An exam is never perfect, so the useful question is how large a prize a given exam can stand behind. The answer has two parts, one about people who will not learn the paper and one about people who will. Both are proved in `lean/ResearchEvaluation/Signal.lean`.

Say that a person who has not learned the material passes with probability β, above zero and at most one, and that an attempt costs a, above zero. The cost is whatever the attempt takes: preparation time, a fee, a failed attempt left on record. Let W be what passing is worth.

**Deterrence.** An unprepared attempt gains β · W − a on average. It is not worth making exactly when W is at most a / β (`exam_deters_iff`). So a / β is the largest prize for which a blind attempt does not pay. In the setting of section 1, where imitators enter until an attempt gains nothing, the credential behind the exam ends up worth a / β, provided that is less than the prize (`exam_credential_value`). In the terms of section 1, the exam behaves like a credential that costs a / β to fake.

On these terms a short exam is weak. If an attempt costs one day and one unprepared person in five passes, the exam protects a prize worth five days of work. We take it that a paper in a good venue is worth more than that to a career.

More questions help quickly. In the simplest case an unprepared person must get every question right and has probability p of doing so on each, independently of the others. Then k questions are passed with probability pᵏ, and each added question multiplies the protected prize by 1 / p (`protected_prize_grows`). With p at one half, eight questions bring the false-pass rate to 1 in 256. Real exams pass people on a total score, so these numbers are an illustration of the direction. The greCAPTCHA authors make the same point about their own prototype: "In realistic deployments a greCAPTCHA should involve more questions with a longer time limit to reduce variance" [greCAPTCHA].

**Learning.** An exam also gives people a reason to learn the paper. Suppose a person can learn the material and sit the exam at a total cost L, and that someone who has learned it passes. If that person's L is less than a / β, then whenever an unprepared attempt would at least break even, learning first gains them strictly more (`learning_beats_guessing`). Where guessing would pay, learning pays that person better. Where guessing would not pay, they do not guess. So a person who can learn the paper for less than a / β never prefers to guess. In the example above a / β was five days. Anyone who can learn the paper and sit the exam in under five days of work never does better by guessing.

That is a statement about one person, and people differ in L. A researcher who had an AI draft a paper in their own field may need a few days to learn it. For the white paper's high school student with a generated thesis [WP], learning it may take years. Take someone for whom learning costs at least as much as the credential is worth. Learning gains that person nothing, and while the credential is worth more than a / β an unprepared attempt gains them something (`costly_learner_guesses`). They guess. For a person in between, the choice depends on what the credential is worth. Learning first is the better of the two exactly when L is below (1 − β) · W + a (`prefers_learning_iff`).

So the two results do different jobs. The learning result covers people who can learn the paper cheaply. The exam turns them from guessers into learners, and that includes the author who had an AI write the paper and then studied it until they could answer for it. The white paper names understanding as one of the two things left for people [WP], and for these people the exam produces it. The greCAPTCHA authors expect the same effect: it "could encourage authors to study their work more carefully" [greCAPTCHA]. The deterrence result covers the people at the other end, for whom learning the paper would cost more than the whole prize. They never learn. With free entry, and an exam whose a / β is below the prize, they go on guessing until the credential is worth a / β (`exam_credential_value`). Keeping them out takes an exam whose a / β is at least the prize.

This says what a venue should aim for. It does not need an exam that no unprepared person can pass. It needs an attempt to cost at least what it can be expected to win, which means a / β at or above the prize. Once that holds nobody gains by guessing (`exam_deters_iff`), and if nobody guesses, everyone who passes understands the paper. Until it holds the exam still does part of the work. With free entry the credential is worth a / β, and everyone who can learn the paper for less than that learns it.

The learning result takes for granted that a person who has learned the paper passes. Suppose instead that such a person passes with probability γ, at least as large as β. Learning first then gains γ · W − L, and the same result holds with γ · a / β in place of a / β (`learning_beats_guessing_with_failures`). The more often the exam fails people who have learned the paper, the fewer people it gives a reason to learn. If it fails one prepared person in five, the five days of the example become four.

### What this does not show

The prototype's paper gives no number for β. The one error rate it states runs the other way: at the best cut-off about 20% of authors were classed as non-authors [greCAPTCHA]. So we cannot compute a / β for the exam that exists. Read as a failure rate for people who know the paper, that is the one prepared person in five of the last result. An exam that fails real authors that often wrongs them, and it also gives fewer people a reason to learn.

The study is small and local. Its 31 participants were recruited from institutions in one city, "primarily came from cognitive science and computing disciplines", and were mostly PhD students [greCAPTCHA].

Its non-authors were not trying to beat it. Participants were "not told the exact purpose of the system beforehand" [greCAPTCHA]. The case that matters is a person with a day, an AI tutor and a reason to pass. The study has one participant who prepared with an AI, and that participant had no stake in passing.

Authors can fail for reasons other than not understanding. Three junior participants scored worse on their own papers than on the unfamiliar one, and 16 of the 31 disagreed with some part of the grading. The authors warn that "an unsuccessful response does not by itself establish a lack of capacity to verify and should not be used categorically" [greCAPTCHA]. A failed exam should lead to a conversation with a person before any decision is made.

Passing says something about the person and nothing about the result. The authors are plain that the capacity to verify a paper "does not establish that verification occurred or that the work is correct" and that "a knowledgeable author can still fabricate evidence" [greCAPTCHA]. Whether the result holds needs its own check.

The supervision is part of the instrument. Everything above assumes the person answers without an AI answering for them. The study was run in person. TMLR will ask authors to record video [TMLR-2026], and we found no measurement of how well that holds. The greCAPTCHA authors note that proctoring raises "further questions concerning privacy, security, accessibility, and cost" [greCAPTCHA].

## 3. Human attention sets the pace

The white paper asks whether society values understanding and vision enough to make up for what was handed to AI, and guesses that it does not [WP]. The worry is fair. If a machine produces a result for a few hours of compute, a funder who pays a person for a year looks like it is overpaying.

What the funder wants, though, is results it can use. A result is usable only after someone has decided it was worth asking for, checked it enough to trust it, and understood it well enough to act on it or build on it. Call these the *human steps*, and call everything else (deriving, coding, running, writing up) *producing*. AI has made producing fast. If the human steps stay at a person's speed they set the pace, and a funder with a fixed budget ends up paying mostly for them.

### Signs that the human steps are the limit

None of these measures the limit directly. Each shows a place where the human step is the part in short supply.

**Reviews are harder to get.** Silverchair's 2026 report on peer review draws on eight years of records from ScholarOne Manuscripts, a system journals use to handle submissions: "The global reviewer pool grew 54% between 2018 and 2025", and yet "It now takes editors an average of 4.5 invitations to secure a single review, nearly double the rate from 2018" [Silverchair]. The pool of reviewers grew by half, and each review still takes nearly twice as many invitations.

**Editors are swamped.** At TMLR the share of submissions rejected without review went from about 6% in 2023 to about 53%, and everyone doing that work is an unpaid volunteer [TMLR-interviews]. By the journal's later account, interviewing the authors of 10 papers by hand took "25-30 hours of effort", which is two and a half to three hours a paper [TMLR-2026]. The editor's own count, given in section 1, was 20 to 25 hours for 8 papers [TMLR-interviews].

**AI does not yet do the checking alone.** One could hope that models will review what models write. A 2026 study had four current LLMs each review 200 articles that had already passed peer review and been published that year in 20 journals of general science, life science and clinical medicine [LLM-review]. Of the 800 reviews, 605 (75.6%) recommended major revision or rejection. One model did so for 17.5% of the articles and another for 100%. The four reached the same decision on 21 of the 200. When the researchers planted flaws, the models caught between 17.0% and 60.5% of them. Models that disagree this much with each other, and with the editors who accepted the papers, are not yet a stand-in for the person who decides what to trust. This is one study of one year's models. They were not the largest or most expensive available, and no expert assessed the reviews themselves [LLM-review]. A second study points the other way. When 45 scientists rated the criticisms in human and AI reviews of 82 papers, one AI reviewer came out ahead of each paper's top-rated human reviewer on a combined measure, and the authors still place AI reviewers "as complements to, not substitutes for, human reviewers" [Kim]. Section 7 gives both studies in more detail.

**The producers are paying for attention.** Nine days after OpenAI released its mathematical results it committed $5 million "to help mathematicians examine, understand, and build on results produced by AI" [OpenAI-math]. The whole effort is $15 million in funding and resources from the Simons Foundation, Anthropic and OpenAI, for work that will, among other aims, "help researchers evaluate recent AI-assisted results" [Simons-15M]. The sums are small. Two of the three funders are AI companies, and one of them is the company whose model produced the results. They are paying people to absorb what the model made.

**More output, narrower search.** Across 41.3 million papers in the natural sciences, scientists who used AI tools published 3.02 times as many papers as those who did not, while the range of topics studied shrank by 4.63% and scientists engaged with each other's work 22% less [Hao]. On average the scientists who used AI tools produced more, and the field as a whole explored less. Choosing where to look is one of the human steps, and by this measure it narrowed while output grew. The study covers AI tools of several generations, so it is not only about chatbots.

### The cap

Suppose that before AI one usable result took one unit of time, and a share f of that time, somewhere between 0 and 1, went to the human steps. AI makes the producing s times faster and leaves the human steps alone. One usable result now takes f + (1 − f) / s.

Take f = 1/4. If producing becomes 10 times faster, a usable result takes 0.25 + 0.075 = 0.325 of the old time, so results arrive 3.08 times faster. At 100 times faster they arrive 3.88 times faster. At 1,000 times it is 3.99. It never reaches 4.

![Two panels. Left: how many times faster usable results arrive as the producing gets faster, for three values of the human-speed share f. Each curve flattens under a dotted cap: 2 when f is 0.5, 4 when f is 0.25, 10 when f is 0.1. Right: the share of the remaining time that is human-speed work, which climbs toward 100 percent for all three values of f.](analysis/figures/speedup_cap.png)

*Figure 3. Left: the speedup of usable results stops at 1/f however fast the producing gets. Right: what is left of the time per result is human time. The curves are the formula above, drawn for three values of f. They are not data.*

In general:

- However large s is, usable results arrive less than 1/f times faster (`speedup_lt_cap`), and they get as close to 1/f as you like (`speedup_tendsto_cap`).
- The faster the producing, the larger the share of the remaining time that is human steps (`humanShare_strictMono`), and that share goes to 1 (`humanShare_tendsto_one`). With f = 1/4 it is 77% when s is 10 and 97% when s is 100.

The theorems are in `lean/ResearchEvaluation/Bottleneck.lean`, and the notebook `analysis/figures.ipynb` computes the numbers and draws the figure.

This is Amdahl's argument about computers. He observed in 1967 that speeding up the part of a computation that can run in parallel "is wasted unless it is accompanied by achievements in sequential processing rates of very nearly the same magnitude" [Amdahl]. His paper has no formula. The one above is the form it later took in textbooks.

AI may speed up the human steps as well. If it makes them u times faster, the cap becomes u / f (`speedup_both_lt_cap`). The cap still depends on nothing else. However fast producing becomes, the pace of usable science is set by how fast people can choose, check and understand, and by how much of the work needs them.

That leaves two levers. One is to make people faster at the human steps. The other is to shrink the share of the work that needs them, since a smaller f means a higher cap (`lower_share_higher_cap`). A proof assistant is software that checks every step of a proof written in its formal language. A proof it has checked removes most of the checking for a piece of mathematics. A clear account of a result shortens the understanding for every later reader. Counting papers gives little credit for either. Once producing is fast, they are what moves the cap.

### Where the money goes

Give a funder a budget B. Suppose each usable result needs h dollars of human time and k dollars of compute.

- The budget buys B / (h + k) results, and never more than B / h however cheap compute gets (`resultsBought_le_cap`).
- The part of the budget paid to people is B · h / (h + k). It rises as compute gets cheaper (`humanPay_strictAnti_in_compute`) and is the whole budget when compute is free (`humanPay_free_compute`).
- Before AI a result cost g + h of human time, with g for the producing. Take one wage for both kinds of work, unchanged by AI, and human time and computing as the only costs. The human steps were then the share f = h / (g + h). The same budget now buys at most (g + h) / h times as many results, which is 1/f again (`results_gain_le`).

So with a fixed budget, an unchanged wage and a fixed amount of human time per usable result, the only money that leaves human hands is the compute bill, and it shrinks as compute gets cheaper. The rest moves from producing to the human steps, and the funder gets up to 1/f times as much usable science for it.

### How many jobs

Whether that keeps people employed is a separate question, and the answer depends on a choice. Suppose AI takes over the producing and the human time per usable result stays at h. Before AI, N₀ results took N₀ · (g + h) hours of human time. Afterwards N₁ results take N₁ · h. The ratio of the two is the ratio of new results to old, times f (`humanHours_ratio`). Human hours are kept exactly when the number of usable results grows by a factor of at least 1/f (`humanHours_kept_iff`). This is a statement about hours. It does not assume that the budget is fixed. The two levers named above both shorten the human time per usable result, and if that time falls below h, the growth needed to keep the hours is larger than 1/f (`humanHours_kept_iff_shortened`, `shortened_steps_raise_threshold`).

Two cases show the range, with f = 1/4. A funder that keeps its budget, at the same wage and with compute nearly free, buys close to four times the results, and the hours of human work stay close to where they were. A funder that keeps the number of results and takes the saving pays for a quarter of the hours.

So the number of research jobs is set by what funders do with budgets, and the model does not settle that. It does give the argument for holding them: each dollar now buys up to 1/f times as much usable science as before, which makes research a better purchase than it was.

Economists reach the same shape for the whole economy. Aghion, Jones and Jones study growth when AI automates more and more tasks, and summarize one of their models this way: "The labor share remains substantial because of Baumol's insight: growth is determined not by what we are good at but rather by what is essential and yet hard to improve" [Aghion-Jones-Jones]. That is a result about a model. We found no measurement of it for research.

### What this does not show

We found no measurement of f for any field. If the human steps were half the work, the cap is 2. If they were a twentieth, it is 20. The argument needs f to be above zero and says nothing about its size.

The model fixes the human time per result. Real projects trade one kind of work for another, and h can itself fall. Both levers above lower it, and the growth in results needed to keep the hours then rises above 1/f.

The cap applies to results that a person has to trust or understand before they are used. Some results are not like that. The white paper's engineer uses a formula without its derivation [WP]. Where a result comes with a cheap test of whether it works, such as a program that runs faster, people can use it without understanding it, and for that kind of result f heads toward zero. The argument then gives no cap. What is left for people there is choosing what to build and answering for it.

The evidence that AI cannot yet do the checking alone is a snapshot, and it is mixed. In mathematics a proof assistant already checks a formal proof with no person involved. Other fields may follow.

## 4. Three receipts

A paper used to answer three questions at once. Is the result right? Does somebody understand it? Did the authors know where they were going? One document could carry all three answers because one process produced all three. AI has pulled them apart. It can deliver a correct result that nobody understands and nobody planned. An evaluator who still reads a paper as the answer to all three is being told, at most, about the first.

The proposal is to ask for the three answers separately, each as a record that someone else can check without taking the author's word. The white paper already has a name for such a record: "Math proofs will become receipts showing that a tool works" [WP]. We keep the name and ask for three receipts.

### The checked claim

The first receipt says that the result has been checked by something other than its author. What counts depends on the field.

- In mathematics and parts of computer science it is a proof that a proof assistant accepts, the software described in section 3 that checks every step of a formal proof. Lean is the one used here. The math in this write-up carries that receipt. The Lean build passes, and it would fail if a proof were unfinished or an axiom had been added (`lean/Audit.lean`).
- For computational work it is a rerun. Someone other than the authors ran the code on the data and got the reported numbers.
- For experimental work it is an independent replication, which is slow and costly.

The record holds what was claimed, how it was checked, who or what checked it, when, and where the materials are.

A formal proof leaves one gap, and the record should say whether it was closed. The proof assistant checks that a formal statement follows. In the words of Heidari and Mohseni, "formal verification shows that a formalized statement follows, given the formalization and a trusted checker" [Heidari-Mohseni]. It does not check that the formal statement says what the prose around it claims. This write-up ran into that. In the first review of its plan the Lean build passed, and the reviewer still found a sentence that claimed more than the theorem it cited (`reviews/00-plan-round1.md`). The same happened in section 1 and again in section 2 (`reviews/01-signal-round1.md`, `reviews/02-instruments-round1.md`). In section 6 a theorem was added that did not say what the sentence citing it claimed, and the reviewer caught that too (`reviews/06-funders-round2.md`). Comparing the statement with the claim is a separate check.

A rerun leaves a gap of the same kind. It shows that the code, run on the data, gives the reported numbers. It does not show that the code does what the paper says it does, or that the data are what the paper says they are.

So this receipt says that the claim passed the check named in the record, with the gaps that check leaves. It says nothing about a person. In formal fields a result can now arrive with this receipt and with nobody who understands it. One AI company's release of new mathematical results came with Lean proofs for many of them [OpenAI-math], and as Heidari and Mohseni put it, "Formal verification can establish that such a proof is correct without any human grasping it" [Heidari-Mohseni].

### The examined person

The second receipt says that a named person answered questions about the result under supervision, without an AI answering for them, and passed. Section 2 described the exam. The record holds who was examined, on which result, when, under what conditions and with what score.

Authors come first. A venue that asks its authors for this receipt gets what the signed statement of section 2 only claims.

Readers can earn it too. Anyone who passes the exam on a result holds the same receipt for it. In the greCAPTCHA study one participant scored nearly as well on a stranger's paper as on their own, having recognized the paper as relevant to their own research area [greCAPTCHA]. As a test of authorship that was a miss. As a record of who can answer for the result, it may be the right call.

Counting these receipts makes a distinction measurable that so far has only been argued. Heidari and Mohseni separate a *verified* finding, "a claim whose correctness has been checked by methods the community accepts", from an *understood* one, where "members of the community can explain, defend and contest it" [Heidari-Mohseni]. With receipts, every result has a number: how many people have been examined on it. A result with a checked claim and no examined person is verified and, as far as the record shows, not understood. A field can then watch one figure, the share of its checked results that at least one person has been examined on. Heidari and Mohseni warn that it can fall: "If AI output grows faster than human capacity to absorb it, the share of verified findings that are understood will fall" [Heidari-Mohseni]. As far as we know, no field counts it today.

Two side effects would follow. A clear paper would collect more of these receipts than an obscure one that interests as many people, because more of its readers could pass an exam on it. And understanding someone else's result would earn credit, where at present careful reading earns little that anyone records.

What this receipt costs to fake was worked out in section 2. It is a / β, the cost of an attempt divided by the chance of passing unprepared. A person who can learn the result for less than that never does better by guessing, and keeping out the people who cannot takes an exam whose a / β is at least the prize.

### The scored bet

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

### Who would use them, and how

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

### What this does not show

As far as we know, nobody has run the three receipts together. The second has one prototype study. The third has never been tried in this form. The evidence that researchers' forecasts carry information is about whether findings in the social and behavioural sciences would replicate, which is far from forecasting what a line of research leads to.

A bet needs an outcome that someone can judge, and a judge. Much of what makes research valuable is hard to pin down that way. The system can only score what can be settled, so bets have to be chosen with that in mind, and some good work will have none.

The honesty result is about a bettor who is rewarded in proportion to the credit. A prize for the best record in a field is a different reward, and we have not modeled what it does to the numbers people write.

The honesty result and the three facts about credit also take the chance of the outcome as fixed and out of the bettor's hands, and they take the baseline as set without sight of the researcher's number. Two of the example bets above can fail the first condition. A researcher can work to get their own method into production, and can settle their own conjecture, even in private before placing the bet. Where the bettor can move the outcome, the score pays for moving it as well as for foreseeing it. A baseline that comes from an AI needs one more safeguard. The bettor must not be the one who chooses the questions and puts them to the model, for the reason section 7 gives.

One bet says little. A forecast of 0.7 should fail three times in ten. A record of bets takes years to mean anything, so for people early in a career the first two receipts have to carry the weight.

Any measure that is rewarded invites gaming. These three were chosen so that the cheap way to game each is to do the thing: check the claim, learn the paper, write down what you believe. We have shown that only in small models. For the exam it holds only for people who can learn the paper cheaply, or once the exam is strong enough to keep everyone else out (section 2).

## 5. How to work

Sections 1 and 3 each leave a researcher with one rule. From section 1: standing comes from what is costly to fake, so effort spent on things an AI can supply for anyone earns little. From section 3: where the human steps stay at a person's speed they set the pace of usable science, so that is where a person's time changes the outcome. The rules point the same way. This section turns them into working habits, and then takes up the white paper's last question, which doors AI opens [WP].

### Seven habits

**Let the AI do the producing, and say so.** Where a venue restricts the use of AI, its rules apply. Where a venue examines understanding, there is no standing to protect by hiding the AI's part. Where it does not, saying so can still cost an author something today, and what hiding protects is a signal that is losing its worth (section 1). A statement about how a paper was made cannot be checked, and a claim to understand it can: "a false claim that a result is understood can be caught, whereas a self-report about process cannot" [Heidari-Mohseni].

**Get the claim checked before making it.** Aim for the first receipt of section 4. Formalize the proof, or publish the code and data so that someone else can rerun them, or arrange a replication.

**Sign only what you could be examined on.** A blog post in October 2026 listed 62 papers, among them 20 submissions to one conference and 22 published journal articles, that still contained sentences such as "These values are predicted placeholders and must be replaced by measured results before submission" [Placeholders]. The post is careful to say that this "does not directly establish whether underlying experiments were conducted". It is hard to see how such a sentence survives an author reading the paper. One proposal for AI-assisted mathematics states the standard plainly: "A ceremonial human who signs a result but cannot reconstruct its decisive transitions does not supply epistemic governance" [Studio]. On a team, each author should be able to pass an exam on the part they answer for.

**Do fewer, larger things.** Section 2 listed a limit on how many papers an author can submit to a conference, with five recommended, and a proposal to evaluate a candidate on at most three works [Simons-TCS]. Where the first holds, papers over the limit cannot be sent. Where the second holds, a committee reads no further than the third. TMLR's editors give the reason: "AI can now do a lot of the methodological work on its own, so a single paper no longer has as much value" [TMLR-2026].

**Write for the reader's time.** In the model of section 3 the share of work that needs a person's attention is what caps the pace. A result that takes a reader a day to understand instead of a week has cut the human time it asks of everyone who comes after. With reader receipts (section 4) it would also be counted.

**Say what you expect, with a number.** Place the bets of section 4 when the work goes out, on outcomes you do not control.

**Read, and be examined on what you read.** One company's machine-made results arrived with Lean proofs for many of them [OpenAI-math]. Understanding them is research in its own right, and the $15 million effort described in section 3 puts money behind work of that kind [Simons-15M].

### Where expertise still pays

The white paper ends on a guess: "Perhaps AI amplifies experts in unknown, orthogonal problem spaces and only equalizes with laypeople in established spaces" [WP]. If the guess is right it tells a researcher where to work. We can state it exactly, show which half has evidence, and say plainly that the other half does not yet.

Take a person with skill e and an AI with capability a, and two ways they can combine. An expert has more skill than a layperson. Call the difference in the quality of their work the expert's *edge*.

- The AI **replaces** what the person knows. The work is as good as the better of the two. Then a better AI never widens the expert's edge (`edge_replace_antitone`), and once the AI is at least as good as the expert, the edge is zero (`edge_replace_zero`).
- The AI **multiplies** what the person brings. The work is worth skill times capability. Then the edge is the gap in skill times the AI's capability (`edge_multiply`), and a better AI widens it (`edge_multiply_strictMono`).

These are two small models in `lean/ResearchEvaluation/Expertise.lean`. Which one describes a given kind of work has to be found out by measuring.

For settled kinds of work the measurements point to the first. In an experiment with 453 college-educated professionals doing writing tasks from their own occupations, access to ChatGPT cut the average time taken by 40% and raised quality by 18%, and the gap between stronger and weaker workers narrowed: "Inequality between workers decreased" [Noy-Zhang]. A study of 5,172 customer support agents given an AI assistant found a similar pattern: "Less experienced and lower-skilled workers improve both the speed and quality of their output while the most experienced and highest-skilled workers see small gains in speed and small declines in quality" [Brynjolfsson]. Both are established kinds of work.

One experiment, with 758 knowledge workers, looked at the limit of what the AI could do, which its authors call the frontier. On 18 tasks inside it, which the AI handled well, those who used it completed 12.2% more tasks and finished them 25.1% more quickly on average. On a task chosen to lie outside the frontier, those using it "were 19% less likely to produce correct solutions compared with those without AI" [DellAcqua]. There, using the AI went with worse work.

In the natural sciences a related pattern appears at the scale of a field. On average, scientists who use AI tools publish more and are cited more, while the range of topics studied shrinks, and the authors read this as AI tools that "seem to automate established fields rather than explore new ones" [Hao].

None of this shows the second model at work. No study we found measures experts pulling further ahead of novices on new problems when both have AI. The evidence says that in settled work the expert's edge shrinks, and that someone has to know where the AI's frontier lies. That the expert's edge grows outside it is still the white paper's guess.

The half that has evidence is enough to act on. Settled problems are where an AI supplies the answer to anyone, so they are where a credential is cheapest to fake, and on the reading just quoted they are where AI-assisted work in the natural sciences is concentrating [Hao]. The places still worth an expert's time have two marks. The AI has little to draw on, because the data, the instrument or the question is new. And a wrong turn does not show up in a quick test. With a quick test, trial and error by machine can stand in for an expert's judgment, much as section 3 found that a result with a cheap test can be used without being understood. Where being right early can also be put on record as a bet, the expert's judgment can earn the third receipt. Section 4 noted that some good work will have no such bet.

### Which doors open

The white paper's fourth question asks what AI makes possible that was not possible before. The answer it quotes, from an AI model, is "the emergence of entirely new categories of research that were previously economically infeasible" [WP]. We can name three, and each follows from producing getting cheap.

The first is checking at scale. Formalizing a field's main theorems, or rerunning the analyses behind a journal's back issues, is mostly producing: writing proofs out in full, writing code, running it. That is the part that is getting cheap. The release of new results with Lean proofs for many of them is a sign of it [OpenAI-math]. The part left for people is choosing what to audit, checking that the formal statement or the code matches the original claim (the gap described in section 4), and working out what went wrong when a check fails.

The second is larger single projects. TMLR's editors give examples of what they now expect on top of a result that would once have been a paper: "Conduct wet lab experiments", "execute a large open training run", test a system in "actual deployments", and for theory, a formal proof together with "ways for readers to understand the result much more easily" [TMLR-2026].

The third is digesting what machines produce. The company that released a set of machine-made results says it is "contributing $5 million to a new Simons Foundation initiative to help mathematicians examine, understand, and build on results produced by AI" [OpenAI-math]. Turning such results into knowledge people hold is new work, and with the count of section 4 it would be measurable.

### What this does not show

The seven habits follow from the two arguments. We found no study that compares researchers who work this way with researchers who do not.

The two models of expertise are the simplest ones that separate the cases. Real work mixes them. The three workplace studies quoted are two experiments and one staggered rollout of an AI assistant. All three were first reported in 2023, so they used the AI systems of that year or earlier.

The advice to move toward new problems carries a risk the white paper's guess does not remove. An attempt on a new problem can come to nothing, and where only papers are counted it then earns nothing. The third receipt does not rescue a single failed attempt. What it can do is give credit, over a run of bets, to a researcher whose forecasts about new problems are closer to the truth than the baseline's. Section 4's condition applies here too. The bets have to be on outcomes the researcher does not control.

## 6. Who pays

The white paper puts the money question in its hardest form: "If the government can get a closed-loop AI research system that produces usable results faster and cheaper, why fund academics?" [WP]. It says the answer depends on who funds research, and it looks at the two largest funders. In fiscal year 2024 universities in the United States spent $117.7 billion on research and development. The federal government paid $64.7 billion of it, which is 55%. The universities paid $30.2 billion themselves, which is 26% [HERD].

The two pay for different reasons, so each gets its own answer. Both answers come from earlier sections, and the one for universities is partial. Neither asks a funder to value understanding for its own sake.

### The federal government

The white paper's account of the federal motive is that the government funds research "because the private sector won't invest enough in foundational science whose commercial payoff is uncertain or far away" [WP]. The white paper then points out that this reasoning "puts no value on human understanding. It values the economic output of the results" [WP]. We accept both statements and argue from them.

**What the government is buying.** A payoff that is uncertain or far away means there is no quick test of whether a result was worth having. Section 3 separated two kinds of result. Where a cheap test exists, people can use a result without understanding it, and what is left for people is choosing what to build and answering for it. For those the white paper's doubt is right, and a government should buy them from whatever produces them most cheaply. The research the government funds for the reason the white paper gives is the other kind. Nobody can run it to see whether it was worth having. Someone has to decide it was worth asking for, check it, and understand it well enough to see what it is good for. Those are the human steps of section 3.

This is an argument from the white paper's own description of the federal motive. It has not been measured. It also bends in one place. In mathematics a proof assistant now checks the steps of a proof without a person. What is left of checking there is comparing the formal statement with the claim (section 4), so the human steps shrink mostly to choosing and understanding. Section 7 takes up the harder case, where AI does the choosing as well and builds on results that no person has understood.

**What its budget then does.** For results of that kind section 3 gives two facts, under its assumptions that each usable result needs a fixed amount of human time and that the wage for it does not change. A fixed budget buys up to 1/f times as many usable results as before, where f is the share of the old human work that went to the human steps (`results_gain_le`). And the cheaper the producing gets, the larger the part of that budget that is paid to people for the human steps (`humanPay_strictAnti_in_compute`). The government is then paying for understanding as the price of a result it can use. It does not have to care why a theorem is true.

**What it can do differently.** Three changes follow, and each uses the receipts of section 4.

- *Count different things.* A grant report today lists papers. A paper is the part that became cheap (section 1). A report can list the claims that were checked, the people who were examined on them, and the bets that were placed. Examined people include students. A student who passes an exam on a result is the trained person the grant was meant to produce, with a record to show for it.
- *Pay for the human steps by name.* Checking, replicating, formalizing and explaining results are fundable work, and the first two receipts are how a funder would see that it was done. The one program we found that pays for such work is small. The $15 million effort for mathematics, in funding and resources [Simons-15M], is about 0.013% of what universities in the United States spent on research and development in fiscal year 2024 [HERD], and two of its three funders are AI companies. The comparison is rough, since the effort is for one field and the spending is for all of them.
- *Score proposals.* A proposal already says what the work will lead to. Written as bets with dates and probabilities, those statements can be scored when the grant comes up for renewal. Section 4 showed that the scoring rule makes the honest number the best one to write, and that the credit is largest where the baseline forecast is most wrong. A funder that keeps these records learns over time whose sense of direction to trust. Two conditions come with this. The honesty result of section 4 is about a bettor whose reward is in proportion to the credit. If the first award goes to whoever writes the boldest numbers, applicants are paid to inflate them, so the bets have to be kept out of the first decision to fund and scored later. A renewal that goes to the best scores is still not a reward in proportion to credit, which is the caveat of section 4 again. The result also takes the outcome as out of the bettor's hands, and at the proposal stage little is. The work has not been done yet, so even whether an independent group later reproduces it depends on how carefully the grantee does it and how well they share the materials. Either the bets are placed when the work is released, on what others then do with it, or the funder accepts that the score pays for making the work reproducible as well as for foreseeing it. The white paper guesses that "Perhaps vision is enough and AI cannot do that yet" [WP]. A record of scored bets is how a funder could find out.

**What nobody can promise.** Section 3 also showed what the argument does not settle. If the government holds its budget and wages stay where they were, the hours of human work are kept, apart from what the compute bill takes, and it gets up to 1/f times the usable science. If it holds the amount of science and takes the saving, the hours fall to the share f (`humanHours_ratio`). The model does not say which a government will choose. It says what holding the budget buys: up to 1/f times as much usable science as before. That is the case academics can honestly make for holding it.

Heidari and Mohseni name the cost that remains. In their words the objection is that "the value of understanding may justify individuals doing science, but not funders paying for slower science", and they grant that "resources spent on understanding results that already work are resources not spent on finding new ones" [Heidari-Mohseni]. That trade is real for results that already work, the kind with a cheap test. For the foundational kind, where nobody can yet run a test of what a result is good for, the examining is part of what the funder is buying.

### Universities

The white paper describes the university's loop this way. Research builds standing, standing draws students, students pay because the degree is "a ticket to the middle class or higher", and the money pays the academics [WP]. Its fear is that the loop breaks if "the value of the degree decreases because the value of knowing things to do work decreases" [WP].

Two different things can lower what a degree is worth, and the model of section 1 keeps them apart. One is the prize, V in the model, which here is what an employer will pay for a person who knows things. The other is c, the cost of getting the degree without knowing them. The white paper's fear is about the first. Section 1 adds the second, and it is the one a university can do something about.

Take the cost of faking first. A degree is a credential in the sense of section 1. When imitators can enter freely and faking costs less than the prize, a credential is worth what it costs to fake (`value_eq_fake_cost`). Coursework, problem sets and a written thesis are papers on a smaller scale, and the white paper's own example of what AI now produces is a thesis [WP]. We take it that where a degree is earned by unsupervised written work, an AI can now do much of that work, so the degree costs less to fake. That is an assumption, and we found no measurement of it. If it holds, the model says such a degree is worth less.

The repair for that is the one from section 2, and the university already owns the instrument. Qualifying examinations, oral examinations and the thesis defense are supervised tests of understanding. Heidari and Mohseni point to "qualifying examinations, job talks, grant panels and replies to reviewers" as places where understanding is already tested [Heidari-Mohseni]. The working group of theoretical computer scientists says the same about training: "a PhD in TCS should partially include training and evaluation components where the use of AI is forbidden" [Simons-TCS]. In the notation of section 2, a degree that rests on examination is a credential that costs a / β to fake. With free entry and a / β below the prize it is worth a / β (`exam_credential_value`), and a student who can learn the material for less than that never does better by guessing (`learning_beats_guessing`). A person who has learned is the product a university sells.

None of this touches the white paper's own fear. Examinations protect a degree against being faked. They do not raise what employers pay for knowing things. A degree that nobody fakes is worth exactly the prize (`value_without_imitators`), so if the prize falls the degree falls with it. On whether the prize shrinks, this write-up has only the conditional argument of section 3. Where a result has to be chosen, checked and understood by a person before it is used, people who know things are still needed. Where a cheap test will do, they are needed for less. We do not know how the work that graduates are hired for divides between the two.

The same instrument can protect the standing a university gets from research. If hiring and promotion look at three works in depth [Simons-TCS], and do it by questioning the candidate, a department's standing rests on what its people can answer for. An outsider with an AI subscription can buy papers. Answers under questioning are harder to buy.

The receipts also give the university something new to sell. The second receipt needs someone to supervise the exam and someone to hear the appeal when a person fails for the wrong reason, which section 2 showed does happen. Universities have the rooms, the examiners and the standing to certify. They could examine people who are not their students, on results that were not produced there. As far as we know nobody has tried this, and we do not know what it would earn.

### The case to make

The white paper says academics will have to convince people of three things: "only they can do this work, the work is hard, and it generates enough economic value when they do it that people should pay them for it" [WP]. Here is where each stands.

*Only they can do it.* This one fails, and the system proposed here does not rescue it. The receipts are open. Anyone who passes the exam holds the second receipt, and anyone whose forecasts beat the baseline's earns credit on the third. What training would give an academic is a low cost of learning. In the notation of section 2 it is a small L. The evidence for it is thin. In the greCAPTCHA study one participant prepared for five minutes on a stranger's paper that they recognized as relevant to their own research area, and scored 50.6, against a mean of 27.2 for unfamiliar papers. Across all the participants, the study's comparison of unfamiliar papers inside and outside a participant's own field found no difference it could tell from chance, with a "p-value estimated at 0.437" [greCAPTCHA]. All 31 were researchers, so that comparison is between researchers inside and outside a paper's field. It does not compare trained academics with newcomers. So one case points one way and the full sample shows nothing, on a day's notice and fifteen minutes of questions. If training does lower L, an expert can be examined on many results at little cost while a newcomer pays the full cost of learning each one. Either way the advantage has to be shown each time. It no longer comes with the job title.

*The work is hard.* Under the receipts this is so by design, and section 2 gives the amount. The second receipt behaves like a credential that costs a / β to fake, and the honest way to it costs a person whatever learning the result costs them.

*It generates enough value.* This is the 1/f argument of section 3, with that model's assumptions, and it holds on two conditions that are not in the academics' hands. The share f of human steps has to stay above zero for the results a funder wants, and the funder has to spend the saving on more results.

So the answers to the white paper's second and third questions are these. Its second question was whether society still values this work and whether anyone will pay for it. Its own answer was yes, in some capacity [WP]. We can add who pays first and why. Two AI companies, one of which released the mathematical results, have already committed funding and resources to help mathematicians absorb such results [OpenAI-math], [Simons-15M]. Journals pay in volunteer hours that are getting harder to find (section 3). A funder who wants results it can use ends up paying for the human steps, because in the model of section 3 they become most of what a usable result costs as producing gets cheap.

Its third question was whether the work is valuable enough to make up for what was outsourced, and its answer was "Likely not" [WP]. Ours is that, in the model of section 3, it depends on one number and one decision, and we can name both. The number is f. The decision is whether funders keep their budgets when each result gets cheaper. With the human time per usable result fixed, human hours are kept exactly when the number of usable results grows by a factor of at least 1/f (`humanHours_kept_iff`). Two things make that harder to reach. A funder that holds its budget gets there only when compute is free. While compute costs anything, the pay for people stays below the whole budget (`humanPay_strictAnti_in_compute`, `humanPay_free_compute`). In the model the whole budget was pay for people before AI, so at an unchanged wage their hours stay below what they were. And if AI also shortens the human steps, a usable result needs less human time than those steps used to take, and the growth needed is larger than 1/f (`humanHours_kept_iff_shortened`, `shortened_steps_raise_threshold`). Whether results will grow that much is the white paper's fourth question, the one about new doors, taken up in section 5.

### What this does not show

The federal argument rests on a reading of why governments fund research. Budgets are also set by politics, and nothing here predicts what a legislature will do.

The national figures from [HERD] are for the United States in one fiscal year.

That AI has made unsupervised degrees cheap to fake is an assumption, and we did not measure it. What follows from the model is only that, if it has, such a degree is worth less. Examinations answer that threat. They do not answer the white paper's fear that knowing things is itself worth less to employers, and we have no measurement of that either. The claim that training lowers the cost of learning a result rests on one participant in one study, against a comparison across that study's whole sample that found no effect of field.

We found no funder that scores proposals as bets or counts receipts in a grant report. The evidence that either would work is the evidence of section 4, and it is thin.

## 7. Where this could be wrong

Each section ended with what it does not show. This one takes the objections that could sink the argument as a whole, strongest first, and says for each what we can answer and what we cannot.

### The loop closes

The strongest objection is the white paper's own. It is a closed-loop system that produces usable results without people [WP], and it comes in two strengths.

In the weaker form AI takes over the human steps one at a time, such as checking a result or picking the next question. Then the share of the work that needs a person falls below f, and the cap of section 3 rises (`lower_share_higher_cap`). That is good for the amount of science and bad for the people who did those steps. A usable result then needs less of their time, and the growth in results needed to keep their hours rises above 1/f (`humanHours_kept_iff_shortened`, `shortened_steps_raise_threshold`).

In mathematics this has happened to checking the steps of a proof. For reviewing the evidence points both ways. One study ran four models that were current in 2026 on 200 published articles from journals in general science, life science and clinical medicine [LLM-review]. Three reviews in four recommended major revision or rejection for articles the journals had already published, and the four models reached the same decision on 21 of the 200. The reference in that study is the journals' own decisions to publish. In the authors' words "none of the reviews underwent expert assessment", and the models "were not the most expensive or largest models available" [LLM-review]. In a second study 45 scientists rated 2,960 separate criticisms taken from reviews of 82 papers in Nature-family journals, some of the reviews written by people and some generated by AI [Kim]. On a measure combining correctness, significance and evidence, one AI reviewer "scores above each paper's top-rated human reviewer (60.0% vs. 48.2%, p = 0.009)". The same study found that AI reviewers repeat each other far more than human reviewers do and have weaknesses that people do not share, and it places them "as complements to, not substitutes for, human reviewers" [Kim]. We read only its abstract. On this evidence the most section 3 can say is that AI does not yet do the checking alone. We cannot say how long that holds.

In the stronger form results stop passing through people at all. One AI system builds on what another produced, and people receive finished products together with tests that show they work. Inside such a loop f is zero and the argument of section 3 has nothing to say. That argument is a statement about results a person must trust or understand before they are used, and inside the loop there are none.

What we can say is where people still stand if that happens. They stand at the boundary of the loop, in two places. Someone decides what the loop is for. And someone decides whether to trust a product whose test is slow, costly or missing, which is the case for a drug's long-term effects and for anything that is used only once. The experiment with knowledge workers in section 5 is a small picture of that boundary. On the task chosen to lie outside what the AI could do well, the people who used it were wrong more often than those who did not [DellAcqua].

The proposed system would show which way this goes. The first receipt takes whatever checking AI can supply. For the third, the baseline can be an AI's forecast, and then a person can expect credit only when their number is closer to the true probability than the AI's (`credit_pos_iff`). If the AI's forecast is already the true probability, no forecast can expect to earn anything against it (`credit_le_zero_of_true_baseline`). If AI forecasts became that good, a field that kept these records should see its people's credit against the AI baseline average zero or less over many bets. That would be evidence that the part of vision a bet can test had been handed over as well. It would say nothing about deciding what the loop is for, or about payoffs that take decades. We know of no such evidence today.

Heidari and Mohseni answer the same objection by taking it as a starting point that "one indispensable aim of science is durable, collective human understanding of the world" [Heidari-Mohseni]. We have not leaned on that. A reader who holds it has a further reason to want the second receipt. A reader who does not is left with the conditional argument above.

### Knowing things pays less

This is the white paper's fear for the university, that "the value of knowing things to do work decreases" [WP], and section 6 could not answer it. The receipts raise what it costs to fake a credential. They do nothing for the prize. A credential that nobody fakes is worth exactly the prize (`value_without_imitators`), so if employers pay less for people who know things, an exam record certifies something that fewer of them will buy. What we have against that is the conditional argument of section 3. Where a result has to be chosen, checked and understood by a person before it is used, people who know things are needed. We do not know how much of the work that graduates are hired for is of that kind. What employers pay graduates over the coming years would show it, and that is outside what this write-up measured.

### The exam is beaten

An exam protects a prize up to a / β (section 2), and we found no measurement of β for the one exam of this kind that we know of. The study behind it had one participant who prepared with an AI and still scored 1.3 out of 100, and its participants had not been told the exact purpose of the test [greCAPTCHA]. A person with a week, an AI tutor and a job at stake is a different case.

Part of this worry dissolves. An AI tutor may help a person get through unprepared. It may also make learning cheaper. If a person uses one to study a paper until they can answer questions about it alone, under supervision, they have learned the paper. In the terms of section 2 the tutor lowered that person's cost of learning, and a person who can learn a paper for less than a / β never does better by guessing (`learning_beats_guessing`). A tutor that makes learning cheap moves people into that group.

The part that does not dissolve is supervision. Everything depends on the person answering without help in the room. The prototype was tested in person. One journal will ask authors to record video of themselves taking the exam [TMLR-2026]. If remote supervision cannot be made to work, the second receipt costs a trip to a testing room, and it would likely be used for hiring and degrees and rarely for single papers.

Exams can also be unfair. The study's authors name "Language proficiency, career stage, disability, anxiety, and unequal testing conditions" as things that may change what a person is able to show [greCAPTCHA]. In the prototype study three junior authors scored worse on their own papers than on a stranger's, and about one author in five was classed as a non-author at the best cut-off [greCAPTCHA]. An exam used as a gate with no appeal would punish real authors. Section 2 said a failed exam should lead to a conversation with a person. That adds a cost that we have not counted.

### The bets are gamed

The scoring rule of section 4 makes the honest number the best one to state for a given bet (`honest_is_best`, `honest_is_uniquely_best`). It does not choose the bets, and that is where the gaming would be.

A researcher can bet on things they control, such as their own next paper. So the outcome has to be judged by someone else and be out of the bettor's hands. A researcher can also keep to safe, small questions. Scoring against a baseline takes most of the gain out of the safe ones. On a sure thing the baseline is already close to the truth, and the most a bet can expect to earn is the squared gap between the two (`credit_honest`, `credit_le_honest`). The baseline does not make a question matter, so someone has to weigh bets by what is at stake, and we have no rule for that. The reward also has to follow the credit itself. Section 4 noted that a prize for the best record in a field is a different incentive, and we have not modeled it. A baseline made of colleagues' forecasts can be rigged by colleagues. An AI's forecast is out of their hands, and it brings a problem of its own. A bettor who can question the same model beforehand can pick the questions it gets wrong, or word a bet so that it does. So someone other than the bettor has to choose the questions and put them to the model.

We have no fix for the slow problem. The white paper notes that abstract discoveries become useful "often decades after someone proves them" [WP]. A bet that settles in thirty years rewards nobody in time. Bets have to be placed on nearer signs, and near signs are a weaker measure of vision than the thing itself.

### It protects insiders, or it burdens them

One complaint is that this is a wall built by academics to keep outsiders out. The receipts are open to anyone (section 6). The white paper's high school student who generates a thesis [WP] can have the first receipt for it as soon as the result is checked. If they then learn it well enough to pass the exam, they hold the second, and they deserve the standing that goes with it. What the system removes is standing for work its holder cannot answer for. That applies to professors as much as to anyone.

The opposite complaint is that honest researchers get more forms to fill in while the flood continues. The costs are real. The exam took 15 minutes in the prototype, and its authors say it should be longer [greCAPTCHA]. A bet is a few lines. The first receipt is the expensive one where it means an independent replication. Against that, the current filter is costly too. At one journal the share of submissions rejected without review went from about 6% in 2023 to about 53% [TMLR-interviews], and on one widely used system for handling submissions it now takes an average of 4.5 invitations to get one review, nearly double the 2018 figure [Silverchair]. Checking understanding by hand costs more. The same journal put its trial of author interviews at "25-30 hours of effort for 10 papers, which is not scalable", and plans to automate it [TMLR-2026].

### It fits only some fields

The sharpest numbers here come from mathematics and machine learning. The three-hour figure is for mathematics [OpenAI-math]. The participants in the exam study "primarily came from cognitive science and computing disciplines" and were recruited in one city [greCAPTCHA]. The white paper says the fields AI can replace today are "the abstract ones" [WP].

In a field where a result needs a year of experiments or a cohort of patients, an honest paper is still costly to produce, and for honest work the argument of section 1 predicts a smaller problem. A paper whose experiments were never run is another matter. The list of papers with placeholder sentences in section 5 includes 22 published in journals [Placeholders], and the post does not establish whether the experiments behind them were run. So the first receipt, a rerun or a replication by someone else, matters most where it costs most. Authors who took up language models posted more on bioRxiv and SSRN as well as on arXiv [Kusumegi], which suggests that the writing, at least, has become cheaper outside the abstract fields too. We have no measurement, for any experimental field, of how cheap it has become to produce a paper without doing the work, or of how often the experiments behind a paper were not run.

### What would settle it

Five measurements would settle most of this. We found none of them.

1. **β for a real exam.** Recruit people who did not write a paper, let them use an AI, pay them to pass the exam on it, and count how many do. That count is not yet β. Section 2's β is the chance of passing without having learned the paper, and some of these people will have learned it, which is the outcome the exam is meant to produce. Two ways to tell the cases apart are to allow so little time that learning the paper is out of reach, or to have an expert question each person who passes and count only those who cannot answer. Among the people who did not learn the paper, the share who still get through is β. With the cost of an attempt it gives a / β, the size of prize the exam can protect. The time taken by those who did learn the paper is a measure of L, the cost of learning.
2. **f for a field.** Record how researchers' hours on a usable result divided between producing and the human steps before they took up AI. That split is f. Then record the hours the human steps take per usable result afterwards. If those hours have not fallen, the human steps stayed at a person's speed and the cap of section 3 is 1/f. If AI made them u times faster, the cap is u/f (`speedup_both_lt_cap`), and the growth needed to keep human hours is above 1/f (`shortened_steps_raise_threshold`).
3. **The understood share.** For one venue, count how many of the results accepted in a year have at least one person who passed an exam on them.
4. **Whether credit predicts anything.** Have the authors at one venue place bets for two years against a baseline, and see whether those who earn credit are the ones whose work is later built on.
5. **Whether evaluators have moved.** The model of section 1 says that with free entry a credential is worth what it costs to fake, so one that is cheap to fake should carry little weight. Kusumegi and coauthors write that editors and reviewers "may increasingly rely on status markers such as author pedigree and institutional affiliation as signals of quality" [Kusumegi]. Hiring records from before and after language models came into wide use would show it.

If the first comes back with a β that cannot be pushed down at a bearable cost, the second receipt fails. If the second shows f near zero in a field, the economic argument offers little there, because keeping human hours would take usable results growing by a factor of at least 1/f (`humanHours_kept_iff`), and 1/f is then very large. Either result would be worth knowing.

### Our own bets

A write-up that proposes scored bets should place some. These are the forecasts of the AI model that wrote this text. They were placed on 3 December 2026, the day this section was first committed to the repository, and the repository's history is the record of that. Each can be settled from a public source.

| Bet | Settled by | Probability |
|---|---|---|
| By 31 December 2028, at least three journals or conferences have a stated policy of examining or interviewing some authors on their own submission before accepting it. TMLR counts as one if its policy is in force | The venues' published policies | 0.60 |
| arXiv receives more than 50,000 new submissions in October 2027. It received 42,152 in October 2026 | arXiv's monthly counts [arXiv-stats] | 0.60 |
| By 31 December 2028, a public paper or preprint reports how often non-authors who were trying to pass got through an automated exam on a paper. This is the count that measurement 1 above starts from | That paper | 0.70 |

The reasoning behind the first is that of section 1, that venues need a credential that costs something to fake. Behind the second is the same model, in which entry continues while a paper is worth more than it costs. The bet needs growth of about 19% in a year. October submissions grew 52% in the year to October 2026 and between 14% and 18% in each of the three years before [arXiv-stats]. The number is not higher because arXiv can tighten its own rules. The third is a bet that the count behind the first measurement gets made. It becomes β only if the study also separates passing unprepared from learning the paper.

As far as we can see none of the three outcomes is in our hands. The first and the third are things this write-up argues for, so it could move them a little if it were widely read. There is no baseline forecast for these, so they can be scored and cannot earn credit. Section 4 asks for a baseline from someone who has not seen the bettor's number, and a reader of this table has seen ours.

## The four questions

The white paper asks four questions and ends with its own short answers [WP]. Ours are next to them.

| The white paper's question | Its answer | Ours |
|---|---|---|
| What can't these laypeople generating papers do? | "Vision and Human Understanding" | Nothing that is closed to them. What a generated paper lacks is a person who understands it and a record of seeing where it leads. Both can be put on record, understanding by a supervised exam and the measurable part of vision by scored bets, and anyone who earns the records has earned the standing (sections 2, 4 and 6) |
| Does society still value that work, and will anyone pay for it? | "Still valuable and will have demand in some capacity" | Yes, in part. Two AI companies have already committed funding and resources to help mathematicians absorb machine-made results [OpenAI-math], [Simons-15M]. For results with no quick test, a funder who wants something usable is paying for the human steps. For universities the answer is partial. Examinations protect a degree against faking and do nothing if knowing things is itself worth less to employers (sections 3 and 6) |
| Is that work valuable enough to make up for what got outsourced? | "Likely not" | In the model of section 3 it depends on one number and one decision. With the human time per result fixed, human hours are kept exactly when usable results grow by a factor of at least 1/f. A funder that keeps its budget, at unchanged wages, gets nearer to that as computing gets cheaper and reaches it only when computing is free. One that takes the saving does not (sections 3 and 6) |
| What new doors has AI opened for academics specifically? | "The hardest question" | Checking at scale, larger single projects, and turning machine-made results into knowledge people hold. That experts pull ahead on new problems is still a guess (section 5) |

## Conclusion

The question behind this write-up was how research should be conducted now, so that people keep their standing and the work stays worth paying for. The answer that came out is to let the AI do the producing and to put human time where it is still scarce: choosing what to ask, checking the answer, and understanding it. Each of the three can be put on record, and a field should judge and pay people by those records and stop counting papers.

A field that did this would know what share of its checked results at least one person has passed an exam on. As far as we know, no field counts that today. Standing would rest on records built to be costly to fake and open to anyone willing to earn them, the white paper's high school student included. A funder of foundational research would have a reason to pay that is stated in its own terms, usable results per dollar.

The white paper asks where its strong, tall friend goes once the forklift arrives [WP]. In the analogy, a warehouse that moves more boxes needs more people who know where each one goes and whether the shelf will hold. The friend may be among them, and has to show it some other way than by lifting.

None of this is settled, and section 7 says what would unsettle it. A first step is small. A venue can give the exam to the authors of a sample of its accepted papers and publish how many pass. That would be a first count of the share.

## How this was made

The direction came from a person. The white paper, the question and the rules of the process are the author's. An AI model (Fable 5.2) wrote each section. A second AI model from a different developer (Gemini 4 Neon) reviewed each one and scored it from 0 to 100. A section passed at 90 or more and was otherwise revised and reviewed again. The write-up is those sections as they passed, put together by `loop/assemble.py`, with the changes their reviews left for this stage listed one by one in `loop/paper_edits.py`. It was then reviewed in the same way. Every review and every response to a review is a file in the repository, including the rounds that did not pass, and every draft that went to review is in its history.

The mathematics is in Lean 4 in `lean/`, and the build fails if a proof is unfinished or an axiom was added. Each source is in `sources/ledger.md` with its link and the exact words relied on. `loop/check_quotes.py` looks for each quoted passage of 25 characters or more in the ledger in copies of the sources saved when they were read. It reported five misses, which were checked by eye. The copies are not in the repository, because most are under copyright. The script does not compare the write-up with the ledger. The AI reviewer did that. The numbers and figures come from `analysis/figures.ipynb`. The writing, citation and figure guidance came from the Scientific Agent Skills library [Skills].

Here is the write-up's own record, in the terms of section 4.

```
Checked     The mathematics, by Lean. The ledger's longer quotations,
            by a script, against saved copies of the sources. The
            match between each theorem and the prose, the match
            between the prose and the ledger, and the reasoning, by
            an AI reviewer, which sections 3 and 7 say is not yet a
            stand-in for a person.
Understood  No person has been examined on it.
Bets        Three, in section 7.
```

## References

The exact words relied on from each source are in `sources/ledger.md`.

- **[WP]** "Erosion of Academic Prestige", `input/white-paper.md` in this repo. Read in full.
- **[greCAPTCHA]** Justin Payan, Bálint Gyevnár, Atoosa Kasirzadeh, Nihar B. Shah. "greCAPTCHA: Assessing Understanding as Evidence of Research Authorship Under Generative AI." arXiv:2609.20481v1, 17 September 2026. https://arxiv.org/abs/2609.20481
- **[TMLR-2026]** TMLR Editors-in-Chief. "Towards More Ambitious and Responsible Research." TMLR Blog, 1 December 2026. https://blog.tmlr.org/2026/towards-more-ambitious-and-responsible-research/
- **[TMLR-interviews]** Nihar B. Shah. "Asking Authors About Their Own Papers." TMLR Blog, 16 September 2026. https://blog.tmlr.org/2026/asking-authors-about-their-own-papers/
- **[Placeholders]** "Self-confessed Fabrications and Rise of TBDs." Research on Research blog, 20 October 2026. https://researchonresearch.blog/2026/10/20/self-confessed-fabrications-and-rise-of-tbds/
- **[Heidari-Mohseni]** Hoda Heidari, Aydin Mohseni. "Why and How to Do Science When AI Is Better at It: A Framework Grounded in Human Understanding and Direction." arXiv:2610.36116v3, 6 November 2026. https://arxiv.org/abs/2610.36116
- **[Studio]** Oliver López Corona. "From Authorial Mathematics to Studio Mathematics: Ecobiontic Forms of Proof after Large Language Models." arXiv:2608.22194, 23 August 2026. https://arxiv.org/abs/2608.22194
- **[Simons-TCS]** Simons Institute for the Theory of Computing. "AI and TCS: The Next Six Months." Working group report, released 28 September 2026. https://simons.berkeley.edu/news-publications-videos/ai-tcs-working-group
- **[OpenAI-math]** OpenAI. "Sharing AI progress in mathematics." 6 October 2026, updated 15 October 2026. https://openai.com/index/sharing-ai-progress-in-mathematics/
- **[Simons-15M]** Simons Foundation. "Simons Foundation Launches $15M Effort To Help Mathematicians Navigate AI Era." 15 October 2026. https://www.simonsfoundation.org/news/simons-foundation-launches-15m-effort-to-help-mathematicians-navigate-ai-era/
- **[Kusumegi]** Keigo Kusumegi, Xinyu Yang, Paul Ginsparg, Mathijs de Vaan, Toby Stuart, Yian Yin. "Scientific production in the era of large language models." Science 390(6779):1240–1243, 2025. https://doi.org/10.1126/science.adw3000 (preprint with the same text: https://arxiv.org/abs/2601.13187)
- **[Hao]** Qianyue Hao, Fengli Xu, Yong Li, James Evans. "Artificial intelligence tools expand scientists' impact but contract science's focus." Nature 649(8099):1237–1243, published 14 January 2026. https://doi.org/10.1038/s41586-025-09922-y
- **[LLM-review]** Bastien Le Guellec, Su Hwan Kim, Raphael Bentegeac, Aghiles Hamroun. "Major Revision, Minor Accountability: LLMs as Reviewers of Published Articles in Top-Tier Journals." arXiv:2610.31414, 22 October 2026. https://arxiv.org/abs/2610.31414. Authors' summary: Le Guellec and Kim, "Down the rabbit hole of LLM peer review", 11 November 2026, https://radiologyai.substack.com/p/down-the-rabbit-hole-of-llm-peer
- **[Kim]** Seungone Kim, Dongkeun Yoon, Kiril Gashteovski and 55 others, the last of them Graham Neubig. "On the limits and opportunities of AI reviewers: Reviewing the reviews of Nature-family papers with 45 expert scientists." arXiv:2605.20668, 20 May 2026. https://arxiv.org/abs/2605.20668
- **[Silverchair]** Silverchair. "The Numbers Behind the Noise: What Our 2026 Peer Review Report Shows." 19 May 2026. https://www.silverchair.com/news/the-numbers-behind-the-noise/
- **[arXiv-stats]** arXiv. Monthly submissions, CSV at https://arxiv.org/stats/get_monthly_submissions (page: https://arxiv.org/stats/monthly_submissions).
- **[ChatGPT-release]** OpenAI. "Introducing ChatGPT." 30 November 2022. https://openai.com/index/chatgpt/
- **[Brynjolfsson]** Erik Brynjolfsson, Danielle Li, Lindsey Raymond. "Generative AI at Work." Quarterly Journal of Economics 140(2):889–942, 2025. https://doi.org/10.1093/qje/qjae044 (preprint: https://arxiv.org/abs/2304.11771)
- **[Noy-Zhang]** Shakked Noy, Whitney Zhang. "Experimental evidence on the productivity effects of generative artificial intelligence." Science 381(6654):187–192, 2023. https://doi.org/10.1126/science.adh2586
- **[DellAcqua]** Fabrizio Dell'Acqua, Edward McFowland III, Ethan Mollick, Hila Lifshitz-Assaf, Katherine C. Kellogg, Saran Rajendran, Lisa Krayer, François Candelon, Karim R. Lakhani. "Navigating the Jagged Technological Frontier: Field Experimental Evidence of the Effects of Artificial Intelligence on Knowledge Worker Productivity and Quality." Harvard Business School Working Paper 24-013, September 2023. https://www.hbs.edu/faculty/Pages/item.aspx?num=64700
- **[Gordon]** Michael Gordon, Domenico Viganola, Anna Dreber, Magnus Johannesson, Thomas Pfeiffer. "Predicting replicability—Analysis of survey and prediction market data from large-scale forecasting projects." PLOS ONE 16(4):e0248780, 2021. https://doi.org/10.1371/journal.pone.0248780
- **[Gneiting-Raftery]** Tilmann Gneiting, Adrian E. Raftery. "Strictly Proper Scoring Rules, Prediction, and Estimation." Journal of the American Statistical Association 102(477):359–378, 2007. https://doi.org/10.1198/016214506000001437 (copy read: https://sites.stat.washington.edu/raftery/Research/PDF/Gneiting2007jasa.pdf)
- **[HERD]** National Center for Science and Engineering Statistics. "Universities Report 8.1% Growth in R&D Expenditures in FY 2024, Reaching Over $117 Billion." NSF 26-305. https://ncses.nsf.gov/pubs/nsf26305
- **[Spence]** A. Michael Spence. "Signaling in Retrospect and the Informational Structure of Markets." Prize Lecture, 8 December 2001. https://www.nobelprize.org/uploads/2018/06/spence-lecture.pdf
- **[Amdahl]** Gene M. Amdahl. "Validity of the single processor approach to achieving large scale computing capabilities." AFIPS Spring Joint Computer Conference, 1967, pp. 483–485. https://doi.org/10.1145/1465482.1465560
- **[Aghion-Jones-Jones]** Philippe Aghion, Benjamin F. Jones, Charles I. Jones. "Artificial Intelligence and Economic Growth." Chapter 9 of The Economics of Artificial Intelligence: An Agenda, University of Chicago Press, 2019, pp. 237–290. https://doi.org/10.7208/chicago/9780226613475.003.0009 (copy read: https://web.stanford.edu/~chadj/AJJ-AIandGrowth.pdf)
- **[Hanley-McNeil]** James A. Hanley, Barbara J. McNeil. "The meaning and use of the area under a receiver operating characteristic (ROC) curve." Radiology 143(1):29–36, April 1982. https://doi.org/10.1148/radiology.143.1.7063747
- **[Carlini]** Nicholas Carlini. "How to win a best paper award (or, an opinionated take on how to do important research that matters)." 9 March 2026. https://nicholas.carlini.com/writing/2026/how-to-win-a-best-paper-award.html
- **[Skills]** Timothy Kassis, Vinayak Agarwal, Yuhuan He, Darshil Patel, Aubrey M. Brueckner. "Scientific Agent Skills: A Library of Procedural Knowledge for Research Agents." arXiv:2609.00065, 2026. https://doi.org/10.48550/arXiv.2609.00065
