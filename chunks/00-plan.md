# Plan

## The question and the reader

The white paper ends with a gap it does not close. AI can write the paper, so a paper no longer shows that a person understood anything. What is left for people is understanding and vision, and the white paper doubts that this pays for what was lost [WP]. The author asks for a new system of evaluating research, and for how research should be done so that human prestige and economic viability are as high as they can be.

The write-up is for a reader who accepts that diagnosis and has to act on it: an academic deciding how to work, a hiring committee deciding what to count, a program officer deciding what to fund. It should leave that reader with a system they could start using next year, and with the reasons to believe it.

## The one idea

AI made results cheap and left human understanding expensive. So research should be evaluated, and paid for, by what is still expensive.

Two arguments carry this. One is about prestige and one is about money.

**Prestige: a credential is worth what it costs to fake.** A paper used to earn standing because a person who did not understand the field could not produce one. Spence's signaling model says when that works: a signal tells two groups apart only if it costs more for the group that lacks the quality, and "when signaling costs are the same one can never prevent" the group that lacks the quality from copying the one that has it [Spence]. We add one step to his setting. Suppose a prize (a job, a grant, a name) is paid to holders of a credential in proportion to the chance that a holder has the skill. The skilled people already hold it, and people who lack the skill can buy it at a cost below the prize. Each one who buys lowers that chance, and they keep buying until the credential is no longer worth its cost. At that point the credential is worth exactly what it costs to fake, and we prove this in Lean (`value_eq_fake_cost`). In one field the cost of a result is already small: the new mathematical results OpenAI released from an internal model in October 2026 used, on average, "the equivalent compute of roughly three hours of ChatGPT Pro thinking" [OpenAI-math]. A paper's worth as a credential falls with the cost of producing one without understanding it. The same statement says what to use instead: signals where the cheapest way to fake is to become the real thing.

**Money: human attention sets the pace.** A result is usable only after someone has decided it was worth asking for, trusted it and understood what it means. AI speeds up the producing. Suppose first that those other steps stay at human speed, and that they were a share f of the old work. Then however fast the rest becomes, usable science speeds up by less than 1/f (`speedup_lt_cap`), and as the rest gets faster the human share of the remaining time climbs toward 1 (`humanShare_strictMono`, `humanShare_tendsto_one`). This is Amdahl's argument about parallel computers, applied to research [Amdahl]. If AI also makes the human steps u times faster, the cap becomes u/f (`speedup_both_lt_cap`). Either way the cap moves only with the speed of the human steps, and the write-up has to say how fast those are likely to get. It says where a funder's money has to go if the funder wants results it can use, and it says what kind of work makes science faster from here: work that makes results cheaper for a person to check and to understand.

## The system

The white paper says that "Math proofs will become receipts showing that a tool works" [WP]. We take the word and extend it. A receipt here means a record that someone else can check without trusting the author. Each claim of research credit should come with up to three of them.

1. **A checked claim.** The result itself has been checked by something other than its author: a proof assistant, an independent rerun or a replication. This receipt says the result holds. It says nothing about any person.
2. **An examined person.** Someone has answered questions about the result under supervision and passed. This receipt says a human understands the result. Authors come first. Readers who pass later count too, so a clear paper earns more than an obscure one.
3. **A scored bet.** Before the outcome was known, the researcher wrote down what the work was for and what they expected to follow, with a probability. Later the bet is scored against what happened. This receipt is the measurable part of what the white paper calls vision.

A paper used to stand in for all three at once. The proposal is to ask for them separately. In formal and computational fields AI can now supply the first one alone. In fields that need an experiment or a physical replication it supplies only the manuscript.

## Ideas posited and what supports each

| Idea | Support | Status |
|---|---|---|
| The paper no longer separates people who understand from people who do not | Submission and desk-rejection numbers [arXiv-stats], [TMLR-interviews]; complex writing went with getting published for papers written without an LLM, and the relation reversed for LLM-assisted papers [Kusumegi] | Measured, observational |
| A credential is worth what it costs to fake | Lean theorem, starting from [Spence]; [Kusumegi] for the mechanism in the field | Proved in a simple model |
| Understanding can be examined at low cost | A 15-minute test told authors from non-authors in a 31-person study with an AUC of 0.90, meaning a score on a participant's own paper beat a score on an unfamiliar paper in 90% of pairings, where 50% is chance [greCAPTCHA]; a journal starts author interviews in January 2027 for a subset of papers, after finding that interviews by hand took 25 to 30 hours for 10 papers [TMLR-2026] | One prototype study; early |
| Human attention limits usable science | Lean theorem, the textbook form of [Amdahl]; the hours it took to interview authors by hand [TMLR-interviews]; $15 million committed to help researchers evaluate AI-assisted results [Simons-15M] | Proved as a bound; the size of f is not measured |
| Vision can be scored as bets | Lean theorem that honest forecasts score best; forecasting studies to be checked before use | Proposal; untested in this form |
| Experts gain most where a field is new, least where it is settled | A two-case model in Lean; narrowing of topics under AI [Hao] | Weakest link; evidence is indirect |
| Verified and understood are different states of a result | [Heidari-Mohseni]; [OpenAI-math] | Taken from prior work, made countable here |

## Math

Every mathematical claim is a Lean 4 theorem in `lean/ResearchEvaluation/`, built with no `sorry` and no added axioms, and the prose will name the theorem it uses. `lean/Audit.lean` fails the build otherwise. The statements below are written and build. Later chunks may add to them.

- With free entry of imitators, when faking costs less than the prize, the value of a credential equals the cost of faking it (`value_eq_fake_cost`), and the share of holders who are real equals that cost divided by the prize (`credibility_eq_cost_over_prize`).
- An exam that passes an unprepared person with probability β protects a prize of at most the attempt cost divided by β (`exam_deters_iff`). If learning the material costs less than that, learning beats guessing (`learning_beats_guessing`).
- If a share f of the work stays at human speed, the speedup is below 1/f for any speedup of the rest (`speedup_lt_cap`), and the human share of time rises toward 1 as the rest gets faster (`humanShare_strictMono`, `humanShare_tendsto_one`). If the human steps get u times faster, the cap is u/f (`speedup_both_lt_cap`).
- Under a fixed budget and a fixed human-time cost per result, cheaper compute moves the spending toward human time (`humanPay_antitone_in_compute`), and the number of results the budget buys rises by at most 1/f (`results_gain_le`). Human hours are kept exactly when the number of usable results grows by at least 1/f (`humanHours_kept_iff`).
- For a yes-or-no forecast scored by squared error, the expected penalty for reporting q when the truth is p exceeds the honest penalty by exactly (q − p)² (`brier_gap`), so the honest report is the only best one (`honest_is_uniquely_best`).
- If AI replaces what an expert knows, the expert's edge over a layperson is zero once the AI is at least as good as the expert (`edge_replace_zero`). If AI multiplies it, the edge grows with the AI (`edge_multiply_strictMono`).

No other math is planned. Arguments that do not need it stay in prose.

## Numbers and figures

One figure uses data: monthly arXiv submissions [arXiv-stats]. One figure draws the 1/f bound. A notebook in `analysis/` will rerun both and reproduce every number computed from the data.

## Order of chunks

The riskiest piece goes first, so that a failure shows early.

1. `01-signal`: why the paper stopped working as a credential. Evidence, then the cost-to-fake theorem.
2. `02-instruments`: the test applied to the fixes now being tried (attestations, vision statements, talk videos, exams, formal proofs), and the exam theorem.
3. `03-attention`: human attention as the limit, the 1/f bound and the fixed-budget result.
4. `04-system`: the three receipts, how each is recorded, and how a venue, a hiring committee and a funder would use them.
5. `05-conduct`: how a researcher should work under this system, and the white paper's fourth question (which doors AI opens).
6. `06-funders`: the federal government and the universities, the white paper's two funders, and its second and third questions.
7. `07-limits`: what the argument does not show, and the strongest objections.
8. `08-frame`: abstract, introduction, answers to the four questions, conclusion, and how the write-up was made.

Then the chunks are assembled into `paper.md` and the whole goes through the same review.

## How the write-up will be judged

By Carlini's test: "If your paper is important, the answer to 'so what?' should be more than 'our method makes the number go up by 2%'" [Carlini]. He writes his best-case conclusion before doing the research, and so do we. The conclusion we are aiming for is this. After the forklift, the warehouse moves far more boxes, and what limits it is knowing which box goes where and whether the shelf will hold. Research is now in the same place. A system that keeps paying for papers pays for the cheap part and gets a flood. A system that asks for a checked claim, an examined person and a scored bet pays for the parts that still take a person. Those parts are hard for an outsider to fake, which is where prestige comes from, and they set the pace of usable science, which is why someone has a reason to pay.

## What could sink it

- The model of the credential is simple. If the field evidence does not match it, the first argument is only a story.
- The 1/f bound says nothing if f goes to zero, that is, if AI also does the checking, the understanding and the choosing. The write-up has to say where that is likely and where it is not.
- The evidence that understanding can be examined is one study of 31 people.
- Nothing here guarantees the same number of academic jobs. The write-up should say exactly what the number depends on.
