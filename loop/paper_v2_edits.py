"""Apply the changes made to the second write-up after its sections were put together.

Usage, from the repo root:
  python3 loop/assemble_v2.py | python3 loop/paper_v2_edits.py > paper-v2.md

Each edit is a pair (old, new), and the old text must occur exactly once. A passed section stays
in chunks/ exactly as it was reviewed. The sections were written in one order and are read here in
another, so most edits repair a pointer such as "the last section". The rest are points that a
passing review left open, and the note above each names the review it comes from.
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
    (
        "and this time they are given to the reviewer with this section.",
        "and this time the reviewer was given them.",
    ),
    (
        "in the 24 rounds before this section, sorted into four kinds.",
        "in the 24 rounds before this part was written, sorted into four kinds.",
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
        "The explanations of what the two accounts explain are readings of sources",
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
