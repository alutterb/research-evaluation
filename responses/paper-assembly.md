# How `paper.md` was put together

`paper.md` is the eight passed sections in one file. It goes to review as one chunk, under the same rule as the sections.

## What was done

`loop/assemble.py` puts the parts in order. The title, abstract and introduction come from section 8. Sections 1 to 7 follow, with their headings moved down one level. Then come section 8's answers to the four questions, its conclusion and its note on method, and a reference list taken from the first line of each ledger entry the text cites. That script changes no wording.

`loop/paper_edits.py` then makes 36 changes of wording. Each is a pair of old and new text in that file, with a note on where it comes from. Nothing else differs between the sections in `chunks/` and `paper.md`.

## Points the section reviews left open

A passed section stays in `chunks/` exactly as it was reviewed. What its last review still asked for is done here.

- **Section 1** (`reviews/01-signal-round2.md`). The case where faking a paper still costs a little more than writing one with the skill. Asking for enough papers can then keep imitators out, and a skilled author pays nearly the whole prize for it. This comes with a new theorem, described below.
- **Section 2** (`reviews/02-instruments-round2.md`). The row on judging a candidate on three works asks a question the candidate cannot script only if the depth check is done by live questioning. [Hanley-McNeil] is cited where the AUC is read as a share of pairings.
- **Section 3** (`reviews/03-attention-round1.md`). The wage is unchanged by AI, and human time and computing are the only costs, wherever the budget result is stated. The study in [Hao] covers the natural sciences and its result is an average. Both levers lower the human time per result, and that raises the growth needed to keep the hours. The 20 journals in [LLM-review] are named by field. The two accounts of the hours spent on author interviews are both given. "A stronger material" is dropped as an example of a result with a cheap test.
- **Section 5** (`reviews/05-conduct-round2.md`). Why a quick test matters when choosing where an expert's time still pays.
- **Section 7** (`reviews/07-limits-round2.md`). β in the first measurement is the pass rate among the people who did not learn the paper. Section 3 now carries the evidence on AI reviewers that section 7 was reviewed with: its heading says AI does not yet do the checking alone, and it cites [Kim] next to [LLM-review].
- **Section 8** (`reviews/08-frame-round1.md`). All six qualifications and all three requests listed in `responses/08-frame-round1.md`.

Sections 4 and 6 passed with nothing left open.

## Joins between sections

- A line under the title says that an AI model wrote the write-up and a second one reviewed it.
- arXiv is introduced once, in the introduction, and no longer a second time in section 1.
- Section 4 lists the cases where a reviewer found a sentence that claimed more than its theorem. The case from section 6 is added, since it happened after section 4 passed.
- Section 4 lists the conditions on a baseline forecast. It now points to section 7 for the one that section 7 found: a bettor must not be the one who puts the questions to an AI baseline.
- Section 7 no longer corrects section 3 on AI reviewers, since section 3 now says the same thing.
- The note on method says how the write-up was put together.

## One new theorem

`deterring_count_costs_skilled` in `lean/ResearchEvaluation/Signal.lean`. A paper costs an imitator cf and a person with the skill cs. If the number n of papers asked for makes faking cost at least the prize (V ≤ n · cf), then a person with the skill spends at least V · (cs / cf) on them. Section 1 uses it with cf = 10 and cs = 9, which gives nine tenths of the prize.

`lean/Audit.lean` lists it. The build now checks 100 declarations, up from 92. Eight are new: the theorem, and seven helper lemmas that Lean's `field_simp` tactic generates while proving it.

## What was not done

No section was cut or moved. No source was added. Apart from the example with 10 and 9, no number appears in `paper.md` that is not in a passed section.
