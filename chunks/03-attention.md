# 3. Human attention sets the pace

The white paper asks whether society values understanding and vision enough to make up for what was handed to AI, and guesses that it does not [WP]. The worry is fair. If a machine produces a result for a few hours of compute, a funder who pays a person for a year looks like it is overpaying.

What the funder wants, though, is results it can use. A result is usable only after someone has decided it was worth asking for, checked it enough to trust it, and understood it well enough to act on it or build on it. Call these the *human steps*, and call everything else (deriving, coding, running, writing up) *producing*. AI has made producing fast. If the human steps stay at a person's speed they set the pace, and a funder with a fixed budget ends up paying mostly for them.

## Signs that the human steps are the limit

None of these measures the limit directly. Each shows a place where the human step is the part in short supply.

**Reviews are harder to get.** Silverchair's 2026 report on peer review draws on eight years of records from ScholarOne Manuscripts, a system journals use to handle submissions: "The global reviewer pool grew 54% between 2018 and 2025", and yet "It now takes editors an average of 4.5 invitations to secure a single review, nearly double the rate from 2018" [Silverchair]. The pool of reviewers grew by half, and each review still takes nearly twice as many invitations.

**Editors are swamped.** At TMLR the share of submissions rejected without review went from about 6% in 2023 to about 53%, and everyone doing that work is an unpaid volunteer [TMLR-interviews]. Interviewing the authors of 10 papers by hand took "25-30 hours of effort", which is two and a half to three hours a paper [TMLR-2026].

**AI does not yet do the checking.** One could hope that models will review what models write. A 2026 study had four current LLMs each review 200 articles that had already passed peer review and been published that year in 20 journals [LLM-review]. Of the 800 reviews, 605 (75.6%) recommended major revision or rejection. One model did so for 17.5% of the articles and another for 100%. The four reached the same decision on 21 of the 200. When the researchers planted flaws, the models caught between 17.0% and 60.5% of them. Models that disagree this much with each other, and with the editors who accepted the papers, are not yet a stand-in for the person who decides what to trust. This is one study of one year's models. It does not say the gap will last.

**The producers are paying for attention.** Nine days after OpenAI released its mathematical results it committed $5 million "to help mathematicians examine, understand, and build on results produced by AI" [OpenAI-math]. The whole effort is $15 million in funding and resources from the Simons Foundation, Anthropic and OpenAI, for work that will, among other aims, "help researchers evaluate recent AI-assisted results" [Simons-15M]. The sums are small. Two of the three funders are AI companies, and one of them is the company whose model produced the results. They are paying people to absorb what the model made.

**More output, narrower search.** Across 41.3 million papers, scientists who used AI tools published 3.02 times as many papers as those who did not, while the range of topics studied shrank by 4.63% and scientists engaged with each other's work 22% less [Hao]. Each person produced more and the field as a whole explored less. Choosing where to look is one of the human steps, and by this measure it narrowed while output grew. The study covers AI tools of several generations, so it is not only about chatbots.

## The cap

Suppose that before AI one usable result took one unit of time, and a share f of that time, somewhere between 0 and 1, went to the human steps. AI makes the producing s times faster and leaves the human steps alone. One usable result now takes f + (1 − f) / s.

Take f = 1/4. If producing becomes 10 times faster, a usable result takes 0.25 + 0.075 = 0.325 of the old time, so results arrive 3.08 times faster. At 100 times faster they arrive 3.88 times faster. At 1,000 times it is 3.99. It never reaches 4.

![Two panels. Left: how many times faster usable results arrive as the producing gets faster, for three values of the human-speed share f. Each curve flattens under a dotted cap: 2 when f is 0.5, 4 when f is 0.25, 10 when f is 0.1. Right: the share of the remaining time that is human-speed work, which climbs toward 100 percent for all three values of f.](../analysis/figures/speedup_cap.png)

*Figure 3. Left: the speedup of usable results stops at 1/f however fast the producing gets. Right: what is left of the time per result is human time. The curves are the formula above, drawn for three values of f. They are not data.*

In general:

- However large s is, usable results arrive less than 1/f times faster (`speedup_lt_cap`), and they get as close to 1/f as you like (`speedup_tendsto_cap`).
- The faster the producing, the larger the share of the remaining time that is human steps (`humanShare_strictMono`), and that share goes to 1 (`humanShare_tendsto_one`). With f = 1/4 it is 77% when s is 10 and 97% when s is 100.

The theorems are in `lean/ResearchEvaluation/Bottleneck.lean`, and the notebook `analysis/figures.ipynb` computes the numbers and draws the figure.

This is Amdahl's argument about computers. He observed in 1967 that speeding up the part of a computation that can run in parallel "is wasted unless it is accompanied by achievements in sequential processing rates of very nearly the same magnitude" [Amdahl]. His paper has no formula. The one above is the form it later took in textbooks.

AI may speed up the human steps as well. If it makes them u times faster, the cap becomes u / f (`speedup_both_lt_cap`). The cap still depends on nothing else. However fast producing becomes, the pace of usable science is set by how fast people can choose, check and understand, and by how much of the work needs them.

That leaves two levers. One is to make people faster at the human steps. The other is to shrink the share of the work that needs them, since a smaller f means a higher cap (`lower_share_higher_cap`). A proof assistant is software that checks every step of a proof written in its formal language. A proof it has checked removes most of the checking for a piece of mathematics. A clear account of a result shortens the understanding for every later reader. Counting papers gives little credit for either. Once producing is fast, they are what moves the cap.

## Where the money goes

Give a funder a budget B. Suppose each usable result needs h dollars of human time and k dollars of compute.

- The budget buys B / (h + k) results, and never more than B / h however cheap compute gets (`resultsBought_le_cap`).
- The part of the budget paid to people is B · h / (h + k). It rises as compute gets cheaper (`humanPay_strictAnti_in_compute`) and is the whole budget when compute is free (`humanPay_free_compute`).
- Before AI a result cost g + h of human time, with g for the producing. At one wage for both kinds of work, the human steps were the share f = h / (g + h). The same budget now buys at most (g + h) / h times as many results, which is 1/f again (`results_gain_le`).

So with a fixed budget and a fixed amount of human time per usable result, the only money that leaves human hands is the compute bill, and it shrinks as compute gets cheaper. The rest moves from producing to the human steps, and the funder gets up to 1/f times as much usable science for it.

## How many jobs

Whether that keeps people employed is a separate question, and the answer depends on a choice. Suppose AI takes over the producing and the human time per usable result stays at h. Before AI, N₀ results took N₀ · (g + h) hours of human time. Afterwards N₁ results take N₁ · h. The ratio of the two is the growth in results times f (`humanHours_ratio`). Human hours are kept exactly when the number of usable results grows by at least 1/f (`humanHours_kept_iff`). This is a statement about hours. It does not assume that the budget is fixed.

Two cases show the range, with f = 1/4. A funder that keeps its budget, with compute nearly free, buys close to four times the results, and the hours of human work stay close to where they were. A funder that keeps the number of results and takes the saving pays for a quarter of the hours.

So the number of research jobs is set by what funders do with budgets, and the model does not settle that. It does give the argument for holding them: each dollar now buys up to 1/f times as much usable science as before, which makes research a better purchase than it was.

Economists reach the same shape for the whole economy. Aghion, Jones and Jones study growth when AI automates more and more tasks, and summarize one of their models this way: "The labor share remains substantial because of Baumol's insight: growth is determined not by what we are good at but rather by what is essential and yet hard to improve" [Aghion-Jones-Jones]. That is a result about a model. We found no measurement of it for research.

## What this does not show

We found no measurement of f for any field. If the human steps were half the work, the cap is 2. If they were a twentieth, it is 20. The argument needs f to be above zero and says nothing about its size.

The model fixes the human time per result. Real projects trade one kind of work for another, and h can itself fall, which is the second lever above.

The cap applies to results that a person has to trust or understand before they are used. Some results are not like that. The white paper's engineer uses a formula without its derivation [WP]. Where a result comes with a cheap test of whether it works, such as a faster program or a stronger material, people can use it without understanding it, and for that kind of result f heads toward zero. The argument then gives no cap. What is left for people there is choosing what to build and answering for it.

The evidence that AI cannot yet do the checking is a snapshot. In mathematics a proof assistant already checks a formal proof with no person involved. Other fields may follow.
