# Plan: `validate-business-idea` skill

Source: Shushant Lakhyani, "10 New ChatGPT Prompts For Validating Business Ideas" (Medium, Sep 2025).

Decisions so far:
- **Location:** user-level, `~/.claude/skills/validate-business-idea/`
- **Output:** a Markdown report saved to a file that ends with a recommendation
- **Behaviour:** ask the user to clarify when a missing detail would change the verdict, and improve the article's prompts

---

## 1. What the article gives us, and where it falls short

The article has 10 standalone prompts. They all share one shape: "I'm [problem + context]… act as X… [module task]… I want you to [output format]".

| # | Module | What it asks for | Problems | Fix in the skill |
|---|---|---|---|---|
| 1 | Market size | TAM/SAM/SOM with "actual data", trends for 2020–2025, revenue in years 1/3/5 | Stale date range. Asking for "actual data" without sources invites made-up numbers. Top-down only. | Use live web search and cite every number. Do bottom-up sizing (reachable customers × price × realistic share) and check it against top-down. Give ranges, not single points. List assumptions. |
| 2 | Target audience | Segments by demographics, psychographics, etc. Pain points, willingness to pay, objections. Pick the best segment. | Every segment is invented. It never asks what the founder already knows. | Ask first who the user has actually talked to. Label each claim **evidence** or **assumption**. Add the job to be done and the current workaround. Pick a beachhead segment the founder can reach. |
| 3 | Competitors | At least 5 direct and 5 indirect, comparison table, SWOT | A fixed count pushes the model to make competitors up. Pricing goes unchecked. | Find real competitors by search and link each one. Always include "do nothing / spreadsheet / agency". If no competitors turn up, treat that as a warning sign. Verify pricing from pricing pages. Judge whether the differentiation can last (moat), not just whether it exists. |
| 4 | Problem | Is the problem widespread and urgent, and what do people use now? Severity 1–10. | Good, but placed 4th. It should come first and gate everything else. | Run it **first**. Score frequency, intensity, current spend, and whether people are already hacking a fix. A low score stops the run early with a pivot or no-go verdict. |
| 5 | Pricing | At least 3 monetization models, fit with willingness to pay and benchmarks, recommendation | No value metric and no unit economics | Add the value metric, a price anchored to competitor prices and the cost of the problem, and rough gross margin, LTV and CAC. |
| 6 | Demand simulation | "Predict" CTR, conversion, CAC and sales for a $500 ad test | These are guesses dressed up as predictions. Assumes paid ads are the channel. | Replace with **break-even math**: work out the conversion rate and CAC needed to make the economics work, then compare with cited benchmark ranges. Pick the 1–2 most plausible channels (SEO, community, outbound, partnerships, ads) instead of assuming ads. |
| 7 | Risks | Market, operational, financial and legal risks with likelihood × impact, and mitigations for the top 3 | Good. Missing founder and platform risk. | Add founder-fit risk and platform/dependency risk. Name the **single riskiest assumption**, which feeds module 9. |
| 8 | Business Model Canvas | Fill in all 9 blocks | It only summarizes and adds no judgment | Keep it as a synthesis step (or a Lean Canvas) built from earlier findings, with no new claims. Optional in quick mode. |
| 9 | Experiments | 5 low-cost experiments in 30 days with objective, method, tools, cost and success criteria, ranked | Good. Not tied to the risks. | Each experiment targets one of the top risky assumptions, with **pass/fail thresholds set before running it** and a decision rule ("if <X, then pivot to Y"). |
| 10 | Investor stress test | 10 hard investor questions plus answers that make the idea "look strong" | Flattering answers defeat the point of a stress test. Assumes VC funding. | Give **honest** answers and flag the questions the founder can't answer yet. Match the critic to the funding path: VC, angel, bank, or bootstrapped customer. |

**Gaps across the whole article:**
- No **founder-fit** check covering skills, unfair advantage, time, capital and network.
- No **goals** check. A €3k/month side business and a venture-scale startup should be judged differently.
- No overall **verdict** or scoring. You get 10 reports and no recommendation.
- The "[context]" and "[output format]" placeholders repeat in every prompt. The skill should collect context **once** and reuse it.
- Nothing guards against fabrication. No citations, and estimates aren't separated from evidence.

---

## 2. Skill design

### 2.1 Files

```
~/.claude/skills/validate-business-idea/
├── SKILL.md                      # trigger description + the workflow (kept short)
└── references/
    ├── intake.md                 # idea brief schema, which gaps need questions, question templates
    ├── modules.md                # the 10 improved module prompts (rewritten, see §3)
    ├── rubric.md                 # scoring dimensions, weights, gating rules, verdict mapping
    └── report-template.md        # Markdown structure of the final report
```

SKILL.md holds the flow. The detail sits in `references/` and is loaded only when needed, which keeps the trigger context small.

**Trigger description (draft):** "Evaluate or validate a business, startup, product or side-project idea and give a Go / Pivot / No-go recommendation. Use when the user wants an idea assessed, stress-tested, sized, or compared with competitors, or asks 'is this a good business idea?'"

### 2.2 Workflow

```
Phase 0  Intake ─► Phase 1 Problem gate ─► Phase 2 Research & analysis ─► Phase 3 Score ─► Phase 4 Report
   ▲                     │ fails                     │ checkpoints
   └── clarify ◄─────────┴──────────────── clarify ◄─┘
```

**Phase 0: Intake (the "ask for clarification" requirement)**
1. Pull what the user already gave into an **idea brief** with these fields:
   problem · target customer · solution · geography/language market · business model & price idea · founder context (skills, unfair advantage, hours/week, budget) · goal (side income / lifestyle / venture-scale; timeline) · evidence so far (interviews, waitlist, pre-sales, revenue) · known competitors.
2. Sort each missing field as **critical** (changes the verdict) or **defaultable**.
   - Critical: problem, target customer, goal, geography, evidence so far.
   - Defaultable: price idea, budget, known competitors. The skill picks a sensible default and records it in the report's Assumptions section.
3. Ask about the critical gaps with **AskUserQuestion**, at most 4 questions per call and at most 2 rounds. Offer concrete options plus "Other". If the idea is too vague to evaluate, say so and ask before doing any research.
4. Show a 5-line summary of the brief, then continue without waiting for a confirmation unless something is ambiguous.

**Phase 1: Problem gate (module 4, improved)**
- Search for evidence that people have this pain: forums, Reddit, reviews of existing tools, search interest.
- If problem severity scores ≤ 4/10 with medium or high confidence, stop. Give a short **No-go / Pivot** report with ideas for adjacent problems that look stronger. Offer to run the full analysis anyway.

**Phase 2: Research & analysis**, in an order where each module feeds the next:
1. Target audience & beachhead (2)
2. Competitors & alternatives (3)
3. Market size, bottom-up first (1)
4. Pricing & unit economics (5)
5. Channels & break-even demand (6)
6. Risks + riskiest assumption (7)
7. Canvas synthesis (8), full mode only

**Clarification checkpoints during Phase 2.** Ask only when a finding changes the picture:
- A dominant or free incumbent turns up → ask what the user's wedge or differentiation is.
- Several segments look viable → ask which one the user can reach (with a recommendation).
- Break-even needs an unrealistic conversion rate → ask whether a different price or channel is on the table.

**Phase 3: Score** using `rubric.md`:

| Dimension | Weight |
|---|---|
| Problem severity & urgency | 20% |
| Market size & growth (relative to the goal) | 10% |
| Competition, differentiation & moat | 15% |
| Willingness to pay & unit economics | 15% |
| Reachability / distribution | 15% |
| Founder fit | 15% |
| Risk profile | 10% |

- Each dimension gets a score from 1–5 and a **confidence** (low/med/high) based on how much evidence backs it.
- **Gates** override the weighted total. Problem ≤ 2 → No-go. Unit economics impossible at any plausible price → No-go. Founder can't reach the customer at all → Pivot.
- **Verdict:** **Go** · **Go if…** (promising, but the riskiest assumption must be tested first; the most common outcome) · **Pivot** (name the direction) · **No-go**.
- Low overall confidence caps the verdict at "Go if…". The skill shouldn't say "Go" on thin evidence.

**Phase 4: Report** written with `report-template.md`:
1. Verdict + 3-sentence rationale + scorecard
2. Idea brief & assumptions made
3. The riskiest assumptions (top 3)
4. 30-day validation plan (module 9): experiments with pass/fail thresholds
5. Module findings (2, 3, 1, 5, 6, 7, 8), each with sources
6. Stress test (module 10): hard questions, honest answers, ✗ on the ones the founder can't answer yet
7. Sources

The report is saved to `./idea-validation/<idea-slug>-<YYYY-MM-DD>.md` in the current directory. The skill prints the verdict and the path in chat.

### 2.3 Modes
- **Quick** (default when the user says "quick" or "gut check"): intake → problem gate → competitors → pricing sanity check → verdict + top 3 experiments. About a third of the length.
- **Full** (default): everything above.

### 2.4 Rules that apply across modules (written into SKILL.md)
- **Cite or label.** Every number either has a source link or is marked as an *estimate* with its inputs shown.
- **No quotas.** Never invent competitors, segments or data to reach a count.
- **Honest, not encouraging.** The job is to find out why the idea might fail. Praise only what the evidence supports.
- **Judge against the user's goal.** A small market is a weakness for venture scale and can be fine for a lifestyle business.
- **Evidence beats opinion.** Interviews, pre-sales and waitlists the user reports count more than desk research. Ask for them.

---

## 3. Improved module prompts (go in `references/modules.md`)

Each module reads from the shared idea brief, so there are no repeated "[context]" placeholders. Each one returns: findings, a score, a confidence level, assumptions, and sources. The rewrites below are short. The final versions will spell out output tables.

1. **Problem (gate):** "Using the idea brief, find evidence that [customer] has [problem]. Search forums, reviews of existing tools, communities and search trends. Report how often it happens, how painful it is, what people spend on it today (money or time), and the workarounds they use. Quote or link real evidence. Score severity 1–10 with confidence. List what would raise or lower the score."
2. **Audience & beachhead:** Segment by job to be done and current workaround, not just demographics. For each segment: pain, current spend, how reachable it is for *this* founder, and the main objection, with each claim tagged evidence or assumption. Recommend one beachhead segment and the reason.
3. **Competitors & alternatives:** Find real direct and indirect competitors and status-quo alternatives through search. Use however many exist. For each: offer, verified price (with link), positioning, and weakness taken from user reviews. End with the founder's possible wedge, and say plainly if none is visible. Then assess the **moat**: what stops a funded competitor from copying this within 12 months? Check each moat type (network effects, switching costs, cost advantage, intangibles like brand/patents/licences, efficient scale). Rate it none, narrow or wide, and say whether it exists now or would have to be built, and how.
4. **Market size:** Bottom-up first (count of reachable customers × annual price × realistic 3-year share), then a top-down check against cited reports from the last 2 years. Give low/base/high ranges, and judge them against the user's revenue goal.
5. **Pricing & unit economics:** 2–3 models. Pick a value metric, anchor to competitor prices and the cost of the problem, and estimate rough gross margin, LTV, and the highest CAC the economics can bear.
6. **Channels & break-even demand:** The 1–2 most plausible acquisition channels for the beachhead. For each, cited benchmark ranges (CTR, conversion, cost per lead) and the conversion rate needed to keep CAC under the ceiling from module 5. Verdict: realistic, stretch, or unrealistic.
7. **Risks:** Market, operational, financial, legal/regulatory, platform/dependency, founder. Likelihood × impact. Name the single riskiest assumption and the top 3 mitigations.
8. **Canvas:** A Lean Canvas built only from findings 1–7, with no new claims.
9. **Validation experiments:** 3–5 experiments over 30 days, each tied to one riskiest assumption. Each has a hypothesis, method, tools, cost, time, a **pass/fail threshold fixed in advance**, and the decision that follows each result. Ordered by signal strength per euro.
10. **Stress test:** Play the critic who matches the funding path. Ask the 10 hardest questions, always including "What stops a well-funded competitor from copying this within 12 months?", answer each honestly from the findings, and mark the ones that can't be answered yet with what evidence would answer them.

---

## 4. Build steps

1. **Scaffold** the skill folder and SKILL.md frontmatter using `anthropic-skills:skill-creator`.
2. **Write** `SKILL.md` (workflow + cross-module rules, under ~150 lines) and the four reference files.
3. **Eval set**: 5 test ideas, each with expected behaviour:
   - *Vague*: "an app for restaurants" → must ask clarifying questions before any research
   - *Weak problem*: novelty product nobody needs → stops at the problem gate with No-go/Pivot
   - *Crowded market*: another to-do app → asks about the wedge; Pivot or "Go if…"
   - *Solid niche*: B2B tool with interviews and pre-sales already → "Go if…" or Go
   - *Goal mismatch*: small niche, user wants venture scale → market dimension flagged against the goal
4. **Run the evals** with skill-creator. Check: questions asked only when needed, no made-up competitors or numbers, every number cited or labeled, different verdicts across cases, report saved to the right path.
5. **Tune** the trigger description so it fires on "is this a good idea / validate / evaluate my startup idea" and stays quiet for general business writing.
6. Optional: run module 2–3 research in parallel subagents to speed up full mode. Hold off until the single-agent version works.

## 5. Open choices (defaults chosen; easy to change)
- Report language: follows the user's language
- Report folder: `./idea-validation/` in the current directory
- Quick vs full: full by default
- Currency: taken from the user's geography, otherwise EUR
