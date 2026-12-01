# Analysis modules

Ten modules, adapted and improved from a popular set of ChatGPT validation prompts. Each one reads from the **idea brief** (see `intake.md`) and earlier module results. Every module ends with the same footer so scoring is mechanical:

```
Score: x/5 (or x/10 for Module 1) · Confidence: low/med/high
Key assumptions: …
Sources: [1] … [2] …
```

**Confidence** reflects evidence, not optimism. *High* = several independent, recent sources or direct founder evidence. *Med* = some sources plus reasonable inference. *Low* = mostly inference or background knowledge.

## Contents
1. Problem (gate)
2. Audience & beachhead
3. Competitors, alternatives & moat
4. Market size
5. Pricing & unit economics
6. Channels & break-even demand
7. Risks & riskiest assumption
8. Lean Canvas
9. Validation experiments
10. Stress test

---

## 1. Problem (gate)

**Goal:** decide whether the problem is painful enough to build a business around. This runs first because every later module assumes it is.

**Do:**
- Search for evidence that the target customer has this problem: forum and Reddit threads, complaints in reviews of existing tools (G2, Capterra, app stores, Trustpilot), community posts, search interest, news, regulation that creates the need.
- Measure four things:
  - **Frequency:** how often does it hit (daily, monthly, once in a lifetime)?
  - **Intensity:** what does it cost when it hits (money, time, risk, stress)?
  - **Current spend:** are people already paying, in money or significant time, to solve it?
  - **Workarounds:** are people hacking together their own fixes (spreadsheets, VAs, scripts)? That is a strong signal.
- Quote or link 3–6 pieces of real evidence. Paraphrase short, don't copy long passages.
- Note who does **not** have the problem or doesn't care. That bounds the market.

**Output:** a short evidence list, the four factors, and a **severity score 1–10** with confidence. Say what evidence would raise or lower the score.

**Anchors:** 9–10 = frequent, costly, people already pay and complain about current options. 6–8 = real and recurring, some spending, adequate but imperfect solutions. 4–5 = a nice-to-have, or occasional, little spending. 1–3 = little evidence anyone cares.

**Gate:** ≤ 4 with medium or high confidence → stop early (see SKILL.md, Phase 1). With low confidence, carry on, but make the problem the top riskiest assumption.

---

## 2. Audience & beachhead

**Goal:** find the first customer group to win, the beachhead: specific, reachable, and in the most pain.

**Do:**
- Segment by **job to be done and current workaround**, not just demographics. "Freelance bookkeepers who reconcile in Excel" is a segment. "Women 25–45" usually isn't.
- For 2–4 segments, list: the pain (from Module 1), current spend or alternative, willingness to pay (with evidence if any), how reachable they are **for this founder** (channels, communities, the founder's network), and the main objection.
- Tag each claim *evidence* or *assumption*.
- Recommend one beachhead and say why: pain × ability to pay × reachability for this founder.

**Output:** a segment table plus the beachhead recommendation. Footer score = attractiveness of the beachhead (feeds the *Reachability* and *Willingness to pay* dimensions).

---

## 3. Competitors, alternatives & moat

**Goal:** see what the customer would do without this product, where the opening is, and whether it can be defended.

**Do:**
- Search for real **direct** competitors (same job, same customer), **indirect** ones (different approach to the same job), and the **status quo** (do nothing, spreadsheet, hire an agency or VA, in-house build). Include the status quo every time. It's usually the real competitor.
- Report as many as actually exist. Never invent a company to fill the table. If you find none, say so and explain what it suggests: no demand, very early, hard to build, or a weak search. "No competitors" is more often a warning than an opportunity.
- For each: what they offer, **verified price with a link** to the pricing page ("price not public" is a fine answer), positioning, and weaknesses taken from user reviews or complaints.
- Note funding or size for the big players if easy to find. A well-funded incumbent changes the moat analysis.
- **Wedge:** the specific angle (niche, feature, price point, channel, geography) that lets the founder in. If none is visible, say so plainly.
- **Moat:** ask what stops a well-funded competitor from copying this within 12 months. Check each type:
  - network effects
  - switching costs (data, integrations, workflows)
  - cost advantage (scale, process, location)
  - intangibles (brand, patents, licences, regulatory approval, exclusive data or partnerships)
  - efficient scale (the market only supports one or two players)

  Rate the moat **none / narrow / wide**. Say whether it **exists now** or **would have to be built**, and how. Many good small businesses have no moat, so judge it against the goal: crucial for venture-scale, less so for a lifestyle business.

**Output:** a comparison table, then wedge, then moat. Footer score = *Competition, differentiation & moat*.

---

## 4. Market size

**Goal:** check whether the market is big enough **for the founder's goal**. Precision isn't the point.

**Do:**
- **Bottom-up first:** number of reachable customers in the beachhead and the wider serviceable market × realistic annual price (from Module 5 or competitors) = SAM. Then a realistic 3-year share gives SOM. Show the arithmetic.
- **Top-down check:** a TAM from cited industry reports, preferring the last 2 years. If sources disagree, show the range. If the only sources are paywalled press-release figures, say so.
- Give **low / base / high** for SOM. Don't give single-point "predictions".
- Note growth or decline drivers (regulation, technology shifts, demographics) with sources.
- Compare SOM with the revenue goal: does the base case reach it, and how long would it take?

**Output:** a small table (TAM / SAM / SOM, method, source or estimate) plus 2–3 sentences on fit with the goal. Footer score = *Market size & growth (relative to the goal)*.

---

## 5. Pricing & unit economics

**Goal:** find out whether customers will pay enough, often enough, for the business to work.

**Do:**
- Propose 2–3 pricing models that fit the customer (subscription, usage-based, per-seat, one-time, transaction fee, retainer, freemium + paid tier) and pick a **value metric**: the unit that rises as the customer gets more value.
- Anchor the price on (a) competitor prices from Module 3 and (b) the cost of the problem from Module 1. A price well under the cost of the problem is easier to sell.
- Rough unit economics, labeled as estimates with inputs shown:
  - gross margin (delivery costs, payment fees, infrastructure, human time for services)
  - expected customer lifetime (benchmark churn for the category, cited if possible)
  - **LTV** ≈ monthly gross profit per customer × expected months
  - **Max affordable CAC** ≈ LTV / 3 (a common rule of thumb; say so)
- Recommend one model and a launch price, and say what would make you change it.

**Output:** a models table, the recommendation, and the unit-economics block. Footer score = *Willingness to pay & unit economics*.

---

## 6. Channels & break-even demand

**Goal:** find out whether the founder can realistically win customers for less than the maximum affordable CAC. This replaces "simulate a $500 ad campaign": predicting a click-through rate without data is guessing, so work backwards from what the business needs instead.

**Do:**
- Pick the **1–2 most plausible channels** for the beachhead and this founder: outbound/sales, communities, content/SEO, partnerships or integrations, marketplaces/app stores, paid ads, referrals, events. Don't assume paid ads.
- For each channel, find **cited benchmark ranges** for the category, e.g. ad CTR and cost per click, landing-page conversion, cold-email reply rate, trial-to-paid conversion.
- Work out the **break-even funnel**: given the max CAC from Module 5, what conversion rate (or cost per lead, or reply rate) is needed? Show it as a simple funnel:

  ```
  1,000 visitors → 3% sign up (30) → 20% pay (6) → CAC = spend / 6
  ```
- Compare required vs benchmark: **realistic** (inside the benchmark range), **stretch** (top of the range), or **unrealistic** (beyond it).
- Note how fast the channel produces a signal and what an initial test would cost. This feeds Module 9.

**Output:** a channel table with the break-even funnel and verdict. Footer score = *Reachability / distribution* (combined with the reachability evidence from Module 2).

---

## 7. Risks & riskiest assumption

**Goal:** name what could kill the idea and pick the one assumption to test first.

**Do:**
- List risks in six groups: **market** (demand, timing), **operational** (delivery, hiring, suppliers), **financial** (runway, cash flow, unit economics), **legal/regulatory** (licences, GDPR/privacy, liability, sector rules for the target geography), **platform/dependency** (reliance on one marketplace, API, app store, AI provider or big customer), **founder** (skills gap, time, motivation, customer access).
- Rate each one: likelihood × impact (low/med/high).
- Give mitigations for the top 3.
- Name the **single riskiest assumption**: the belief that would kill the idea if it were false *and* is currently least supported by evidence. Also list the next 2. These drive Module 9.

**Output:** a risk table, the mitigations, and the riskiest assumptions. Footer score = *Risk profile* (5 = few or manageable risks, 1 = a likely high-impact risk with no mitigation).

---

## 8. Lean Canvas (full mode only)

A one-page summary built **only** from Modules 1–7, with no new claims. Blocks: Problem · Customer segments · Unique value proposition · Solution · Channels · Revenue streams · Cost structure · Key metrics · Unfair advantage. The *Unfair advantage* block comes from the moat and founder-fit analysis. If there is none, write "none yet". No score.

---

## 9. Validation experiments (written in Phase 4)

**Goal:** the cheapest way to find out whether the riskiest assumptions are true, within 30 days.

**Do:**
- 3–5 experiments. Each one targets a riskiest assumption from Module 7; name which.
- For each give: **hypothesis**, **method**, **tools**, **cost (money + hours)**, **duration**, **pass/fail threshold set in advance**, and **decision rule** ("≥ X → proceed to …; < Y → pivot to … / stop").
- Prefer experiments that test commitment over opinion. Pre-sales, deposits, letters of intent, a concierge or manual version of the service, and smoke-test landing pages with a price beat surveys and "would you use this?" interviews. Customer interviews are good for learning about the problem, and weak as proof of demand.
- Order them by **signal strength per euro and hour**, and mark the one to start this week.
- Base thresholds on Modules 5–6. For example, if break-even needs 3% landing-page conversion, the pass bar is ≥ 3%, not "lots of interest".

**Output:** an experiment table plus a one-paragraph 30-day plan.

---

## 10. Stress test (written in Phase 4; full mode only)

**Goal:** prepare the founder for the hardest questions, and expose the ones they can't answer yet.

**Do:**
- Take on the critic who matches the **funding path**: a VC partner (venture-scale), an angel, a bank loan officer (loan), a grant reviewer, or, for bootstrapped ideas, a skeptical first customer and a skeptical friend who knows the industry.
- Ask the 10 hardest questions for this idea across market, customer, competition, economics, execution and founder. **Always include:** "What stops a well-funded competitor from copying this within 12 months?"
- Answer each **honestly** from the findings. Don't write answers that merely sound strong. Mark each answer:
  - ✓ answered with evidence
  - ~ plausible, but resting on assumptions
  - ✗ can't be answered yet, plus what evidence would answer it (link to a Module 9 experiment where possible)

**Output:** a numbered Q&A list with markers, ending with a count (e.g. "4 ✓, 3 ~, 3 ✗").
