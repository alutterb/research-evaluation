# Instructions for sorting review points

You are sorting the points that a reviewer filed against a piece of research writing. You are not asked whether the reviewer was right.

## What the reviews look like

Each review file is named `<chunk>-round<k>.md`. It ends with three sections: `## Wrong`, `## Needs a qualification` and `## Wants more`. Each section holds numbered points, or the word "None." Each point starts with a title in bold.

The writing under review cites three kinds of checked thing.

- Theorems proved in Lean 4. Their names are in code type.
- Sources, cited by a key in square brackets. The passages quoted from them are held in a ledger, and a script compares each passage with a saved copy of the source.
- Numbers computed by a notebook.

## What to do

For every numbered point under `## Wrong` and under `## Needs a qualification`, in every review file you are given, choose exactly one kind. Leave out the points under `## Wants more`.

- **A, at the edge of a check.** A sentence says more than, or something other than, the theorem, source or computed number it cites.
- **B, inside a check.** A proof that Lean accepted, a quotation that the quote checker passed or a number the notebook computed is itself wrong.
- **C, unchecked reasoning.** A step with no theorem, source or number behind it does not follow, or something the argument needs is missing.
- **D, other.** Wording, structure or process.

If a point raises more than one matter, sort it by the first one it raises, and say so in the reason.

Read the review files only. Do not open the chunks, the Lean files, the sources or any other file to decide whether the reviewer was right.

## What to write

One CSV file with a header row and these columns: `review` (the file name), `section` (`Wrong` or `Needs a qualification`), `point` (its number), `title` (the bold title, copied exactly), `kind` (A, B, C or D) and `reason` (one short sentence).

## A second table, if you are given one

You may also be given a table of directions that the author of the project gave to the models. For each row choose exactly one kind.

- **question.** It says what the work should find out, or what problem it should address.
- **bar.** It says who or what checks the work, by what test, what counts as passing, what happens when the work fails, or who can audit it.
- **use.** It says what the work is for, who should be able to read it, or how it is shown or structured.
- **correction.** It says that a particular theorem, number, quotation or finding in the work is wrong.

Write a second CSV file with the columns of the table you were given and two more: `kind` and `reason` (one short sentence).
