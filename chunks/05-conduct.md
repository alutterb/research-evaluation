# 5. How to work

Sections 1 and 3 each leave a researcher with one rule. From section 1: standing comes from what is costly to fake, so effort spent on things an AI can supply for anyone earns little. From section 3: where the human steps stay at a person's speed they set the pace of usable science, so that is where a person's time changes the outcome. The rules point the same way. This section turns them into working habits, and then takes up the white paper's last question, which doors AI opens [WP].

## Seven habits

**Let the AI do the producing, and say so.** Where a venue restricts the use of AI, its rules apply. Where a venue examines understanding, there is no standing to protect by hiding the AI's part. Where it does not, saying so can still cost an author something today, and what hiding protects is a signal that is losing its worth (section 1). A statement about how a paper was made cannot be checked, and a claim to understand it can: "a false claim that a result is understood can be caught, whereas a self-report about process cannot" [Heidari-Mohseni].

**Get the claim checked before making it.** Aim for the first receipt of section 4. Formalize the proof, or publish the code and data so that someone else can rerun them, or arrange a replication.

**Sign only what you could be examined on.** A blog post in October 2026 listed 62 papers, among them 20 submissions to one conference and 22 published journal articles, that still contained sentences such as "These values are predicted placeholders and must be replaced by measured results before submission" [Placeholders]. The post is careful to say that this "does not directly establish whether underlying experiments were conducted". It is hard to see how such a sentence survives an author reading the paper. One proposal for AI-assisted mathematics states the standard plainly: "A ceremonial human who signs a result but cannot reconstruct its decisive transitions does not supply epistemic governance" [Studio]. On a team, each author should be able to pass an exam on the part they answer for.

**Do fewer, larger things.** Section 2 listed a limit on how many papers an author can submit to a conference, with five recommended, and a proposal to evaluate a candidate on at most three works [Simons-TCS]. Where the first holds, papers over the limit cannot be sent. Where the second holds, a committee reads no further than the third. TMLR's editors give the reason: "AI can now do a lot of the methodological work on its own, so a single paper no longer has as much value" [TMLR-2026].

**Write for the reader's time.** In the model of section 3 the share of work that needs a person's attention is what caps the pace. A result that takes a reader a day to understand instead of a week has cut the human time it asks of everyone who comes after. With reader receipts (section 4) it would also be counted.

**Say what you expect, with a number.** Place the bets of section 4 when the work goes out, on outcomes you do not control.

**Read, and be examined on what you read.** One company's machine-made results arrived with Lean proofs for many of them [OpenAI-math]. Understanding them is research in its own right, and the $15 million effort described in section 3 puts money behind work of that kind [Simons-15M].

## Where expertise still pays

The white paper ends on a guess: "Perhaps AI amplifies experts in unknown, orthogonal problem spaces and only equalizes with laypeople in established spaces" [WP]. If the guess is right it tells a researcher where to work. We can state it exactly, show which half has evidence, and say plainly that the other half does not yet.

Take a person with skill e and an AI with capability a, and two ways they can combine. An expert has more skill than a layperson. Call the difference in the quality of their work the expert's *edge*.

- The AI **replaces** what the person knows. The work is as good as the better of the two. Then a better AI never widens the expert's edge (`edge_replace_antitone`), and once the AI is at least as good as the expert, the edge is zero (`edge_replace_zero`).
- The AI **multiplies** what the person brings. The work is worth skill times capability. Then the edge is the gap in skill times the AI's capability (`edge_multiply`), and a better AI widens it (`edge_multiply_strictMono`).

These are two small models in `lean/ResearchEvaluation/Expertise.lean`. Which one describes a given kind of work has to be found out by measuring.

For settled kinds of work the measurements point to the first. In an experiment with 453 college-educated professionals doing writing tasks from their own occupations, access to ChatGPT cut the average time taken by 40% and raised quality by 18%, and the gap between stronger and weaker workers narrowed: "Inequality between workers decreased" [Noy-Zhang]. A study of 5,172 customer support agents given an AI assistant found a similar pattern: "Less experienced and lower-skilled workers improve both the speed and quality of their output while the most experienced and highest-skilled workers see small gains in speed and small declines in quality" [Brynjolfsson]. Both are established kinds of work.

One experiment, with 758 knowledge workers, looked at the limit of what the AI could do, which its authors call the frontier. On 18 tasks inside it, which the AI handled well, those who used it completed 12.2% more tasks and finished them 25.1% more quickly on average. On a task chosen to lie outside the frontier, those using it "were 19% less likely to produce correct solutions compared with those without AI" [DellAcqua]. There, using the AI went with worse work.

In the natural sciences a related pattern appears at the scale of a field. On average, scientists who use AI tools publish more and are cited more, while the range of topics studied shrinks, and the authors read this as AI tools that "seem to automate established fields rather than explore new ones" [Hao].

None of this shows the second model at work. No study we found measures experts pulling further ahead of novices on new problems when both have AI. The evidence says that in settled work the expert's edge shrinks, and that someone has to know where the AI's frontier lies. That the expert's edge grows outside it is still the white paper's guess.

The half that has evidence is enough to act on. Settled problems are where an AI supplies the answer to anyone, so they are where a credential is cheapest to fake, and on the reading just quoted they are where AI-assisted work in the natural sciences is concentrating [Hao]. The places still worth an expert's time have two marks. The AI has little to draw on, because the data, the instrument or the question is new. And a wrong turn does not show up in a quick test. Where being right early can also be put on record as a bet, that judgment can earn the third receipt. Section 4 noted that some good work will have no such bet.

## Which doors open

The white paper's fourth question asks what AI makes possible that was not possible before. The answer it quotes, from an AI model, is "the emergence of entirely new categories of research that were previously economically infeasible" [WP]. We can name three, and each follows from producing getting cheap.

The first is checking at scale. Formalizing a field's main theorems, or rerunning the analyses behind a journal's back issues, is mostly producing: writing proofs out in full, writing code, running it. That is the part that is getting cheap. The release of new results with Lean proofs for many of them is a sign of it [OpenAI-math]. The part left for people is choosing what to audit, checking that the formal statement or the code matches the original claim (the gap described in section 4), and working out what went wrong when a check fails.

The second is larger single projects. TMLR's editors give examples of what they now expect on top of a result that would once have been a paper: "Conduct wet lab experiments", "execute a large open training run", test a system in "actual deployments", and for theory, a formal proof together with "ways for readers to understand the result much more easily" [TMLR-2026].

The third is digesting what machines produce. The company that released a set of machine-made results says it is "contributing $5 million to a new Simons Foundation initiative to help mathematicians examine, understand, and build on results produced by AI" [OpenAI-math]. Turning such results into knowledge people hold is new work, and with the count of section 4 it would be measurable.

## What this does not show

The seven habits follow from the two arguments. We found no study that compares researchers who work this way with researchers who do not.

The two models of expertise are the simplest ones that separate the cases. Real work mixes them. The three workplace studies quoted are two experiments and one staggered rollout of an AI assistant. All three were first reported in 2023, so they used the AI systems of that year or earlier.

The advice to move toward new problems carries a risk the white paper's guess does not remove. An attempt on a new problem can come to nothing, and where only papers are counted it then earns nothing. The third receipt does not rescue a single failed attempt. What it can do is give credit, over a run of bets, to a researcher whose forecasts about new problems are closer to the truth than the baseline's. Section 4's condition applies here too. The bets have to be on outcomes the researcher does not control.
