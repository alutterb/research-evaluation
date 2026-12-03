# How `paper-v2.md` was put together

`paper-v2.md` is the four passed units of the second pass in one file: the sections on trust, on the two accounts and on tests, and the frame. It goes to review as one chunk, under the same rule as the units. The plan (`chunks/v2-00-plan.md`) is not part of it.

## What was done

`loop/assemble_v2.py` cuts each unit at its headings and puts the pieces in the order of the claim-first structure the author asked for, which has twelve parts and a Methods part after the fourth. The plan has the table. The script changes no wording.

| Part of the write-up | Where it comes from |
|---|---|
| Title, the line under it, abstract, claims and the list of words | The frame (`chunks/v2-04-frame.md`) |
| The finding | The section on the two accounts (`chunks/v2-02-accounts.md`). The three parts of the section on trust that carry claims 2 and 3 are placed after "Where the two accounts disagree" |
| What the finding does not show | The limits of the section on the two accounts, then those of the section on trust |
| Methods | The opening of the section on trust (`chunks/v2-01-trust.md`) and its part on the guardrails |
| Predictions registered in advance | The frame |
| Attempts to break it, where it fails, what this explains and retires | The section on tests (`chunks/v2-03-tests.md`) |
| Decision log, standing prediction, accountability, reproduction | The frame |
| References | The first line of each ledger entry that the text cites |

`loop/paper_v2_edits.py` then makes 38 changes of wording. Each is a pair of old and new text in that file, with a note on where it comes from. Nothing else differs between the units in `chunks/` and `paper-v2.md`.

## Points the unit reviews left open

A passed unit stays in `chunks/` exactly as it was reviewed. What its last review still asked for is done here.

- **Trust** (`reviews/v2-01-trust-round2.md`, "Needs a qualification" 1). The example of two checks that leave the same share of wrong results now says that the second check passes every right result, as `same_share_from_different_checks` assumes.
- **The two accounts** (`reviews/v2-02-accounts-round2.md`, "Wants more" 1). The section pointed back to "the last section", meaning the one on trust, which now comes after it. Each pointer now names the claim or the part it meant, so that k and the guardrails are in view where they are used.
- **Tests** (`reviews/v2-03-tests-round2.md`). Its one optional point was about entry 13 of `milestones.json`, and it was done when the section passed.
- **The frame** (`reviews/v2-04-frame-round2.md`). Nothing was left open.

## Joins between the units

- Pointers such as "the last section", "this section", "the next part" and "this frame" are replaced by the name of the claim, part or file they meant.
- The openings of the sections on trust, on the two accounts and on tests each ended with an outline of the section. The outlines are cut or reworded, since the write-up has its own order. The frame's opening paragraph, which described the frame as a unit, is left out.
- The section on tests counted the review rounds that existed when it was written. Its counts now say "before this part was written": 24 rounds, 6 of them in the second pass. Figure 4 still shows those 24 rounds, and the notebook is unchanged. The rounds on the section on tests are in part 7 of the notebook. The rounds on the frame and on this write-up are not sorted by kind anywhere.
- The four kinds of reviewer's point were defined in the frame and again, in the same words, in the section on tests. They are now defined once, in the part on predictions, which comes first.
- The sentence about the milestone summaries now names entries 11 to 16 of `milestones.json`, the ones written before the write-up was put together. Entry 15 was written when the section on tests passed and was given to the reviewer with the frame. Entry 16 was written when the frame passed and is given with this write-up.
- Four sentences that said nobody had measured or kept something now say that we found or know of none: the measurement of p, k and s, the measurement of where people catch the most, and the list of uses, which was mentioned twice. The table of claims already used those words.
- One sentence in the section on the two accounts said that the author named the result in a vacuum "after reading the first write-up". The record says that the author had read its three receipts, and the section on tests says so since its first review. The sentence now says the same.
- The write-up carries the first of the frame's three titles. The other two are left out, and the marker that asks the author to choose is repeated in the part on accountability, beside the other marker for the author.
- A pronoun for a source's author is replaced by the name.

## What was not done

No source, theorem, figure or analysis was added, and the Lean project and the notebook are as the frame's review saw them. The only number in `paper-v2.md` that is in no passed unit is the 16 in "entries 11 to 16". Nothing was cut from a passed unit except the outlines, the repeated definitions, the frame's opening paragraph and the two unused titles.
