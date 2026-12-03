"""Apply the changes made to the second write-up after its sections were put together.

Usage, from the repo root:
  python3 loop/assemble_v2.py | python3 loop/paper_v2_edits.py > paper-v2.md

Each edit is a pair (old, new), and the old text must occur exactly once. A passed section stays
in chunks/ exactly as it was reviewed. The sections were written in one order and are read here in
another, so most edits repair a pointer such as "the last section". Some are points that a
passing review left open, and the note above each names the review it comes from. The rest cut a
statement down to what the record supports, or remove a repeat.
"""
import re
import sys

EDITS = [
    # ----- The finding: the opening of the part on the two accounts -----
    # The premise is now stated in the abstract and the claims, not in a section before this one.
    (
        "Under the premise of the last section that stops.",
        "Once a model's results can be trusted, that stops.",
    ),
    # This part now holds the evidence for all five claims.
    (
        "This section gives the evidence for three of the write-up's claims. Claim 1 is that the two should be kept apart. Claim 4 is that the person's account can be kept in records that are slow to build. Claim 5 says what people's total pay is made of and when it cannot rise. The theorems named here are in `Direction.lean`, `Trust.lean` and `Demand.lean`, in `lean/ResearchEvaluation/`. Figure numbers are those of the assembled write-up.",
        "This part gives the evidence for the five claims in order, starting with the first, that the two should be kept apart. The theorems named in it are in `Trust.lean`, `Direction.lean` and `Demand.lean`, in `lean/ResearchEvaluation/`.",
    ),

    # ----- Pointers that ran back to the section on trust, which now comes later -----
    # From reviews/v2-02-accounts-round2.md, "Wants more" 1.
    (
        "which is the case of k near zero in the last section.",
        "which is the case of k near zero under claim 3, below.",
    ),
    (
        "The first two give the chance that the result is wrong, as in the last section.",
        "The first two give the chance that the result is wrong, as the part on claim 2 sets out below.",
    ),
    (
        "the first write-up, the plan of the second pass or the section on trust.",
        "the first write-up, the plan of the second pass or the section on trust (`chunks/v2-01-trust.md`).",
    ),
    (
        "and not the plan or this section (`analysis/data/v2_sorter_run.md`).",
        "and not the plan or this text (`analysis/data/v2_sorter_run.md`).",
    ),
    (
        "which by the second record of the last section makes it a weak check on the writer.",
        "which makes it a weak check on the writer, since a result is trusted only when its check does not share the producer's mistakes.",
    ),
    (
        "The last section priced it.",
        "Claim 3 prices it, and the part on that claim below gives the details.",
    ),
    (
        "which is the number of the last two sections.",
        "which is the number of claim 2.",
    ),
    (
        "The arithmetic of the last section applies to the signer.",
        "The arithmetic of a clean audit applies to the signer.",
    ),

    # ----- Pointers inside the part on trust -----
    # The four records that make a result trusted are now listed in Methods, after this part.
    (
        "The second record enters through m.",
        "A result is trusted only when its check does not share the producer's mistakes, and that condition enters through m.",
    ),
    (
        "Its advice is the subject of the next part of this section:",
        "Its advice is the subject of the part on price, below:",
    ),
    (
        "Choosing it is left to a person, and the next section takes that up.",
        "Choosing it is left to a person. It is what a signature says.",
    ),
    (
        "The fourth record, the scope, is there to keep the two apart.",
        "A trusted result's record states its scope, which statement was checked and on what kind of case, to keep the two apart.",
    ),
    (
        "This project ran into the gap while this section was being planned.",
        "This project ran into the gap while the second pass was being planned.",
    ),
    (
        "by the standard of this section that makes it a reviewed result and not a trusted one.",
        "by the standard of claim 2 that makes it a reviewed result and not a trusted one.",
    ),
    # The part that follows the signature's price is now the one on where the two accounts disagree.
    (
        "The next section takes that up.",
        "The part on where the two accounts disagree takes that up.",
    ),

    # ----- Left open by reviews/v2-01-trust-round2.md, "Needs a qualification" 1 -----
    (
        "So does a check that misses only a tenth of the wrong results, on a producer that is wrong 10 times in 109 (`same_share_from_different_checks`).",
        "So does a check that misses only a tenth of the wrong results and passes every right one, on a producer that is wrong 10 times in 109 (`same_share_from_different_checks`).",
    ),
    # A pronoun for a source's author is replaced by the name.
    (
        "Of the second he writes:",
        "Of the second Pollack writes:",
    ),

    # ----- Methods: the opening of the section on trust, cut down to what Methods needs -----
    (
        " This section gives the definitions that the rest of the write-up uses, and the evidence for two of its claims. Claim 2 is that \"trusted\" is a number with a price. Claim 3 is that a person's own check of a trusted result is worth its cost only above a line. The theorems named here are in `lean/ResearchEvaluation/Trust.lean`. Figure numbers are those of the assembled write-up.",
        " This part says what the write-up takes that to mean.",
    ),

    # ----- Attempts to break it: the opening of the section on tests, without its outline -----
    (
        " This section says what each test was and what it found, then where the claims stop holding, then what the two accounts explain and what they retire. Figure numbers are those of the assembled write-up.",
        "",
    ),
    # The section on tests counted the review rounds that existed when it was written.
    (
        "The build passed in all 24 rounds before this section, 18 in the first pass and 6 in the second.",
        "The build passed in all 24 rounds before this part was written, 18 in the first pass and 6 in the second.",
    ),
    (
        "and the second had taken 6 before this section.",
        "and the second had taken 6 before this part was written.",
    ),
    # Two more sections passed after that sentence was written, and their summaries were reviewed too.
    (
        "The summaries of the second pass are entries 11 to 14 of `milestones.json`, and this time they are given to the reviewer with this section.",
        "The summaries written for the second pass before this write-up was put together are entries 11 to 16 of `milestones.json`, and this time the reviewer was given them.",
    ),
    # The four kinds are now defined in the part on predictions, which comes first, so the
    # definitions are not given a second time here.
    (
        "in the 24 rounds before this section, sorted into four kinds. A point of kind A is at the edge of a check: a sentence says more than, or something other than, the theorem, source or number it cites. Kind B is inside a check: a proof that Lean accepted, a quotation that the script passed or a number the notebook computed is itself wrong. Kind C is reasoning with no check behind it, and kind D is wording, structure or process. The sorting was done by separate runs of the writing model that were given these four definitions and the reviews",
        "in the 24 rounds before this part was written, sorted into the four kinds defined in the part on predictions: at the edge of a check (A), inside a check (B), reasoning with no check behind it (C), and wording, structure or process (D). The sorting was done by separate runs of the writing model that were given the four definitions and the reviews",
    ),
    (
        "in each of the 24 review rounds before this section, by kind, as first sorted.",
        "in each of the 24 review rounds before this part was written, by kind, as first sorted.",
    ),
    (
        "in its 6 rounds before this section.",
        "in its 6 rounds before this part was written.",
    ),

    # ----- What the finding does not show: the two sections' lists of limits, one after the other -----
    # The second list opened with "The rule", which had the rule of claim 3 just before it.
    (
        "The rule counts expected cost and nothing else.",
        "The rule of claim 3 counts expected cost and nothing else.",
    ),
    # A statement about everyone is cut down to what was looked for, as the table of claims has it.
    (
        "Nobody has measured p, k or s for research results. Figure 2 gives",
        "We found no measurement of p, k or s for research results. Figure 2 gives",
    ),
    # "The last part" was the last part of the section on tests.
    (
        "The explanations in the last part are readings of sources",
        "The explanations under \"What the two accounts explain\" are readings of sources",
    ),

    # Two more statements about everyone, cut down to what we know of.
    (
        "Outside formal libraries the list of uses does not exist.",
        "Outside formal libraries we know of no list of uses.",
    ),
    (
        "and outside formal libraries no such list exists.",
        "and outside formal libraries we know of no such list.",
    ),

    # ----- Changes made when the whole text was read through in its new order -----
    # The record says that the author read the first write-up's three receipts, and no more than
    # that. reviews/v2-03-tests-round1.md, "Wrong" 2, made the section on tests say so. This
    # sentence, from the section on the two accounts, is brought into line with it.
    (
        "The author named this case after reading the first write-up:",
        "The author named this case after reading the first write-up's three receipts:",
    ),
    # "This section" was the section on the two accounts.
    (
        "The three theorems added for this section came after the count.",
        "The three theorems added later, for the section on the two accounts (`chunks/v2-02-accounts.md`), came after the count.",
    ),
    # One more statement about everyone, cut down to what was looked for.
    (
        "Nobody has measured where people catch the most.",
        "We found no measurement of where people catch the most.",
    ),
    # "The structure" had been introduced in the plan, which is not part of the write-up.
    (
        "The structure asks for predictions made before the results,",
        "The claim-first structure that the author asked for calls for predictions made before the results,",
    ),
    # "This frame" was the unit the row was written in.
    (
        "the first attempt to review this frame, for lack of credit,",
        "the first attempt to review the unit that holds this write-up's opening and closing parts (`chunks/v2-04-frame.md`), for lack of credit,",
    ),
    # The write-up carries one title. The three options and the marker that asks the author to
    # choose are in the frame, so the marker is repeated here beside the other one for the author.
    (
        "Until then, by the write-up's own claim 1, every result in it is unsigned.]`",
        "Until then, by the write-up's own claim 1, every result in it is unsigned.]` The title is the first of three options offered to the author in `chunks/v2-04-frame.md`. `[AUTHOR NEEDED: the author's choice among the three, or a title of the author's own. The choice changes no claim.]`",
    ),
]

text = sys.stdin.read()
for old, new in EDITS:
    count = text.count(old)
    if count != 1:
        sys.exit(f"expected one match, found {count}: {old[:70]}")
    text = text.replace(old, new)

# An edit may cite a source. Its key has to be in the reference list that assemble_v2.py built.
body, _, references = text.partition("\n## References\n")
listed = set(re.findall(r"\*\*\[([^\]]+)\]\*\*", references))
missing = sorted(set(re.findall(r"\[([A-Za-z][A-Za-z0-9-]*)\]", body)) - listed)
if missing:
    sys.exit(f"cited but not in the reference list: {missing}")

sys.stdout.write(text)
