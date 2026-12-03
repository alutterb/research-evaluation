# 1. A paper is worth what it costs to fake

A research paper used to do two jobs. It reported a result, and it showed that its authors knew the field well enough to get that result. Standing came from the second job. A hiring committee reads a list of papers as a record of what a person can do, and so does a grant panel. That reading rested on one fact: someone who did not understand the field could not produce the paper. The fact no longer holds.

Two words first. A *credential* is anything a person shows to others to win a prize such as a job, a grant or a reputation. To *fake* a credential is to obtain it without the skill it is taken to show. Faking in this sense does not need a false result. A correct paper that an AI wrote for someone who cannot explain it is a true result and a faked credential.

## What has been measured

**There are many more papers.** arXiv is a public archive where researchers post their papers, and it publishes its count of new submissions for every month [arXiv-stats]. In October 2022, a month before ChatGPT was released [ChatGPT-release], the count was 17,551. In October 2026 it was 42,152, which is 2.40 times as many. From 2012 to 2022 the yearly total grew by 8.2% a year on average. Had that rate continued, January to November 2026 would have brought about 234,000 submissions. It brought 354,714, which is 52% more. The notebook `analysis/figures.ipynb` reruns these numbers and draws Figure 1.

![Line chart of new arXiv submissions per month from January 2010 to November 2026. The monthly count rises steadily from about 5 thousand in 2010 to about 15 thousand in 2022, then climbs much faster to about 42 thousand in late 2026. A dashed line continuing the 2012 to 2022 growth rate reaches only about 22 thousand by late 2026. A dotted vertical line marks the release of ChatGPT on 30 November 2022.](../analysis/figures/arxiv_submissions.png)

*Figure 1. New arXiv submissions per month. The thin line is each month and the thick line is the average of the twelve months up to that point. The dashed line carries the 2012 to 2022 growth rate forward from 2022.*

The count cannot say why it rose. arXiv also grows when fields grow and when new fields start to use it. The last three months of the series sit far above everything before them, so we checked that the comparison does not rest on them alone: January to August 2026 is 26.8% above the same months of 2025.

A study of authors gets closer to the cause. Kusumegi and coauthors built a detector for abstracts written with a large language model (an LLM, the kind of AI behind ChatGPT) and marked each author as an adopter from the first paper that tripped it. They then compared how many papers adopters submitted before and after that point with similar authors who never tripped it, leaving out the core AI fields. Adoption went with a rise in output of 36.2% on arXiv, 52.9% on bioRxiv, a similar archive for biology, and 59.8% on SSRN, one for the social sciences [Kusumegi]. The authors say that this is an association, that their detector is imperfect, and that people who take up LLMs may differ from those who do not.

**Polish stopped tracking quality.** The same study measured something closer to the credential itself. It scored each paper's writing complexity with a standard readability formula built from sentence length and syllables per word. As a stand-in for quality it used whether a preprint posted since 2023 had been published in a peer-reviewed venue by June 2024. For papers written without an LLM, more complex writing went with a better chance of being published. For LLM-assisted papers the relation reversed, and more complex writing went with a worse chance [Kusumegi]. Their reading is the one we take up below: "As the effort required to produce polished prose declines, so too does its utility as a signal of an author's command of a topic". Complex prose used to go with command of a topic, and an LLM now supplies it to anyone who asks. The window closes in June 2024, so this is evidence from the first year and a half of these tools.

**Some authors cannot explain their own papers.** In August 2026 one of the editors-in-chief of the machine learning journal TMLR (Transactions on Machine Learning Research) asked to interview the authors of 10 submissions that were about to be rejected without review [TMLR-interviews]. One paper was withdrawn, one set of authors was unavailable and one did not show up. For three papers the authors "were unable to answer basic questions about the paper". For three more they handled the high-level ideas and struggled with technical details. One set of authors answered everything, though the editor found a major flaw in that paper. The same post reports that the journal's share of papers rejected without review went from about 6% in 2023 to about 53%. Ten papers picked informally from the rejection pile cannot say how common this is among all submissions. They show that it happens, and that an editor could find it in a conversation of about thirty minutes. The editor reports 20 to 25 hours of work in total for 8 papers, so the conversations themselves were a small part of the cost.

**In one field the computing for a new result takes hours.** In October 2026 OpenAI released a set of new mathematical results from an internal model, many with machine-checked proofs, and wrote that "the average result used the equivalent compute of roughly three hours of ChatGPT Pro thinking" [OpenAI-math]. This is the company's own estimate and it counts computing only. It leaves out the people who chose the problems and ran the model. The post does not say whether it includes attempts that failed, or how large an average result is. It is also mathematics only, from a model internal to one company. With those limits, it is the one number we have for what the producing of a new result now costs.

## Why a signal fails when it gets cheap

The key idea is fifty years old. Spence asked how an employer can learn something it cannot see, such as a worker's ability, from something it can see, such as a degree. His answer was that the degree tells the two groups apart only when it costs the less able group more: "the reason it is able to do so is that the cost of the signal is negatively correlated with the unseen characteristic that is valuable to employers" [Spence]. He also said what happens otherwise: "When signaling costs are the same one can never prevent group 1 from imitating group 2 behavior when it is to their advantage to do so" [Spence]. Group 1 is the less able group.

A paper was such a signal. Writing one cost a person who understood the field months, and it cost a person who did not understand the field more than they could pay. AI has pulled the second cost down toward the first.

Spence's lecture does not say how much the signal is then worth. One more step does, and it is the ordinary one that anything worth more than it costs gets copied. We wrote it as a small model and proved each statement in Lean (`lean/ResearchEvaluation/Signal.lean`).

Suppose a holder of the credential who has the skill is worth V to an employer, and a holder who lacks it is worth nothing. Some number h of holders have the skill, with h above zero. There are also l imitators, who each paid c to fake the credential, with c above zero and below V. The employer cannot tell holders apart, so it pays every holder the average worth. That average is V times the share of holders who are real, V · h / (h + l). This is what the credential is worth to whoever holds it.

Take V = 100, c = 20 and h = 10. With no imitators the credential is worth 100. An outsider can get it for 20, so outsiders come in. With 10 imitators half the holders are real and the credential is worth 50, still more than 20, so more come in. With 40 imitators one holder in five is real and the credential is worth 20. Now faking gains nothing and entry stops. Past 40 it would be worth less than it costs, and some would leave (Figure 2).

![Curve showing the worth of a credential falling from 100 with no imitators to about 9 with 100 imitators. A dashed horizontal line at 20 marks the cost of faking. The two cross at 40 imitators, marked as the point where imitators stop. Left of that point is labelled faking pays, more enter. Right of it is labelled faking loses, some leave.](../analysis/figures/credential_value.png)

*Figure 2. The worked example. The solid line is what the credential is worth as imitators enter. The dashed line is what it costs to fake. The numbers are made up to draw the theorem.*

The general statements are these.

- With no imitators the credential is worth V (`value_without_imitators`).
- While there are fewer imitators than h · (V − c) / c, the credential is worth more than c and faking pays (`imitation_pays_below`). With more than that, it is worth less than c (`imitation_loses_above`).
- At that number the credential is worth exactly c (`value_eq_fake_cost`). **A credential is worth what it costs to fake**, as long as faking costs less than the prize.
- At that number the share of holders who are real is c / V (`credibility_eq_cost_over_prize`).
- Every added imitator lowers the worth of the credential, for the skilled holders as well (`more_imitators_lower_value`).

## What this gives

The prize drops out. As long as faking costs less than the prize, the worth of the credential at rest does not depend on V or on how many skilled people hold it. A bigger prize brings in more imitators (`more_prize_more_imitators`) until the credential is worth c again. So a field cannot restore the standing of its papers by attaching bigger rewards to them.

The most valuable credentials become the least believable. The share of real holders is c / V, so for a given cost of faking, the larger the prize, the smaller that share. This is the white paper's worry about prestige [WP] in one fraction.

The people who lose are the ones who have the skill. Before imitation their credential was worth V. Afterwards it is worth c, and their skill is what it was.

The only repair is on the cost side, and it has to be the right cost. Asking for more papers does raise the cost of faking, since ten papers cost an imitator ten times what one does. It raises the cost by the same factor for a person who has the skill, and Spence's condition is that a signal tells two groups apart only when it costs the less able group more. More papers also mean more reading for the people who judge them. What helps is a credential that stays expensive for a person who lacks the skill and is cheap for a person who has it. The best case is one where the cheapest way to get the credential is to acquire the skill, because then the people who "fake" it have stopped being imitators.

## What this does not show

The model is small. It has one prize, one cost of faking that is the same for every imitator, and an employer who can see nothing except the credential. Real evaluators also see who a person trained with and where they work. Kusumegi and coauthors write that evaluators may come to rely more on exactly those things, "status markers such as author pedigree and institutional affiliation" [Kusumegi], as the paper tells them less. If so, the cost falls on people who have the skill and lack the pedigree. That prediction is theirs and has not been measured.

The model also assumes that imitators can enter freely. It says where entry stops and nothing about how fast it gets there.

It holds the number of skilled holders fixed, and it needs at least one. It does not ask whether skilled people keep earning a credential once it is worth only c. If they all stopped, every holder would be an imitator and the credential would be worth nothing (`value_without_skilled`).

The measurements above fit the model. More credentials are being issued, an old marker of quality has stopped working, and some holders cannot back the credential up. None of the studies measured a cost of faking or a prize, so they do not test it. And the three-hour figure is for mathematics. In fields where a result needs an experiment or new data, the cost of a paper without understanding is higher, and we do not know by how much.
