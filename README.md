# research-evaluation

An auto research loop on one question:

> How should research be conducted in the new age of AI to maximize human prestige and economic viability?

The starting point is the white paper "Erosion of Academic Prestige", copied as text in `input/white-paper.md`.
It argues that AI-generated manuscripts no longer show that a person understood the work, and that human understanding and vision are what remain. It asks which new kinds of research AI makes possible.

## How the loop works

- A researcher model (Fable 5.2, max effort) works one chunk at a time.
- A reviewer model (Gemini 4 Neon, xhigh effort), run as a separate process, reads each chunk. It gives feedback and a score from 0 to 100.
- A score of 90 or higher passes the chunk and the loop moves on. A lower score sends the chunk back for revision. After 5 revisions that still score below 90, the loop pauses for the author.
- The reviewer should not be nitpicky. Any math must be checked in Lean. Every result should be easy for a person to follow, written to build human understanding.

## Where things are

| Path | What it holds |
|---|---|
| `chunks/` | The write-up, one section per file. `00-plan.md` is the plan. |
| `reviews/` | Every review, including the rounds that did not pass. `<chunk>-round<k>.md` is the reviewer's raw output and ends with its `SCORE:` line. It is written once and never edited. `<chunk>-round<k>-lake-build.txt` is the Lean build log for that round. |
| `responses/` | What the researcher changed after a review that did not pass, and what it declined to change. After a review that passed, a note on any qualification it left and where that is dealt with. |
| `sources/ledger.md` | Every source cited, with its link and the exact words the write-up relies on. |
| `lean/` | The math, as a Lean 4 project. `lean/Audit.lean` fails the build if a proof is unfinished or an axiom was added. |
| `loop/` | The reviewer's instructions (`reviewer-prompt.md`), its read-only tool setup (`reviewer-opencode.json`) and the script that runs one review (`review.sh`). |
| `milestones.json` | One entry for each chunk that has passed. |

## Checking it yourself

The math: install [elan](https://github.com/leanprover/elan), then run `lake exe cache get` and `lake build` inside `lean/`. The build prints the axioms each theorem depends on.

A review: from the repo root, `loop/review.sh chunks/<chunk>.md <round> [context files]` sends one chunk to the reviewer and writes the review. It needs [OpenCode](https://opencode.ai) with an OpenRouter key.
