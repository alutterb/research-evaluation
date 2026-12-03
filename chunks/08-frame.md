# 8. The frame

This chunk holds the parts that open and close the assembled write-up: the title, the abstract, the introduction, the answers to the white paper's four questions, the conclusion, and a note on how the write-up was made. It makes no claim that sections 1 to 7 do not make.

## Title

Three receipts: evaluating research when results are cheap and understanding is not

## Abstract

The white paper this write-up answers starts from the observation that "AI can now generate scientific manuscripts" [WP]. In mathematics one company reports new results, many with machine-checked proofs, and estimates that an average one took the computing of about three hours of thinking by its ChatGPT Pro product [OpenAI-math]. So a paper no longer shows, as it once did, that its author understood the work. The white paper asks what is then left of academic prestige and who will pay for it. Our answer to both is that AI made results cheap and left human understanding expensive, so a field should evaluate and pay for what is still expensive.

Two small models carry the argument, and every statement in them is proved in Lean 4. In the first, a credential that outsiders are free to fake for a cost c ends up worth exactly c, however far the prize attached to it is above c. In the second, a share f of research is steps that stay at a person's speed: choosing, checking and understanding. Usable results then arrive less than 1/f times faster however fast the producing becomes. If each result needs a fixed amount of human time at an unchanged wage, then as computing gets cheaper more of a fixed budget is paid to people.

We propose that every result carry three records: a claim that was checked, a person who passed a supervised exam on it, and a dated forecast that is scored later. In the one study of such an exam that we found, 31 researchers were each examined for 15 minutes on a paper of their own and for 15 minutes on an unfamiliar one, and an own-paper score beat an unfamiliar-paper score in 90% of pairings [greCAPTCHA], [Hanley-McNeil]. The answer on who pays is partial for universities. Supervised exams keep a degree from being faked, and they do nothing if employers come to pay less for what graduates know. We also found no measurement of two quantities the argument depends on, the share f and the rate at which unprepared people pass the exam, and we say what measuring them would settle.

## Introduction

Before the forklift, a heavy box on a high shelf showed that someone strong had put it there. The white paper uses that picture for research [WP]. A paper used to show that someone who understood a field had written it. Now, the white paper says, "a high schooler today can generate a math PhD thesis as good as a decent one from 2022" [WP]. The box on the shelf no longer says who lifted it. The white paper puts the academic's question this way: "how do I provide economic value and prestige beyond what a layperson or hobbyist can?" [WP].

The usual replies do little. Asking for more papers does little, because each one is now cheap for everybody. Asking authors to sign that they understand their paper costs them a click. A ban on AI rests on what authors say about how a paper was made, and "a false claim that a result is understood can be caught, whereas a self-report about process cannot" [Heidari-Mohseni].

The way out starts from the warehouse. The forklift made lifting cheap. It did not make it cheap to know which box goes where, or whether the shelf will hold, and with more boxes moving, those are what the warehouse waits on. This is an analogy, and the sections that follow do the work. In research the part that became cheap is producing a result. The parts that have stayed expensive so far are choosing what to ask, checking the answer, and understanding it well enough to use it. Our claim is that standing can be made to rest on those parts, and that a funder who wants results it can use has a reason to pay for them.

Take standing first. In a small model, a credential that anyone is free to fake at a cost below the prize ends up worth exactly that cost (section 1). What has been measured points the same way. Submissions to arXiv in October 2026 were 2.40 times those of October 2022 [arXiv-stats]. When one of a journal's editors asked to interview the authors of ten papers that were about to be rejected without review, the authors of three "were unable to answer basic questions about the paper" [TMLR-interviews]. So the test for any fix is what it costs a person who lacks the understanding (section 2). Several of the fixes now being tried cost such a person close to nothing. A supervised exam on the paper can be made costly to get through unprepared. Once an attempt costs more than it can be expected to win, nobody gains by guessing, and the only way left to gain from the exam is to understand the paper.

Then money. If the steps that need a person are a share f of the work and stay at a person's speed, usable results arrive less than 1/f times faster however fast the rest becomes. If each result needs a fixed amount of human time at an unchanged wage, a fixed budget buys up to 1/f times as many of them, and as computing gets cheaper more of that budget goes to people (section 3). Whether the hours of human work are kept depends on whether funders spend the saving on more results.

The steps that stayed expensive are three: checking, understanding and choosing. A paper used to vouch for all three at once. AI has pulled them apart, and we ask for a separate record of each (section 4).

| The question | The receipt | What stands behind it |
|---|---|---|
| Is the result right? | A checked claim | A proof assistant, a rerun by someone else, or a replication |
| Does a person understand it? | An examined person | A supervised exam on the result, open to authors and readers |
| Did they see where it leads? | A scored bet | A dated forecast with a probability, scored against someone else's forecast when the date comes |

For a researcher this comes down to a few working habits (section 5). For the two funders the white paper names it gives a reason to pay, and for universities that reason is partial (section 6). As far as we know, nobody has run this system. We found no measurement of two numbers it depends on, and the strongest objection is that AI will take over the human steps as well. Section 7 says what would settle these and places three bets of our own.

## The four questions

The white paper asks four questions and ends with its own short answers [WP]. Ours are next to them.

| The white paper's question | Its answer | Ours |
|---|---|---|
| What can't these laypeople generating papers do? | "Vision and Human Understanding" | Nothing that is closed to them. What a generated paper lacks is a person who understands it and a record of seeing where it leads. Both can be put on record, understanding by a supervised exam and vision by scored bets, and anyone who earns the records has earned the standing (sections 2, 4 and 6) |
| Does society still value that work, and will anyone pay for it? | "Still valuable and will have demand in some capacity" | Yes, in part. Two AI companies have already committed funding and resources to help mathematicians absorb machine-made results. For results with no quick test, a funder who wants something usable is paying for the human steps. For universities the answer is partial. Examinations protect a degree against faking and do nothing if knowing things is itself worth less to employers (sections 3 and 6) |
| Is that work valuable enough to make up for what got outsourced? | "Likely not" | In the model of section 3 it depends on one number and one decision. With the human time per result fixed, human hours are kept exactly when usable results grow by a factor of at least 1/f. A funder that keeps its budget, at unchanged wages, gets nearer to that as computing gets cheaper and reaches it only when computing is free. One that takes the saving does not (sections 3 and 6) |
| What new doors has AI opened for academics specifically? | "The hardest question" | Checking at scale, larger single projects, and turning machine-made results into knowledge people hold. That experts pull ahead on new problems is still a guess (section 5) |

## Conclusion

The question behind this write-up was how research should be conducted now, so that people keep their standing and the work stays worth paying for. The answer that came out is to let the AI do the producing and to put human time where it is still scarce: choosing what to ask, checking the answer, and understanding it. Each of the three can be put on record, and a field should judge and pay people by those records and stop counting papers.

A field that did this would know what share of its checked results anybody understands. As far as we know, no field counts that today. Standing would rest on records built to be costly to fake and open to anyone willing to earn them, the white paper's high school student included. A funder of foundational research would have a reason to pay that is stated in its own terms, usable results per dollar.

The white paper asks where its strong, tall friend goes once the forklift arrives [WP]. In the analogy, a warehouse that moves more boxes needs more people who know where each one goes and whether the shelf will hold. The friend may be among them, and has to show it some other way than by lifting.

None of this is settled, and section 7 says what would unsettle it. A first step is small. A venue can give the exam to the authors of a sample of its accepted papers and publish how many pass. That would be a first count of the share.

## How this was made

The direction came from a person. The white paper, the question and the rules of the process are the author's. An AI model (Fable 5.2) wrote each section. A second AI model from a different developer (Gemini 4 Neon) reviewed each one and scored it from 0 to 100. A section passed at 90 or more and was otherwise revised and reviewed again. Every draft that went to review, every review and every response to a review is in the repository, including the rounds that did not pass.

The mathematics is in Lean 4 in `lean/`, and the build fails if a proof is unfinished or an axiom was added. Each source is in `sources/ledger.md` with its link and the exact words relied on, and `loop/check_quotes.py` compares those words with copies of the sources saved when they were read. The copies are not in the repository, because most are under copyright. The numbers and figures come from `analysis/figures.ipynb`. The writing, citation and figure guidance came from the Scientific Agent Skills library [Skills].

Here is the write-up's own record, in the terms of section 4.

```
Checked     The mathematics, by Lean. The quotations, by a script.
            The match between each theorem and the prose, and the
            reasoning, by an AI reviewer, which section 3 says is
            not yet a stand-in for a person.
Understood  No person has been examined on it.
Bets        Three, in section 7.
```
