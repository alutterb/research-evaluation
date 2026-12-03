"""Apply the changes made to the write-up after its sections were put together.

Usage, from the repo root:
  python3 loop/assemble.py | python3 loop/paper_edits.py > paper.md

Each edit is a pair (old, new), and the old text must occur exactly once. A passed section stays in
chunks/ exactly as it was reviewed, so the points its last review left open are made here. The note
above each group names the review they come from. The rest are joins between sections that were
written and reviewed apart.
"""
import re
import sys

EDITS = [
    # A line under the title that says who wrote this.
    (
        "\n\n## Abstract\n\n",
        "\n\n*Written by an AI model and reviewed by a second AI model, on a question set by the white paper's author. [How this was made](#how-this-was-made) gives the details.*\n\n## Abstract\n\n",
    ),

    # Abstract and introduction. From reviews/08-frame-round1.md.
    (
        "Two small models carry the argument, and every statement in them is proved in Lean 4.",
        "Two small models carry the argument, and every statement in them is proved in Lean 4, a proof assistant, which is software that checks each step of a proof.",
    ),
    (
        "We propose that every result carry three records: a claim that was checked,",
        "We propose that every result carry up to three records: a claim that was checked,",
    ),
    (
        "31 researchers were each examined for 15 minutes on a paper of their own and for 15 minutes on an unfamiliar one, and an own-paper score beat an unfamiliar-paper score in 90% of pairings [greCAPTCHA], [Hanley-McNeil].",
        "31 researchers were each examined for 15 minutes on a paper of their own and for 15 minutes on an unfamiliar one. Across all pairings of an own-paper score with an unfamiliar-paper score, the own-paper score was the higher one in 90%, counting a tie as half [greCAPTCHA], [Hanley-McNeil].",
    ),
    (
        "Supervised exams keep a degree from being faked, and they do nothing if employers come to pay less for what graduates know.",
        "Supervised exams protect a degree against faking, and they do nothing if employers come to pay less for what graduates know.",
    ),
    (
        "Asking for more papers does little, because each one is now cheap for everybody.",
        "Where AI can produce a paper, asking for more papers does not help. Each added one costs an imitator no more than it costs an expert, and it adds work for the people who judge them.",
    ),
    (
        "Submissions to arXiv in October 2026 were 2.40 times those of October 2022 [arXiv-stats].",
        "Submissions to arXiv, a public archive where researchers post their papers, were 2.40 times as many in October 2026 as in October 2022 [arXiv-stats].",
    ),
    (
        "A dated forecast with a probability, scored against someone else's forecast when the date comes |",
        "A dated forecast with a probability, scored against another forecast, from peers or an AI, when the date comes |",
    ),
    (
        "We found no measurement of two numbers it depends on, and the strongest objection is that AI will take over the human steps as well.",
        "We found no measurement of two numbers it depends on, the share f and the rate at which unprepared people pass the exam, and the strongest objection is that AI will take over the human steps as well.",
    ),

    # Section 1. arXiv is now introduced in the introduction, so it is not introduced twice.
    (
        "arXiv is a public archive where researchers post their papers, and it publishes its count of new submissions for every month [arXiv-stats].",
        "arXiv publishes its count of new submissions for every month [arXiv-stats].",
    ),
    # Section 1. From reviews/01-signal-round2.md: a thin gap between faking and genuine work.
    (
        "It raises the cost by the same factor for a person who has the skill, and Spence's condition is that a signal tells two groups apart only when it costs the less able group more. More papers also mean more reading for the people who judge them.",
        "It raises the cost by the same factor for a person who has the skill, and Spence's condition is that a signal tells two groups apart only when it costs the less able group more. If a paper still costs an imitator a little more than it costs a person with the skill, asking for enough papers can keep imitators out, at a price. Say faking a paper costs 10 and writing one with the skill costs 9. Keeping every imitator out takes a count high enough that faking costs at least the whole prize, and any such count makes a skilled author spend at least nine tenths of the prize (`deterring_count_costs_skilled`). More papers also mean more reading for the people who judge them.",
    ),

    # Section 2. From reviews/02-instruments-round2.md: the row on three works, and the source for
    # reading the AUC as a share of pairings.
    (
        "Only the last three rows ask the person a question they cannot prepare a script for.",
        "Only the last three rows can ask the person a question they cannot prepare a script for. The row on three works does so only if the depth check is done by live questioning, and the working group's proposal leaves the method open.",
    ),
    (
        "The own-paper score was the higher one in 90% of those pairings, counting a tie as half, and a test that told nothing would give 50%.",
        "The own-paper score was the higher one in 90% of those pairings, counting a tie as half, and a test that told nothing would give 50% [Hanley-McNeil].",
    ),

    # Section 3. From reviews/03-attention-round1.md.
    (
        "Interviewing the authors of 10 papers by hand took \"25-30 hours of effort\", which is two and a half to three hours a paper [TMLR-2026].",
        "By the journal's later account, interviewing the authors of 10 papers by hand took \"25-30 hours of effort\", which is two and a half to three hours a paper [TMLR-2026]. The editor's own count, given in section 1, was 20 to 25 hours for 8 papers [TMLR-interviews].",
    ),
    (
        "published that year in 20 journals [LLM-review].",
        "published that year in 20 journals of general science, life science and clinical medicine [LLM-review].",
    ),
    (
        "Across 41.3 million papers, scientists who used AI tools published 3.02 times as many papers as those who did not, while the range of topics studied shrank by 4.63% and scientists engaged with each other's work 22% less [Hao]. Each person produced more and the field as a whole explored less.",
        "Across 41.3 million papers in the natural sciences, scientists who used AI tools published 3.02 times as many papers as those who did not, while the range of topics studied shrank by 4.63% and scientists engaged with each other's work 22% less [Hao]. On average the scientists who used AI tools produced more, and the field as a whole explored less.",
    ),
    (
        "At one wage for both kinds of work, the human steps were the share f = h / (g + h).",
        "Take one wage for both kinds of work, unchanged by AI, and human time and computing as the only costs. The human steps were then the share f = h / (g + h).",
    ),
    (
        "So with a fixed budget and a fixed amount of human time per usable result, the only money that leaves human hands is the compute bill,",
        "So with a fixed budget, an unchanged wage and a fixed amount of human time per usable result, the only money that leaves human hands is the compute bill,",
    ),
    (
        "The ratio of the two is the growth in results times f (`humanHours_ratio`). Human hours are kept exactly when the number of usable results grows by at least 1/f (`humanHours_kept_iff`). This is a statement about hours. It does not assume that the budget is fixed.",
        "The ratio of the two is the ratio of new results to old, times f (`humanHours_ratio`). Human hours are kept exactly when the number of usable results grows by a factor of at least 1/f (`humanHours_kept_iff`). This is a statement about hours. It does not assume that the budget is fixed. The two levers named above both shorten the human time per usable result, and if that time falls below h, the growth needed to keep the hours is larger than 1/f (`humanHours_kept_iff_shortened`, `shortened_steps_raise_threshold`).",
    ),
    (
        "A funder that keeps its budget, with compute nearly free, buys close to four times the results, and the hours of human work stay close to where they were.",
        "A funder that keeps its budget, at the same wage and with compute nearly free, buys close to four times the results, and the hours of human work stay close to where they were.",
    ),
    (
        "Real projects trade one kind of work for another, and h can itself fall, which is the second lever above.",
        "Real projects trade one kind of work for another, and h can itself fall. Both levers above lower it, and the growth in results needed to keep the hours then rises above 1/f.",
    ),
    (
        "such as a faster program or a stronger material, people can use it without understanding it,",
        "such as a program that runs faster, people can use it without understanding it,",
    ),
    # Section 3. The study of AI reviewers was read in full while section 7 was revised, and it
    # cites a study that points the other way (responses/07-limits-round1.md). Section 7 was
    # reviewed with that evidence in it. From reviews/07-limits-round2.md: carry it back here.
    (
        "**AI does not yet do the checking.** One could hope",
        "**AI does not yet do the checking alone.** One could hope",
    ),
    (
        "are not yet a stand-in for the person who decides what to trust. This is one study of one year's models. It does not say the gap will last.",
        "are not yet a stand-in for the person who decides what to trust. This is one study of one year's models. They were not the largest or most expensive available, and no expert assessed the reviews themselves [LLM-review]. A second study points the other way. When 45 scientists rated the criticisms in human and AI reviews of 82 papers, one AI reviewer came out ahead of each paper's top-rated human reviewer on a combined measure, and the authors still place AI reviewers \"as complements to, not substitutes for, human reviewers\" [Kim]. Section 7 gives both studies in more detail.",
    ),
    (
        "The evidence that AI cannot yet do the checking is a snapshot.",
        "The evidence that AI cannot yet do the checking alone is a snapshot, and it is mixed.",
    ),

    # Section 4. The gap between a theorem and the sentence that cites it showed up once more after
    # this section had passed.
    (
        "The same happened in section 1 and again in section 2 (`reviews/01-signal-round1.md`, `reviews/02-instruments-round1.md`).",
        "The same happened in section 1 and again in section 2 (`reviews/01-signal-round1.md`, `reviews/02-instruments-round1.md`). In section 6 a theorem was added that did not say what the sentence citing it claimed, and the reviewer caught that too (`reviews/06-funders-round2.md`).",
    ),

    # Section 4. Section 7 found a way to game a baseline that comes from an AI. Point to it here,
    # where the conditions on the baseline are listed.
    (
        "Where the bettor can move the outcome, the score pays for moving it as well as for foreseeing it.",
        "Where the bettor can move the outcome, the score pays for moving it as well as for foreseeing it. A baseline that comes from an AI needs one more safeguard. The bettor must not be the one who chooses the questions and puts them to the model, for the reason section 7 gives.",
    ),

    # Section 5. From reviews/05-conduct-round2.md: why the quick test matters.
    (
        "And a wrong turn does not show up in a quick test. Where being right early can also be put on record as a bet, that judgment can earn the third receipt.",
        "And a wrong turn does not show up in a quick test. With a quick test, trial and error by machine can stand in for an expert's judgment, much as section 3 found that a result with a cheap test can be used without being understood. Where being right early can also be put on record as a bet, the expert's judgment can earn the third receipt.",
    ),

    # Section 7. From reviews/07-limits-round2.md: whose pass rate β is. And section 3 now says
    # "alone" itself, so this sentence no longer corrects it.
    (
        "The share who get through without understanding is β.",
        "Among the people who did not learn the paper, the share who still get through is β.",
    ),
    (
        "On this evidence, section 3's statement that AI does not yet do the checking is safer as a statement that it does not yet do it alone. We cannot say how long that holds.",
        "On this evidence the most section 3 can say is that AI does not yet do the checking alone. We cannot say how long that holds.",
    ),

    # The four questions, the conclusion and the note on method. From reviews/08-frame-round1.md.
    (
        "Both can be put on record, understanding by a supervised exam and vision by scored bets, and anyone who earns the records has earned the standing",
        "Both can be put on record, understanding by a supervised exam and the measurable part of vision by scored bets, and anyone who earns the records has earned the standing",
    ),
    (
        "Two AI companies have already committed funding and resources to help mathematicians absorb machine-made results. For results with no quick test,",
        "Two AI companies have already committed funding and resources to help mathematicians absorb machine-made results [OpenAI-math], [Simons-15M]. For results with no quick test,",
    ),
    (
        "A field that did this would know what share of its checked results anybody understands. As far as we know, no field counts that today.",
        "A field that did this would know what share of its checked results at least one person has passed an exam on. As far as we know, no field counts that today.",
    ),
    (
        "Every draft that went to review, every review and every response to a review is in the repository, including the rounds that did not pass.",
        "The write-up is those sections as they passed, put together by `loop/assemble.py`, with the changes their reviews left for this stage listed one by one in `loop/paper_edits.py`. It was then reviewed in the same way. Every review and every response to a review is a file in the repository, including the rounds that did not pass, and every draft that went to review is in its history.",
    ),
    (
        "Each source is in `sources/ledger.md` with its link and the exact words relied on, and `loop/check_quotes.py` compares those words with copies of the sources saved when they were read. The copies are not in the repository, because most are under copyright.",
        "Each source is in `sources/ledger.md` with its link and the exact words relied on. `loop/check_quotes.py` looks for each quoted passage of 25 characters or more in the ledger in copies of the sources saved when they were read. It reported five misses, which were checked by eye. The copies are not in the repository, because most are under copyright. The script does not compare the write-up with the ledger. The AI reviewer did that.",
    ),
    (
        """Checked     The mathematics, by Lean. The quotations, by a script.
            The match between each theorem and the prose, and the
            reasoning, by an AI reviewer, which section 3 says is
            not yet a stand-in for a person.""",
        """Checked     The mathematics, by Lean. The ledger's longer quotations,
            by a script, against saved copies of the sources. The
            match between each theorem and the prose, the match
            between the prose and the ledger, and the reasoning, by
            an AI reviewer, which sections 3 and 7 say is not yet a
            stand-in for a person.""",
    ),
]

text = sys.stdin.read()
for old, new in EDITS:
    count = text.count(old)
    if count != 1:
        sys.exit(f"expected one match, found {count}: {old[:70]}")
    text = text.replace(old, new)

# An edit may cite a source. Its key has to be in the reference list that assemble.py built.
body, _, references = text.partition("\n## References\n")
listed = set(re.findall(r"\*\*\[([^\]]+)\]\*\*", references))
missing = sorted(set(re.findall(r"\[([A-Za-z][A-Za-z0-9-]*)\]", body)) - listed)
if missing:
    sys.exit(f"cited but not in the reference list: {missing}")

sys.stdout.write(text)
