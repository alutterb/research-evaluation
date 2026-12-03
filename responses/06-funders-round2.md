# Response to the round 2 review of section 6

Review: `reviews/06-funders-round2.md`, score 88.

## Wrong

1. **The new theorem did not say what the sentence claimed.** The reviewer is right. The sentence is about AI shortening the human steps. The theorem added after round 1, `hours_threshold_strictAnti`, changed the human time both before and after AI, so it compared two fields with different shares f. It did not describe one field in which AI shortens the human steps. It is removed. Two theorems replace it in `lean/ResearchEvaluation/Bottleneck.lean`, with the statements the reviewer gave:
   - `humanHours_kept_iff_shortened`. Before AI a result took g + h of human time. Afterwards it takes h'. Human hours are kept exactly when results grow by at least (g + h) / h'.
   - `shortened_steps_raise_threshold`. With h' below h, that threshold is above (g + h) / h, which is 1/f. It holds for any g of zero or more.

   The sentence now cites both and says the growth needed is larger than 1/f. `lean/Audit.lean` lists both. The build checks 92 declarations.

## Needs a qualification

None.

## Wants more

1. Done. The sentence on hours no longer compares hours with a budget. It now says that in the model the whole budget was pay for people before AI, so at an unchanged wage their hours stay below what they were.

## A note on the earlier response

`responses/06-funders-round1.md` names `hours_threshold_strictAnti` as the theorem behind this sentence. That file is left as it was written. The theorem it names no longer exists.
