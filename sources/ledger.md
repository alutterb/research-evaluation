# Source ledger

Every source cited in the chunks and in `paper.md` is listed here with what was checked and the exact words or numbers the write-up relies on.
A source enters this file only after its own page or PDF was downloaded and read on the date shown.
Quotes are verbatim. "Read" says how much of the source was read, so a reader knows how far the check went.
Citation metadata (authors, venue, volume, pages) for journal articles was taken from Crossref by DOI.

## White paper

**[WP]** "Erosion of Academic Prestige", `input/white-paper.md` in this repo. Read in full.

## AI, authorship and understanding

**[greCAPTCHA]** Justin Payan, Bálint Gyevnár, Atoosa Kasirzadeh, Nihar B. Shah. "greCAPTCHA: Assessing Understanding as Evidence of Research Authorship Under Generative AI." arXiv:2609.20481v1, 17 September 2026. https://arxiv.org/abs/2609.20481
Checked 2026-12-02. Read: abstract, sections 1 to 7 (main text), appendix headings, and the question-writing instructions in the appendix.
- What it is: "greCAPTCHA, a proctored assessment approach that measures authors' understanding of research manuscripts". "Our results provide initial evidence that greCAPTCHA can assess manuscript-specific understanding under proctored conditions."
- The construct: "capacity to verify, which we define as the knowledge and reasoning required to critically assess the contents underlying one's contributions to a manuscript."
- The limit of the construct: "This capacity is a necessary prerequisite for verification, although demonstrating it does not establish that verification occurred or that the work is correct." Also: "A knowledgeable author can still fabricate evidence."
- Design: "31 researchers each to complete a one-hour in-person session. In a counterbalanced within-subjects design, participants answered questions about one of their own papers and an unfamiliar paper selected by the research team." "Each assessment comprised eight questions, with two from each family, and a 15-minute response period." The unfamiliar paper was emailed to participants one day before the session.
- The four kinds of question: "Unstated-rationale questions ask examinees to explain choices underlying the manuscript. Background-knowledge questions probe concepts needed to understand the work, while failure-mode questions ask examinees to reason about methodological limitations and circumstances in which an approach may fail. These three families use free-response formats. Planted-error detection uses a multiple-choice format, providing a structured task in which examinees identify the correct option among multiple incorrect options related to the manuscript."
- How the exam is made and graded: "The system parses the manuscript and generates questions and corresponding grading rubrics"; "the responses of the examinee are graded against the corresponding rubrics to produce scores."
- The paper is open during the exam. From the instructions given to the question writer (appendix): "The participant reads with the paper open, so those are lookups."
- Fairness: "Language proficiency, career stage, disability, anxiety, and unequal testing conditions may all influence what participants can demonstrate. Proctoring introduces further questions concerning privacy, security, accessibility, and cost".
- Conditions: "a 15-minute hard time limit per paper"; "Participants are not told the exact purpose of the system beforehand." "In realistic deployments a greCAPTCHA should involve more questions with a longer time limit to reduce variance."
- Its own caution on reading a score: "An expert non-author may answer correctly, while a contributing author may struggle with questions that are outside their role. As such, an unsuccessful response does not by itself establish a lack of capacity to verify and should not be used categorically for determining a violation of submission policy."
- On preparing without having done the work: "A total of 12 participants noted that it would be challenging to prepare for a greCAPTCHA if they had not written the paper." The authors also write that "greCAPTCHA could encourage authors to study their work more carefully".
- Who took part: "Subjects were recruited via email, social media, message boards, in-person solicitation, and through word-of-mouth from the academic and research institutions in Pittsburgh, PA, USA." "Participants primarily came from cognitive science and computing disciplines".
- Sample: "Most participants were PhD students, followed by postdoctoral researchers (or equivalent industry positions), and the majority of our participants had fewer than 10 public manuscripts."
- Result: "The mean score on participants' own papers was 49.7, and the mean score on unfamiliar papers was 27.2." "For this data the AUC turns out to be 0.90". "the AUC of the planted-error question family (the only multiple-choice family) is very low at 0.595"; "the AUC increases to 0.934 when excluding this question family".
- The scale and the summary number: "Scores range from 0 to 100." (caption of Table 5). "We report ROC AUC to quantify how well greCAPTCHA scores separate participants' own papers from unfamiliar papers across all possible score thresholds, without committing to a particular deployment cutoff." "computing the Receiver Operating Characteristic (ROC) curve and calculating the Area Under this Curve (AUC) from the overall scores assigned to participants"; the curve is drawn "for all 62 tests", 31 on own papers and 31 on unfamiliar ones.
- Error rate: "can separate participants who have the capacity to verify from those who do not with a best false-positive rate of around 20%." In the paper a false positive is an author misclassified as a non-author. The text states no pass rate for the people tested on a paper they had not written.
- Field effect: in-field against out-of-field unfamiliar papers, "p-value estimated at 0.437".
- Faking with AI help: "P13 reported using AI to walk through the unfamiliar paper beforehand, yet was unable to answer in-depth questions, receiving a score of 1.3 on the unfamiliar paper compared to 51 on their own paper".
- Counterexample: P30, "after five minutes of preparation, their unfamiliar-paper score was 50.6, close to their own-paper score of 53.1. They recognized the unfamiliar paper as relevant to their research area".
- Authors who failed on their own paper: "Three participants scored worse on their own papers than the unfamiliar papers (P1, P3, P20). These were junior participants."
- Grading: "16 participants disagreeing with some aspect of the grading, while only 8 expressed agreement with the grading."
- Trust: "22 participants expressed sentiments consistent with the view that greCAPTCHA's deployment would increase their trust in a peer-review venue."

**[TMLR-2026]** TMLR Editors-in-Chief. "Towards More Ambitious and Responsible Research." TMLR Blog, 1 December 2026. https://blog.tmlr.org/2026/towards-more-ambitious-and-responsible-research/
Checked 2026-12-02. Read in full.
- "In TMLR, starting January 2027, we will make three changes": "(1) Fit into broader vision: All authors of each submission will be asked to describe how the paper fits in their broader research vision and agenda." "(2) More ambitious and accessible". "(3) Author interviews: To verify whether authors can take responsibility, the desk rejection stage will involve a triage: for a subset of papers, the authors will be requested to take an interview to proceed to the full review stage."
- "AI can now do a lot of the methodological work on its own, so a single paper no longer has as much value."
- Its examples of more ambitious work: "Conduct wet lab experiments." "Once the proposed optimizer works in experimental settings, execute a large open training run and report the performance there." "Partner with actual deployments to evaluate the performance of the proposed system, rather than using static benchmarks or simulations."
- On theory papers: "Along with a formalization in Lean (or another similar language), provide ways for readers to understand the result much more easily."
- On the cost of manual interviews: "this required 25-30 hours of effort for 10 papers, which is not scalable." The next sentence: "We will thus use automation to scale it up", naming the greCAPTCHA system.
- The vision statement: "A one to two sentence response for each author will suffice." "We will not be very strict about enforcing whether a submission perfectly aligns with their vision".
- The interviews: "We will first conduct a triage: some papers will go straight to full review, some will be desk-rejected, and for the rest, authors will be asked to take the evaluation." "Authors will be asked to record their video when taking the assessment."
- What the journal asks of people: "This is not to discredit fully auto research, which can be submitted to various other venues, but TMLR currently still asks for a human component of at least understanding the submission."

**[TMLR-interviews]** Nihar B. Shah. "Asking Authors About Their Own Papers." TMLR Blog, 16 September 2026. https://blog.tmlr.org/2026/asking-authors-about-their-own-papers/
Checked 2026-12-02. Read in full.
- Who: "I am one of the Editors-in-Chief of the Transactions on Machine Learning Research (TMLR)." "I was on my rotation as one of the Editors-in-Chief in the period of August 14 to 28, 2026, and conducted the following exercise in that period."
- "All reviewers, Action Editors and Editors-in-Chief for TMLR are unpaid volunteers."
- Sample: "authors of 10 paper submissions to TMLR, originally slated for desk rejection". "I informally sampled 10 papers from those slated for desk rejection."
- Outcome: "Authors of one paper withdrew their submission. Authors of one paper said they were unavailable due to other commitments. Authors of one paper scheduled a meeting but did not show up. Authors of three papers were unable to answer basic questions about the paper. Authors of three papers answered questions about high-level ideas in the paper but had difficulty when asked further questions on technical details. Authors of one paper answered all of my questions (although I identified a major flaw in that paper)."
- "The fraction of desk rejected papers at TMLR used to be about 6% in 2023 but is now at about 53%."
- "The value of publication as a signal of researcher contribution is much weaker when authors cannot explain or defend their paper."
- Cost: "This exercise took a lot of my time — 20 to 25 hours in total across two weeks for 8 papers." "The meetings lasted about 30 minutes each."

**[Placeholders]** "Self-confessed Fabrications and Rise of TBDs." Research on Research blog, 20 October 2026. https://researchonresearch.blog/2026/10/20/self-confessed-fabrications-and-rise-of-tbds/
Checked 2026-12-02. Read: introduction and the list headings.
- The post lists 62 papers containing statements such as "These values are predicted placeholders and must be replaced by measured results before submission": "Items 1 to 20: Submissions to the ICLR 2027 conference", "Items 21 to 40: Papers on arXiv", "Items 41 to 62: Papers published in journals".
- Its own caveat: "this does not directly establish whether underlying experiments were conducted, or if AI was involved, or if any intentional misrepresentation occurred."

**[Heidari-Mohseni]** Hoda Heidari, Aydin Mohseni. "Why and How to Do Science When AI Is Better at It: A Framework Grounded in Human Understanding and Direction." arXiv:2610.36116v3, 6 November 2026. https://arxiv.org/abs/2610.36116
Checked 2026-12-02. Read in full.
- The principle: "one indispensable aim of science is durable, collective human understanding of the world, pursued in service of human ends and values."
- The test: "Human understanding: delegate a task to AI only if the scientific community can still independently understand, defend and contest the resulting claims, and retain the skills to do so in the future." "Human direction: judgments about which questions matter and what findings mean for human ends remain with accountable humans".
- What can be checked: "understanding is tested where it is already tested, in qualifying examinations, job talks, grant panels and replies to reviewers: whether someone used AI matters less than whether they can answer for the work without it." "a false claim that a result is understood can be caught, whereas a self-report about process cannot."
- Verified against understood: "A verified finding is a claim whose correctness has been checked by methods the community accepts"; "formal verification shows that a formalized statement follows, given the formalization and a trusted checker." "An understood finding is a verified finding that also passes the understanding prong: members of the community can explain, defend and contest it. If AI output grows faster than human capacity to absorb it, the share of verified findings that are understood will fall."
- The cost objection, in their words: "the value of understanding may justify individuals doing science, but not funders paying for slower science." Their reply ends: "These replies do not remove the cost altogether: resources spent on understanding results that already work are resources not spent on finding new ones."
- On volume: "The number of publications loses its value as a signal of contribution". "Human review is scarce and AI-assisted submissions are not, so preserving it will require limits on how many papers each author may submit."
- On hiring: "Evaluations should consider a small number of works chosen by the researcher."
- On formal fields: "In October 2026, OpenAI publicly released a large set of new results in mathematics and theoretical computer science produced by an internal model, many accompanied by machine-checkable formalizations in the Lean proof language". "Formal verification can establish that such a proof is correct without any human grasping it".

**[Studio]** Oliver López Corona. "From Authorial Mathematics to Studio Mathematics: Ecobiontic Forms of Proof after Large Language Models." arXiv:2608.22194, 23 August 2026. https://arxiv.org/abs/2608.22194
Checked 2026-12-02. Read: abstract, the governance conditions (section on the studio ecobiont), supplement S9.
- "A ceremonial human who signs a result but cannot reconstruct its decisive transitions does not supply epistemic governance."
- The five conditions for a governed studio: provenance, reconstruction (at least one identified, authorized and competent human "can reconstruct the decisive reasoning at an appropriate level of granularity"), challenge, authority (those humans "can stop release and can require revision or withdrawal"), responsibility.
- Its own limit: "The proposed understanding audit and contribution-authority trace are governance designs, not validated measures."

**[Simons-TCS]** Simons Institute for the Theory of Computing. "AI and TCS: The Next Six Months." Working group report, released 28 September 2026. https://simons.berkeley.edu/news-publications-videos/ai-tcs-working-group
Checked 2026-12-02. Read: the working group page in full (the twelve actions and the progress notes).
- "the product of a two-day working group held September 9–10, 2026 at the Simons Institute"; "informed by 134 responses to a survey".
- Action 3.2: "Submission platforms should require an attestation from the authors certifying that they understand and have verified the work they are submitting".
- Action 3.4: "Poor exposition is sufficient grounds for rejection. Papers may be rejected with a one-sentence review, regardless of the technical merit of the paper, solely because of exposition that is sufficiently unclear."
- Action 3.5: "Impose a limit (recommendation: 5) on how many submissions an author can make to a conference."
- Action 3.6: "Reviewers may use AI assistance to help check technical claims (proofs, references, consistency) but the assessment of novelty, significance, and interest must be the reviewer's own."
- Action 5: "Conference submissions should require the submission of a talk video in addition to the paper."
- Action 7: "Evaluate candidates on no more than three works of their choosing"; "Evaluate the depth of the candidates' understanding of the aforementioned works more than was done normally until now."
- Action 11: "a PhD in TCS should partially include training and evaluation components where the use of AI is forbidden."
- Progress: "Action 3, items 1-5 were adopted by the STOC 2027 PC". "Action 5 was adopted by the STOC 2027 PC." "Action 7 has received support from 100+ faculty members".

**[OpenAI-math]** OpenAI. "Sharing AI progress in mathematics." 6 October 2026, updated 15 October 2026. https://openai.com/index/sharing-ai-progress-in-mathematics/
Checked 2026-12-02. Read in full.
- "We're releasing a broad range of new mathematical results produced by an internal frontier model."
- "we are sharing formalizations of many of the proofs in Lean, a programming language that allows mathematical proofs to be checked by a computer."
- "These include 10 summaries of the model's reasoning, estimations of compute spent in terms of Pro usage on ChatGPT, and statistics about the number of attempted problems. The average result used the equivalent compute of roughly three hours of ChatGPT Pro thinking." The post gives no further detail on what the estimate counts.
- Update: "we are contributing $5 million to a new Simons Foundation initiative to help mathematicians examine, understand, and build on results produced by AI".

**[Simons-15M]** Simons Foundation. "Simons Foundation Launches $15M Effort To Help Mathematicians Navigate AI Era." 15 October 2026. https://www.simonsfoundation.org/news/simons-foundation-launches-15m-effort-to-help-mathematicians-navigate-ai-era/
Checked 2026-12-02. Read: the announcement text.
- "the Simons Foundation, Anthropic and OpenAI will commit $15 million in combined funding and resources. The foundation will manage and award funding, including through an open call for proposals, to support workshops and initiatives that help researchers evaluate recent AI-assisted results, learn and use new tools, share perspectives and shape collective standards for AI use."

## Measured effects of AI on science

**[Kusumegi]** Keigo Kusumegi, Xinyu Yang, Paul Ginsparg, Mathijs de Vaan, Toby Stuart, Yian Yin. "Scientific production in the era of large language models." Science 390(6779):1240–1243, 2025. https://doi.org/10.1126/science.adw3000 (preprint with the same text: https://arxiv.org/abs/2601.13187)
Checked 2026-12-02. Read: the arXiv version, main text and limitations.
- How LLM use was detected: "we developed a text-based AI detection algorithm (5), which we applied to all abstracts in our data."
- How output was compared: "we first exclude manuscripts in core AI subdisciplines"; "We then identify an author's initial adoption of LLMs as marked by the first manuscript"; "we examine the change in manuscript submission rates between LLM adopters and similar non-adopters (SM S2.2-2.4) before and after adoption".
- Output: "LLM adoption is associated with a large increase in researchers' scientific output in all three preprint repositories. The effect sizes for arXiv, bioRxiv, and SSRN are 36.2%, 52.9%, and 59.8%, respectively".
- How the signal was measured: "We gauge writing complexity with the additive inverse of the Flesch Reading Ease Score"; "This measure quantifies text complexity as a composite of average sentence length and syllables per word, with higher scores indicating more complex text." Quality proxy: "publication in a peer reviewed journal or conference by the end of our observation window (June 2024) for all preprints since 2023".
- The reversal: "in non-LLM-assisted papers across all three repositories, writing complexity is positively associated with manuscript quality"; "we find a reversal in the relationship between writing complexity and peer-review outcomes for LLM-assisted manuscripts. For these documents, increases in writing complexity are associated with lower peer assessments of scientific merit".
- Replication on reviews: "ICLR-2024 provides access to 28K referee reports for the full set of 7,243 submissions".
- Their reading: "As the effort required to produce polished prose declines, so too does its utility as a signal of an author's command of a topic". "editors and reviewers may increasingly rely on status markers such as author pedigree and institutional affiliation as signals of quality".
- Limits: "we do not provide causal identification"; "Our AI detection method is imperfect"; "the non-random adoption of Gen AI tools creates the potential for self-selection bias".

**[Hao]** Qianyue Hao, Fengli Xu, Yong Li, James Evans. "Artificial intelligence tools expand scientists' impact but contract science's focus." Nature 649(8099):1237–1243, published 14 January 2026. https://doi.org/10.1038/s41586-025-09922-y
Checked 2026-12-02. Read: the published abstract on nature.com and the arXiv abstract (arXiv:2412.07727).
- "Using a dataset of 41.3 million research papers across the natural sciences"; "Scientists who engage in AI-augmented research publish 3.02 times more papers, receive 4.84 times more citations and become research project leaders 1.37 years earlier than those who do not. By contrast, AI adoption shrinks the collective volume of scientific topics studied by 4.63% and decreases scientists' engagement with one another by 22%."
- "AI-augmented work moves collectively towards areas richest in data. With reduced follow-on engagement, AI tools seem to automate established fields rather than explore new ones".
- Note: the study covers AI tools across eras of AI (it identifies "AI-augmented research" with a language model, F1 0.875), not only generative AI.

**[LLM-review]** Bastien Le Guellec, Su Hwan Kim, Raphael Bentegeac, Aghiles Hamroun. "Major Revision, Minor Accountability: LLMs as Reviewers of Published Articles in Top-Tier Journals." arXiv:2610.31414, 22 October 2026. https://arxiv.org/abs/2610.31414. Authors' summary: Le Guellec and Kim, "Down the rabbit hole of LLM peer review", 11 November 2026, https://radiologyai.substack.com/p/down-the-rabbit-hole-of-llm-peer
Checked 2026-12-02 and 2026-12-03. Read: the arXiv abstract and the authors' summary post in full on 2 December, and the paper itself (version 1, 14 pages with its appendix of prompts) in full on 3 December.
- "a corpus of 200 articles ... published in 2026, from 20 general-science, life-science, and clinical-medicine journals"; "four current LLMs"; "605 of 800 reviews (75.6%) recommended major revision or rejection, but the rate at which any single model did so ranged from 17.5% to 100%".
- Planted flaws: "detection rates varied from 17.0% to 60.5% across models".
- From the summary post: "the LLM only agreed with the actual editorial outcome, acceptance, for 4% of the manuscripts." "The four models reached the same decision for only 21 of the 200 manuscripts".
- From the summary post, reported there without a link checked by us: "It now takes an average of 4.5 invitations to obtain one review, compared with 2.3 in 2018."
- Which models, from the paper: "Four LLMs served as reviewers, all accessed via the OpenRouter API". "Models were selected on two criteria: a competitive ranking on the OpenRouter leaderboard (top 50) and a price below $5 per million output tokens." Among its limitations: "the LLMs selected were not the most expensive or largest models available."
- What the reviews were compared with, from the paper: "Models were not told the manuscript had already been published." "our gold standard rests on the assumption that papers published in the included journals are of sufficient quality". "none of the reviews underwent expert assessment." No person reviewed the 200 articles for the study. Whether a review caught a planted flaw was decided by another model ("Detection was judged by Claude Opus 5"), and the quality of the reviews was scored by two more models.
- By model, from the paper: "GPT-5.6 Sol recommended major revision or rejection for 200/200 manuscripts (100%), GLM-5.3 Flash for 180/200 (90.0%), Gemini 3.7 Flash for 35/200 (17.5%), and DeepSeek v4 Flash for 190/200 (95.0%)". "only 21/200 manuscripts (10.5%) received an identical decision from every reviewer".
- What the authors do not claim: "This finding should not be considered specific to LLMs: human reviewers are also known to be highly variable." "We do not argue that LLM-generated reviews are no more valid than human reviews". They call the results of [Kim] "rather encouraging".

**[Kim]** Seungone Kim, Dongkeun Yoon, Kiril Gashteovski and 55 others, the last of them Graham Neubig. "On the limits and opportunities of AI reviewers: Reviewing the reviews of Nature-family papers with 45 expert scientists." arXiv:2605.20668, 20 May 2026. https://arxiv.org/abs/2605.20668
Checked 2026-12-03. Read: the arXiv abstract. The paper itself was not read. Found through [LLM-review], which cites it.
- What was done: "45 domain scientists in Physical, Biological, and Health Sciences spent 469 hours rating 2,960 individual criticisms (each targeting one specific aspect of a paper) from human-written and AI-generated reviews of 82 Nature-family papers on correctness, significance, and sufficiency of evidence."
- Result: "On a composite of all three dimensions, a reviewing agent powered by GPT-5.2 scores above each paper's top-rated human reviewer (60.0% vs. 48.2%, p = 0.009), while all three AI reviewers (including Gemini 3.0 Pro and Claude Opus 4.5) exceed the lowest-rated human across every dimension." "AI reviewers' accurate criticisms are also more often rated significant and well-evidenced, and surface a distinct 26% of issues no human raises."
- Weaknesses: "AI reviewers overlap far more than humans do (21% vs. 3% for cross-reviewer pairs), and exhibit 16 recurring weaknesses humans do not share, such as limited subfield knowledge, lack of long context management over multiple files, and overly critical stance on minor issues."
- Its conclusion: "Overall, our results position current AI reviewers as complements to, not substitutes for, human reviewers."

**[Silverchair]** Silverchair. "The Numbers Behind the Noise: What Our 2026 Peer Review Report Shows." 19 May 2026. https://www.silverchair.com/news/the-numbers-behind-the-noise/
Checked 2026-12-02. Read: this summary page in full. The full report it summarizes ("2026 Future of Peer Review Report") was not read.
- Basis: "The data comes from eight years of ScholarOne Manuscripts activity combined with a literature review, expert interviews, and survey responses from more than 2,000 reviewers, authors, and editors."
- "The global reviewer pool grew 54% between 2018 and 2025. At the same time, the rate at which those reviewers accept invitations has fallen sharply. It now takes editors an average of 4.5 invitations to secure a single review, nearly double the rate from 2018."

**[arXiv-stats]** arXiv. Monthly submissions, CSV at https://arxiv.org/stats/get_monthly_submissions (page: https://arxiv.org/stats/monthly_submissions).
Downloaded 2026-12-02; the copy used is `analysis/data/arxiv_monthly_submissions.csv`.
- October 2022: 17,551 new submissions. October 2026: 42,152. November 2022: 17,271. November 2026: 41,912.
- Calendar-year totals: 2021: 181,630; 2022: 185,692; 2023: 208,493; 2024: 244,031; 2025: 284,486. January to November 2026: 354,714.
- Everything computed from these counts (ratios, growth rates, the comparison with earlier growth) is rerun in `analysis/figures.ipynb`.

**[ChatGPT-release]** OpenAI. "Introducing ChatGPT." 30 November 2022. https://openai.com/index/chatgpt/
Checked 2026-12-02. Read: the date line and the opening paragraphs. Used only for the release date.
- The page is dated "November 30, 2022" and says: "We are excited to introduce ChatGPT to get users' feedback and learn about its strengths and weaknesses."

**[Brynjolfsson]** Erik Brynjolfsson, Danielle Li, Lindsey Raymond. "Generative AI at Work." Quarterly Journal of Economics 140(2):889–942, 2025. https://doi.org/10.1093/qje/qjae044 (preprint: https://arxiv.org/abs/2304.11771)
Checked 2026-12-02. Read: the abstract on arXiv, which also gives the journal reference.
- "We study the staggered introduction of a generative AI-based conversational assistant using data from 5,172 customer support agents. Access to AI assistance increases worker productivity, as measured by issues resolved per hour, by 15% on average, with substantial heterogeneity across workers. Less experienced and lower-skilled workers improve both the speed and quality of their output while the most experienced and highest-skilled workers see small gains in speed and small declines in quality."

**[Noy-Zhang]** Shakked Noy, Whitney Zhang. "Experimental evidence on the productivity effects of generative artificial intelligence." Science 381(6654):187–192, 2023. https://doi.org/10.1126/science.adh2586
Checked 2026-12-02. Read: the abstract, as deposited with Crossref.
- "we assigned occupation-specific, incentivized writing tasks to 453 college-educated professionals and randomly exposed half of them to ChatGPT. Our results show that ChatGPT substantially raised productivity: The average time taken decreased by 40% and output quality rose by 18%. Inequality between workers decreased".

**[DellAcqua]** Fabrizio Dell'Acqua, Edward McFowland III, Ethan Mollick, Hila Lifshitz-Assaf, Katherine C. Kellogg, Saran Rajendran, Lisa Krayer, François Candelon, Karim R. Lakhani. "Navigating the Jagged Technological Frontier: Field Experimental Evidence of the Effects of Artificial Intelligence on Knowledge Worker Productivity and Quality." Harvard Business School Working Paper 24-013, September 2023. https://www.hbs.edu/faculty/Pages/item.aspx?num=64700
Checked 2026-12-02. Read: the abstract on the school's page, which lists the paper as forthcoming in Organization Science.
- "The preregistered experiment involved 758 knowledge workers." "For each one of a set of 18 realistic knowledge tasks within the frontier of AI capabilities ranging from creative to analytical tasks, subjects using AI outperformed those not using AI, completing 12.2% more tasks and completing them 25.1% more quickly on average while also delivering solutions of significantly improved quality. However, for a complex managerial task selected to be outside the frontier, subjects using AI were 19% less likely to produce correct solutions compared with those without AI".

## Forecasts

**[Dreber]** Anna Dreber, Thomas Pfeiffer, Johan Almenberg, Siri Isaksson, Brad Wilson, Yiling Chen, Brian A. Nosek, Magnus Johannesson. "Using prediction markets to estimate the reproducibility of scientific research." Proceedings of the National Academy of Sciences 112(50):15343–15347, 2015. https://doi.org/10.1073/pnas.1516179112
Checked 2026-12-02. Read: the full text at https://pmc.ncbi.nlm.nih.gov/articles/PMC4687569/ up to the discussion.
- What was done: "prediction markets set up to quantify the reproducibility of 44 studies published in prominent psychology journals and replicated in the Reproducibility Project: Psychology." "In the prediction markets, participants traded contracts that pay $1 if the study is replicated and $0 otherwise."
- Result: "The prediction market predicts 29 out of 41 replications correctly, yielding better predictions than a survey carried out before the trading started." "A simple average of the survey correctly predicts 58% of outcomes (23 of 40".
- Scale: "the number of active traders per market ranged from 18 to 40 (mean, 26.7)."

**[Gordon]** Michael Gordon, Domenico Viganola, Anna Dreber, Magnus Johannesson, Thomas Pfeiffer. "Predicting replicability—Analysis of survey and prediction market data from large-scale forecasting projects." PLOS ONE 16(4):e0248780, 2021. https://doi.org/10.1371/journal.pone.0248780
Checked 2026-12-02 and 2026-12-03. Read: the abstract, introduction, the description of the forecasting studies (section 2.2), and Table 1 with its note, at https://pmc.ncbi.nlm.nih.gov/articles/PMC8046229/.
- What was done: "we present an analysis of data from four studies which sought to forecast the outcomes of replication projects in the social and behavioural sciences, using human experts who participated in prediction markets and answered surveys." "Before the replication outcomes became public information, peer researchers participated in a survey eliciting beliefs about the replication probability for findings within the replication projects and thereafter participated in prediction markets."
- Result: "Our results show prediction markets can determine the outcomes of direct replications with 73% accuracy (n = 103). Both the prediction market prices, and the average survey responses are correlated with outcomes (0.581 and 0.564 respectively, both p < .001)."
- How the markets worked: "participants were endowed with tokens that could be used to buy and sell contracts each of which paid one token if a finding was replicated, and zero tokens if it was not replicated." The price "can be interpreted, with some caveats" (a reference follows in the source) "as a collective forecast of the probability of a study replicating."
- From the note to Table 1: "we interpreted a final price of 0.50 or greater as prediction of a successful replication". "Overall, the actual replication rate was 49%, indicating that the forecasters were overconfident with the average market price being 0.627." Prediction markets against surveys: "73% compared to 66%."

**[Gneiting-Raftery]** Tilmann Gneiting, Adrian E. Raftery. "Strictly Proper Scoring Rules, Prediction, and Estimation." Journal of the American Statistical Association 102(477):359–378, 2007. https://doi.org/10.1198/016214506000001437 (copy read: https://sites.stat.washington.edu/raftery/Research/PDF/Gneiting2007jasa.pdf)
Checked 2026-12-02. Read: the abstract and sections 1 to 3 up to Example 1.
- What makes a scoring rule honest: "It is strictly proper if the maximum is unique. In prediction problems, proper scoring rules encourage the forecaster to make careful assessments and to be honest."
- The squared-error rule: "Example 1 (Quadratic or Brier score)." "This well-known scoring rule was proposed by Brier (1950)."
- On scoring against a reference forecast by a ratio (a "skill score"): "Unfortunately, skill scores of the form (8) are generally improper, even if the underlying scoring rule S is proper."
- Note: their score is something to maximize and ours is a charge to minimize, so the signs are opposite. For a yes-or-no outcome their quadratic score sums over both outcomes, which makes it twice the squared error used here. Neither difference changes which forecast is best.

## Funding

**[HERD]** National Center for Science and Engineering Statistics. "Universities Report 8.1% Growth in R&D Expenditures in FY 2024, Reaching Over $117 Billion." NSF 26-305. https://ncses.nsf.gov/pubs/nsf26305
Checked 2026-12-02. Read: the InfoBrief text and Table 1 (downloaded as a spreadsheet).
- "Total higher education research and development (R&D) expenditures reached $117.7 billion in FY 2024". "Federally funded R&D at universities surpassed $64 billion in FY 2024, which accounted for 55% of total R&D".
- Table 1, FY 2024, millions of current dollars: all R&D 117,719; federal government 64,718; state and local government 6,084; institution funds 30,202; business 6,361; nonprofit organizations 6,699; all other sources 3,655. Institution funds are 25.7% of the total.

## Theory the arguments start from

**[Spence]** A. Michael Spence. "Signaling in Retrospect and the Informational Structure of Markets." Prize Lecture, 8 December 2001. https://www.nobelprize.org/uploads/2018/06/spence-lecture.pdf
Checked 2026-12-02. Read: the introduction and the job market signaling model (the first sections). The lecture retells the model of his "Job Market Signaling", Quarterly Journal of Economics 87(3), August 1973, starting at page 355, https://doi.org/10.2307/1882010. The 1973 article is behind a paywall and was not read.
- Why a signal can carry information: "The signal actually does distinguish low- and high-productivity people and the reason it is able to do so is that the cost of the signal is negatively correlated with the unseen characteristic that is valuable to employers, in this case productivity itself."
- What happens when the cost is the same for everyone: "When signaling costs are the same one can never prevent group 1 from imitating group 2 behavior when it is to their advantage to do so." Group 1 is the low-productivity group.
- The two incentives: "the incentive of the high-quality product owners to distinguish themselves and the incentive of the low-quality owners to imitate the signal so as to obscure the distinction is fairly clear."
- Note: the lecture has no free entry of imitators and no statement that a credential is worth what it costs to fake. That step is the ordinary zero-profit argument, added in this write-up and proved in `lean/ResearchEvaluation/Signal.lean`.

**[Amdahl]** Gene M. Amdahl. "Validity of the single processor approach to achieving large scale computing capabilities." AFIPS Spring Joint Computer Conference, 1967, pp. 483–485. https://doi.org/10.1145/1465482.1465560
Checked 2026-12-02. Read in full, in the reprint in IEEE Solid-State Circuits Society News, Summer 2007, pp. 19–20 (copy at https://www3.cs.stonybrook.edu/~rezaul/Spring-2012/CSE613/reading/Amdahl-1967.pdf).
- "the effort expended on achieving high parallel processing rates is wasted unless it is accompanied by achievements in sequential processing rates of very nearly the same magnitude."
- "Overhead alone would then place an upper limit on throughput of five to seven times the sequential processing rate, even if the housekeeping were done in a separate processor."
- Note: the reprint's editors write that the paper "has no equations and only a single figure." The formula 1 / (f + (1 − f) / s) is the later textbook form of his argument. It is stated and proved in `lean/ResearchEvaluation/Bottleneck.lean`.

**[Aghion-Jones-Jones]** Philippe Aghion, Benjamin F. Jones, Charles I. Jones. "Artificial Intelligence and Economic Growth." Chapter 9 of The Economics of Artificial Intelligence: An Agenda, University of Chicago Press, 2019, pp. 237–290. https://doi.org/10.7208/chicago/9780226613475.003.0009 (copy read: https://web.stanford.edu/~chadj/AJJ-AIandGrowth.pdf)
Checked 2026-12-02. Read: the introduction, the passage "Baumol Tasks and Natural Laws" and the conclusion. The models in between were not checked.
- "Baumol (1967) observed that sectors with rapid productivity growth, such as agriculture and even manufacturing today, often see their share of gross domestic product (GDP) decline while those sectors with relatively slow productivity growth—perhaps including many services—experience increases. As a consequence, economic growth may be constrained not by what we do well but rather by what is essential and yet hard to improve."
- "The labor share remains substantial because of Baumol's insight: growth is determined not by what we are good at but rather by what is essential and yet hard to improve."
- "even if many tasks are automated, growth may remain limited due to areas that remain essential yet are hard to improve."

**[Hanley-McNeil]** James A. Hanley, Barbara J. McNeil. "The meaning and use of the area under a receiver operating characteristic (ROC) curve." Radiology 143(1):29–36, April 1982. https://doi.org/10.1148/radiology.143.1.7063747
Checked 2026-12-02. Read: the abstract, as indexed on PubMed (https://pubmed.ncbi.nlm.nih.gov/7063747/). The article itself was not read.
- What the number means: "the area represents the probability that a randomly chosen diseased subject is (correctly) rated or ranked with greater suspicion than a randomly chosen non-diseased subject. Moreover, this probability of a correct ranking is the same quantity that is estimated by the already well-studied nonparametric Wilcoxon statistic."
- Note: the abstract is about medical tests. In the greCAPTCHA study the two groups are the scores on unfamiliar papers and the scores on participants' own papers. The abstract does not say how ties are counted. Counting a tie as half is the usual convention for the Wilcoxon statistic and is our addition.

## How to write the paper

**[Carlini]** Nicholas Carlini. "How to win a best paper award (or, an opinionated take on how to do important research that matters)." 9 March 2026. https://nicholas.carlini.com/writing/2026/how-to-win-a-best-paper-award.html
Checked 2026-12-02. Read in full. Used for how this write-up is built, and for one idea:
- "the magnitude of your contribution is judged, in a very real sense, by counting the months between when you publish, and when the next person would have."
- "Research papers should have exactly one idea."
- "the purpose of a conclusion is to provide a moment of reflection."
- "If your paper is important, the answer to "so what?" should be more than "our method makes the number go up by 2%"."
- "something I frequently do when deciding if a paper is worth writing is write my best-case conclusion before even performing the research."

## Tools

**[Skills]** Timothy Kassis, Vinayak Agarwal, Yuhuan He, Darshil Patel, Aubrey M. Brueckner. "Scientific Agent Skills: A Library of Procedural Knowledge for Research Agents." arXiv:2609.00065, 2026. https://doi.org/10.48550/arXiv.2609.00065
Checked 2026-12-02. Read: the arXiv record and abstract. Cited because the researcher model used three skills from this library (scientific writing, citation management, scientific visualization) while making the write-up.
- "We present Scientific Agent Skills, an open library of 163 such procedures in 16 areas of practice".
