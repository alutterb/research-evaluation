# research-evaluation

An auto research loop on one question:

> How should research be conducted in the new age of AI to maximize human prestige and economic viability?

The starting point is the white paper "Erosion of Academic Prestige", copied as text in `input/white-paper.md`.
It argues that AI-generated manuscripts no longer show that a person understood the work, and that human understanding and vision are what remain. It asks which new kinds of research AI makes possible.

## How the loop works

- A researcher model (Fable 5.2, max effort) works one chunk at a time.
- A reviewer model (Opus 5.5, max effort), run as a separate process, reads each chunk. It gives feedback and a score from 0 to 100.
- A score of 90 or higher passes the chunk and the loop moves on. A lower score sends the chunk back for revision. After 5 revisions that still score below 90, the loop pauses for the author.
- The reviewer should not be nitpicky. Any math must be checked in Lean. Every result should be easy for a person to follow, written to build human understanding.
