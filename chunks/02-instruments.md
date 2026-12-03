# 2. What the fixes cost to fake

Fields have started to react. In the last four months of 2026 a working group of theoretical computer scientists and the editors of the machine learning journal TMLR each published a list of changes, and STOC 2027, a conference in theoretical computer science, adopted several of the first group's [Simons-TCS], [TMLR-2026]. Read as a list they look unrelated: a checkbox, a video, a cap on submissions, an interview. It is hard to say which of them will work.

Section 1 gives one question to put to each. What does it cost a person who lacks the understanding to get through? If the answer is close to nothing, the fix leaves the credential worth close to nothing. For the fixes that do cost something there is a second question. Is it cheaper to gain the understanding than to get through without it? Where it is, the fix does more than filter people out, because the people who would have faked now learn.

## The fixes, one by one

The costs in the third column are our reading of how each fix works. Two rows rest on measurements, the editor's interviews and the software exam, and the text after the table describes both.

| Fix | Where | Cost to someone who lacks the understanding | What it is good for |
|---|---|---|---|
| A signed statement that the authors understand the work and have verified it | Adopted for the STOC 2027 conference [Simons-TCS] | A click | It puts a claim on record that an exam can test later. Alone it stops only people who will not sign a false statement |
| A sentence or two from each author on how the paper fits their research vision | TMLR, from January 2027 [TMLR-2026] | Two sentences an AI can write | It becomes a signal only if it is dated and later compared with what happened (section 4) |
| Rejection for unclear writing | Adopted for STOC 2027 [Simons-TCS] | Close to nothing, since an LLM supplies polished prose [Kusumegi] | It saves readers' time, which section 3 argues is the scarce thing |
| A cap on submissions per author, with five recommended | Adopted for STOC 2027 [Simons-TCS] | One of the slots, the same for everyone | It limits the load on reviewers. It costs both groups the same, so by Spence's condition it cannot tell them apart |
| A talk video with each submission | Adopted for STOC 2027 [Simons-TCS] | An hour or two reading out a script | More than a click, and nobody asks a follow-up question |
| A machine-checked proof | Suggested for theory papers at TMLR [TMLR-2026] | Falling. One AI company released new results with Lean proofs for many of them [OpenAI-math] | It shows the result holds. It says nothing about a person |
| Judging a candidate on at most three works, in depth | Supported by more than 100 faculty [Simons-TCS] | Whatever the depth check costs | It drops the count of papers, the cheapest thing to inflate. The work is done by the depth check |
| An interview with an editor | Tried on 10 papers at TMLR [TMLR-interviews] | Answering follow-up questions live | It found authors who could not answer, at about 3 hours of an editor's time per paper |
| A supervised exam on the paper, written and graded by software | Prototype with 31 people [greCAPTCHA]; TMLR, from January 2027 [TMLR-2026] | Passing by luck, or learning the paper | The one fix here that can be both cheap to run and costly to fake |

Three things stand out. The fixes that cost a faker nothing (the statement, the vision sentences, clear writing) are still worth having for other reasons, and the table says what those are. The cap and the video cost something, and the cost is about the same whether or not the person understands the paper. By Spence's condition a signal with the same cost for both groups cannot tell them apart. Only the last three rows ask the person a question they cannot prepare a script for.

That is an old idea. Heidari and Mohseni point out that "understanding is tested where it is already tested, in qualifying examinations, job talks, grant panels and replies to reviewers: whether someone used AI matters less than whether they can answer for the work without it" [Heidari-Mohseni]. A thesis defense works the same way. The new part is doing it for every paper, which an editor cannot do by hand. One TMLR editor-in-chief spent "20 to 25 hours in total across two weeks for 8 papers" [TMLR-interviews], and everyone who does that journal's editorial work is an unpaid volunteer [TMLR-interviews].

## The exam that has been tested

greCAPTCHA is software that reads a manuscript, writes questions about it with a grading rubric for each, and grades the answers against the rubrics [greCAPTCHA]. Three kinds of question ask for written answers: why a choice in the paper was made, what background it relies on, how it could fail. A fourth kind is multiple choice, where the person picks the one correct option about the manuscript from several incorrect ones. The person has the paper open while answering, and the questions are written so that the answer cannot be looked up in it.

Its authors tested it on 31 researchers, most of them PhD students. Each came to a one-hour session and answered eight questions in 15 minutes about one of their own papers, and eight more about a paper they had not written, which had been emailed to them the day before. The sessions were in person and proctored.

The mean score was 49.7 on a participant's own paper and 27.2 on the unfamiliar one. The paper summarizes the separation with an AUC of 0.90. That number means a score on one's own paper beat a score on an unfamiliar paper in 90% of pairings, where 50% would be chance. Without the multiple-choice questions it rises to 0.934, and the multiple-choice questions alone reach 0.595. Written answers are what separate the two groups.

Two participants show the range. One used an AI to walk through the unfamiliar paper beforehand and still scored 1.3 on it against 51 on their own. Another recognized the unfamiliar paper as close to their own research and, after five minutes of preparation, scored 50.6 against 53.1 on their own. As a test of authorship the second case is a miss. As a test of whether a person understands a result it may well be correct, since the paper was in that person's own area.

## What an exam can protect

An exam is never perfect, so the useful question is how large a prize a given exam can stand behind. The answer has two parts, and both are proved in `lean/ResearchEvaluation/Signal.lean`.

Say that a person who has not learned the material passes with probability β, above zero and at most one, and that an attempt costs a, above zero. The cost is whatever the attempt takes: preparation time, a fee, a failed attempt left on record. Let W be what passing is worth.

**Deterrence.** An unprepared attempt gains β · W − a on average. It is not worth making exactly when W is at most a / β (`exam_deters_iff`). So a / β is the largest prize for which a blind attempt does not pay. In the setting of section 1, where imitators enter until an attempt gains nothing, the credential behind the exam ends up worth a / β, provided that is less than the prize (`exam_credential_value`). In the terms of section 1, the exam behaves like a credential that costs a / β to fake.

On these terms a short exam is weak. If an attempt costs one day and one unprepared person in five passes, the exam protects a prize worth five days of work. We take it that a paper in a good venue is worth more than that to a career.

More questions help quickly. In the simplest case an unprepared person must get every question right and has probability p of doing so on each, independently of the others. Then k questions are passed with probability pᵏ, and each added question multiplies the protected prize by 1 / p (`protected_prize_grows`). With p at one half, eight questions bring the false-pass rate to 1 in 256. Real exams pass people on a total score, so these numbers are an illustration of the direction. The greCAPTCHA authors make the same point about their own prototype: "In realistic deployments a greCAPTCHA should involve more questions with a longer time limit to reduce variance" [greCAPTCHA].

**Learning.** The exam does not have to be unbeatable. Suppose a person can learn the material and sit the exam at a total cost L, and that someone who has learned it passes. If L is less than a / β, then whenever an unprepared attempt would at least break even, learning first gains strictly more (`learning_beats_guessing`). Where guessing would pay, learning pays better. Where guessing would not pay, nobody guesses. Either way nobody is left who prefers to guess.

This changes what a venue should aim for. It does not need an exam that no outsider can pass. It needs guessing to be a worse deal than learning the paper. In the model, everyone who then passes has learned it, and that includes the author who had an AI write the paper and then studied it until they could answer for it. The white paper names understanding as what is left for people [WP]. An exam built this way produces it. The greCAPTCHA authors expect the same effect: it "could encourage authors to study their work more carefully" [greCAPTCHA].

## What this does not show

The prototype's paper reports no value for β. Its headline error rate runs the other way: at the best cut-off about 20% of authors were classed as non-authors [greCAPTCHA]. So we cannot compute a / β for the exam that exists.

Its non-authors were not trying to beat it. Participants were "not told the exact purpose of the system beforehand" [greCAPTCHA]. The case that matters is a person with a day, an AI tutor and a reason to pass. The study has one participant who prepared with an AI, and that participant had no stake in passing.

Authors can fail for reasons other than not understanding. Three junior participants scored worse on their own papers than on the unfamiliar one, and 16 of the 31 disagreed with some part of the grading. The authors warn that "an unsuccessful response does not by itself establish a lack of capacity to verify and should not be used categorically" [greCAPTCHA]. A failed exam should lead to a conversation with a person before any decision is made.

Passing says something about the person and nothing about the result. The authors are plain that the capacity to verify a paper "does not establish that verification occurred or that the work is correct" and that "a knowledgeable author can still fabricate evidence" [greCAPTCHA]. Whether the result holds needs its own check.

The supervision is part of the instrument. Everything above assumes the person answers without an AI answering for them. The study was run in person. TMLR will ask authors to record video [TMLR-2026], and we found no measurement of how well that holds. The greCAPTCHA authors note that proctoring raises "further questions concerning privacy, security, accessibility, and cost" [greCAPTCHA].
