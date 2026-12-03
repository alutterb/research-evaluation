# research-evaluation

An auto research loop on one question:

> How should research be conducted in the new age of AI to maximize human prestige and economic viability?

The starting point is the white paper "Erosion of Academic Prestige", copied as text in `input/white-paper.md`.
It argues that AI-generated manuscripts no longer show that a person understood the work, and that human understanding and vision are what remain. It asks which new kinds of research AI makes possible.

## Two passes

The loop has run twice.

The first pass produced `paper.md`, which passed review on 3 December 2026. Its central problem was that a paper no longer shows that its author understood the work.

The author then redirected the loop (`input/author-direction-2026-12-03.md`). Faking is not necessarily the issue. Grant that, with proper guardrails in place, a model's results can be taken as true. Then ask how people fit in, and what a result is worth on its own when it may be useful whether or not anyone understood it. The second pass takes up both questions, with the claims stated first. Its files have names that start with `v2-`. Nothing from the first pass was changed or removed.

## How the loop works

- A researcher model (Fable 5.2, max effort) works one chunk at a time.
- A reviewer model (Gemini 4 Neon, xhigh effort), run as a separate process, reads each chunk. It gives feedback and a score from 0 to 100.
- A score of 90 or higher passes the chunk and the loop moves on. A lower score sends the chunk back for revision. After 5 revisions that still score below 90, the loop pauses for the author.
- When every section had passed, the sections were put together into `paper.md`, which went through the same review.
- From section 4 on, the chunk, the Lean build log and the context files are put into the reviewer's message. Before that the reviewer was given their paths and opened each one itself, which cost several times as much. Its instructions, its tools and the scoring are the same.
- A reviewer run that ends without a score is not a review round. It is run again on the same text. Twice the reviewer used its whole output allowance on thinking and wrote nothing, and `responses/01-signal-round1.md` says why. Three times the reviewer's provider refused the request for section 4 before the reviewer saw it.
- The reviewer should not be nitpicky. Any math must be checked in Lean. Every result should be easy for a person to follow, written to build human understanding.

## Where things are

| Path | What it holds |
|---|---|
| `paper.md` | The first write-up in one file. |
| `input/` | What the author supplied: the white paper, and the direction that started the second pass. |
| `chunks/` | The write-up, one section per file, each as it passed review. `00-plan.md` is the plan of the first pass and `v2-00-plan.md` the plan of the second. |
| `reviews/` | Every review, including the rounds that did not pass. `<chunk>-round<k>.md` is the reviewer's raw output and ends with its `SCORE:` line. It is written once and never edited. `<chunk>-round<k>-lake-build.txt` is the Lean build log for that round. `branch-review-2026-12-03.md` is a record of one automated review of the whole branch. |
| `responses/` | What the researcher changed after a review that did not pass, and what it declined to change. After a review that passed, a note on any qualification it left and where that is dealt with. |
| `sources/ledger.md` | Every source cited, with its link and the exact words the write-up relies on. |
| `lean/` | The math, as a Lean 4 project. `lean/Audit.lean` fails the build if a proof is unfinished or an axiom was added. |
| `analysis/` | The notebook that computes the numbers and draws the figures (`figures.ipynb`, saved with its outputs), the data it reads and the figures it writes. |
| `loop/` | The reviewer's instructions (`reviewer-prompt.md`), its read-only tool setup (`reviewer-opencode.json`), the script that runs one review (`review.sh`), a helper it uses to print the notebook as text (`notebook_text.py`) and the script that checks the ledger's quotations (`check_quotes.py`). Also the two scripts that build `paper.md`: `assemble.py` puts the sections in order, and `paper_edits.py` holds every change of wording made after that. |
| `milestones.json` | One entry for each section that has passed, one for each whole write-up, and one for the author's redirect. |

## Checking it yourself

The math: install [elan](https://github.com/leanprover/elan), then run `lake exe cache get` and `lake build` inside `lean/`. The build prints the axioms each theorem depends on.

The quotations: save each source in `sources/ledger.md` as a `.txt` file in one folder, then run `python3 loop/check_quotes.py sources/ledger.md <that folder>`. It lists every quoted passage in the ledger that it cannot find in the saved texts. The saved texts are not in this repository because most are under copyright. With the researcher's copies it reports five misses, which were checked by eye: four titles of works, and one sentence that a link interrupts in the saved page.

The write-up: from the repo root, `python3 loop/assemble.py | python3 loop/paper_edits.py` prints `paper.md` again from the sections in `chunks/`. Every difference in wording between the sections and `paper.md` is a pair of old and new text in `loop/paper_edits.py`.

A review: from the repo root, `loop/review.sh chunks/<chunk>.md <round> [context files]` sends one chunk to the reviewer, with the Lean build log and the context files, and writes the review. It needs [OpenCode](https://opencode.ai) with an OpenRouter key.
