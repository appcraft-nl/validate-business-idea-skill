> **Example output** of the `validate-business-idea` skill, generated on 2026-12-01 during testing (Claude Opus 5.5, with web search).
> Mode: quick (gut check). The idea and founder details are made up for the test.
>
> **Prompt:**
> Quick gut check please: an AI-powered to-do list app for freelancers that automatically plans your day based on deadlines and energy levels. €8/month subscription, sold globally online. I want it to replace my salary within 2 years (lifestyle business). I'm a full-stack developer with 15 hours a week. No customer conversations yet.
>
> Prices, figures and sources are a December 2026 snapshot and will go out of date.

---
# Idea validation: AI day-planning to-do app for freelancers

2026-12-01 · Mode: quick (gut check) · Market: global, online, B2C/prosumer · Goal: lifestyle business that replaces a salary within 2 years

## 1. Verdict: Pivot

As described, this idea walks into one of the most crowded corners of software. Motion, Reclaim, Sunsama, Akiflow, Morgen and Todoist already plan days around deadlines, and Reclaim and Lifestack already sell "energy-based" scheduling, Lifestack for about $50 a year [1][2][3][4][5][6]. With no audience and 15 hours a week, you would need about 1,100 paying users kept at all times, which means roughly 5,000 new sign-ups every month (estimate, see 5.5), and nothing in the current plan explains where they come from. Keep your build skills and the freelancer focus, but before you write any code, find a narrower pain that generic planners don't solve, or a buyer who already gathers in one place. The 30-day plan below is designed to find it.

| Dimension | Score | Confidence | Why |
|---|---|---|---|
| Problem severity (20%) | 3/5 | med | Daily planning is a real, recurring hassle, and people already pay $5–49/month to solve it. The "energy" part has no evidence of real pain behind it yet |
| Market size vs goal (10%) | 3/5 | low | There are plenty of freelancers (27.6M full-time independents in the US alone [7]), so size isn't the limit. Reaching them is |
| Competition, differentiation & moat (15%) | 1/5 | high | Many well-funded direct competitors, a free tier (Reclaim), a cheaper energy-based rival (Lifestack), and general AI assistants. The stated wedge is already taken, and there's no moat |
| Willingness to pay & unit economics (15%) | 2/5 | med | €8 sits between cheap (Todoist $5–7, Lifestack ~$4) and premium tools. The category is very price-sensitive. Max affordable CAC is ≈ €18 (estimate) |
| Reachability / distribution (15%) | 2/5 | low | No audience and no customer conversations yet. SEO for "AI planner" is dominated by the competitors' own content |
| Founder fit (15%) | 3/5 | med | You can build it alone (a real strength). But 15 h/week, with no distribution or customer access, is thin for "replace salary in 2 years" |
| Risk profile (10%) | 2/5 | med | High chance incumbents ship whatever you add. Dependency on LLM cost and calendar APIs. High churn in the category |
| **Weighted total** | **2.3 / 5** | overall: med-low | No gate fired. The score lands at the bottom of the Pivot band |

## 2. Riskiest assumptions
1. **Freelancers have a planning pain that today's tools leave unsolved, and they will switch for it.** This is critical because without it you are a cheaper Motion clone in a category where 44% of churn is about price [8]. Evidence for it: people pay for planners, and reviewers complain that Motion's auto-scheduling is "aggressive" and that its UI is complex [9]. Evidence against it: Reclaim already offers energy levels and focus hours, and Lifestack and others sell energy-based scheduling [1][3]. No freelancer-specific evidence has turned up yet.
2. **You can win about 100 new paying users a month cheaply (≤ €18 each) with no existing audience.** No evidence so far. Content about the category is dominated by competitors such as Morgen, Reclaim and ClickUp [2][9].
3. **People keep paying long enough.** Productivity apps have the weakest first annual renewal of any category (23%) and most conversions happen on day 0 [8]. If the typical customer stays only 6 months instead of 10, LTV drops to about €33.

## 3. 30-day validation plan (top 3 experiments)

| # | Experiment | Tests | Method | Cost | Duration | Pass / fail | Decision |
|---|---|---|---|---|---|---|---|
| 1 **(start this week)** | Problem interviews with a pre-order ask | Assumption 1 | Talk to 15 freelancers who use or have abandoned Motion, Reclaim, Sunsama, Todoist or a paper planner. Ask about their last bad week, not your idea. End with: "€60/yr founding-member pre-order?" | €0, ~12 h | 2 weeks | **Pass:** ≥ 5 of 15 put planning in their top-3 pains *and* name the same gap that current tools miss; ≥ 3 pre-order. **Fail:** < 3 name it | Pass → build only that gap. Fail → drop day-planning and use the interview notes to pick a different freelancer pain |
| 2 | Smoke-test landing page with a price | Assumptions 1 & 2 | One page built around the gap found in #1, with a price and a "reserve for €60/yr" checkout (e.g. Stripe payment link). Drive ~1,000 visitors from freelancer communities, plus ≤ €150 of ads | ≤ €150, ~8 h | 2 weeks | **Pass:** ≥ 10 paid reservations (1%). **Fail:** < 3 | Pass → build an MVP. Fail → change the segment or the promise; do not build |
| 3 | Concierge version | Assumptions 1 & 3 | Plan the day by hand (you + an LLM) for 5–10 freelancers who send their tasks and energy level each morning. Charge €10 for 2 weeks | ~€0, ~10 h | 2 weeks | **Pass:** ≥ 5 pay, ≥ 3 still use it in week 2 and say they'd be "very disappointed" without it. **Fail:** < 2 still engaged | Pass → automate what they used. Fail → the "AI plans my day" promise doesn't stick |

**This week:** don't open your editor. Write a 6-question interview script and post in 2–3 freelancer communities you already belong to (developer, designer and copywriter groups). Book 15 calls. Your real goal is to find the one freelancer-specific planning problem where Motion, Reclaim and Todoist fall short, in the customer's own words. If you find it, #2 and #3 test whether people pay for it. If you don't, you have saved yourself months of building.

## 4. Idea brief & assumptions

```
Idea brief
- Problem: freelancers struggle to decide what to work on each day across deadlines and fluctuating energy
- Customer: freelancers (any profession), paying for themselves
- Solution: AI to-do app that automatically builds the daily plan from deadlines + energy levels
- Market & goal: global, online, €8/month subscription / lifestyle business replacing a salary within 2 years
- Evidence so far: none (no customer conversations)
- Founder: full-stack developer, 15 h/week, building solo
```

**Assumptions made (please correct):**
- **"Replace my salary" = about €6,000/month in revenue.** That covers a ~€4–5k gross salary equivalent plus self-employment costs. If your salary is higher, every number below gets harder.
- **€8 is the price customers see, including VAT.** Global consumer sales go through a merchant of record or Stripe Tax.
- **Bootstrapped, budget under €5k, no existing audience or customer network.**
- **Your differentiation is "for freelancers" + "energy levels".** You named nothing else. If you have a sharper wedge (e.g. it plugs into client tools, time tracking or invoicing), tell me and I'll re-score.
- **You may be a freelancer yourself, but you didn't say so.** I scored founder fit without lived experience of the problem.

## 5. Findings

### 5.1 Problem
- **Frequency:** daily. Every freelancer decides what to do next, every day.
- **Intensity:** low to moderate per day. A badly planned day costs hours, rarely money directly. A missed client deadline is the costly case.
- **Current spend:** yes. A whole category of paid planners exists, from $5/month (Todoist Pro, yearly) to $34–49/month (Akiflow monthly, Motion Pro AI monthly) [2][4][5][6][10][11].
- **Workarounds:** common and cheap. Calendar time-blocking, weekly reviews, Todoist or Trello, and the "plan your hardest work when your energy is highest" advice that freelancer guides already repeat [12].
- **Who doesn't care:** freelancers with one or two clients and a simple schedule, and people who prefer manual control (the "Sunsama over Motion" crowd [9]).
- **Gap in evidence:** I found no first-hand freelancer threads describing day-planning as a top pain. The search results were dominated by vendor content.

Severity **5/10** (it's real but mostly a nice-to-have, with good-enough solutions everywhere) → 3/5.
Score: 5/10 · Confidence: med · Key assumptions: freelancers feel this more strongly than employees do (untested) · Sources: [1][2][9][12]

### 5.2 Beachhead (one paragraph)
"Freelancers" is too broad to market to: a wedding photographer, a contract developer and a copywriter plan their weeks completely differently. The most reachable beachhead for *you* is probably **freelance developers and technical contractors juggling 3+ clients**. You speak their language, you can find them in communities you already belong to, and their work lives in tools (GitHub, Linear, Jira, Toggl) that a generic planner doesn't read. Treat this as a hypothesis for Experiment 1, not a conclusion.
Score: 2/5 · Confidence: low · Key assumption: multi-client developers have a planning pain that tool integrations solve (untested)

### 5.3 Competitors, alternatives & moat

| Competitor | What it does | Price (verified where linked) | Note |
|---|---|---|---|
| Motion | Deadline-driven auto-scheduling of tasks into the calendar | Pricing page shows Pro AI $19/seat and Business AI $29/seat (billing period unclear) [11]. Aggregators list $29 annual / $49 monthly for Pro AI [10]. No free plan | Reviews call the auto-scheduling "aggressive" and the UI complex [9] |
| Reclaim.ai | Calendar-layer scheduler with habits, focus time and **energy levels** [1] | Free Lite; Starter $10–12, Business $15–18 per seat/month [4] | A free tier and the energy feature already cover your headline |
| Lifestack | "Circadian" planner that matches to-dos to energy levels | $9.99/month, **$49.99/year**, $120 lifetime [3] | Your exact angle, at about half your effective annual price |
| Sunsama | Guided daily-planning ritual | $17/month yearly, $22 monthly [5] | For people who want control rather than automation |
| Akiflow | Task inbox + time-blocking | $19/month yearly, $34 monthly [6] | Premium, power users |
| Todoist | To-do list with AI Assist on paid plans | Pro $5/month yearly, $7 monthly [2] | A huge installed base. "Good enough" for many |
| Morgen, Exoplan, FlowDay, Kairo, many "AI Daily Planner" iOS apps | AI planners, several of them energy-aware [1] | Not verified | Shows how low the barrier to entry is |
| Status quo | Calendar + list + a general AI chatbot asked to "plan my day" | Free, or already paid for | Probably the real competitor *(background knowledge, not researched)* |

**Wedge:** none visible for the idea as stated. "AI + deadlines" is Motion's pitch, "energy levels" is already in Reclaim and Lifestack, and "for freelancers" isn't a feature by itself. A possible wedge would be something that only matters to freelancers: planning across several *clients'* tools and deadlines, protecting billable hours, or "can I take this new project?" capacity checks. Whether anyone wants that is still untested.
**Moat:** **none**, and it's hard to build one. A plan generated by an LLM is easy to copy. Switching costs are low because tasks export easily, and there are no network effects. For a lifestyle business a moat matters less than distribution, but here you have neither.
Score: 1/5 · Confidence: high · Sources: [1][2][3][4][5][6][9][10][11]

### 5.5 Pricing sanity check (all figures are estimates unless cited)
- **Net per subscriber:** €8, minus VAT/sales tax and merchant-of-record or payment fees (~€2), minus LLM and hosting costs (~€0.5) ≈ **€5.5/month**.
- **Subscribers needed for €6k/month:** €6,000 ÷ €5.5 ≈ **1,100 paying users** (estimate).
- **Churn treadmill:** at 8–10% monthly churn (estimate; productivity has the weakest renewals of any category [8]), you need **~90–110 new paying users every month** just to hold 1,100.
- **Top of funnel:** at the cross-category median of 2.0% download-to-paid [8], that's **~5,000 new sign-ups a month**. At 15 h/week and with no audience, that is a big ask.
- **LTV** (lifetime value: what one customer brings in over their whole subscription) ≈ €5.5 × ~10 months ≈ **€55**. **Max affordable CAC** (cost to win one customer) ≈ LTV ÷ 3 ≈ **€18** (common rule of thumb). Paid ads for productivity apps rarely hit that *(assumption, not benchmarked in this quick run)*.
- **Price position:** Todoist and Lifestack sit below €8 on annual plans [2][3]. Reclaim's free tier undercuts everyone [4]. 44% of productivity churn is price-related [8]. €8 is not a selling point. A niche paying €15–25 for a clear freelancer-specific outcome would make the maths far easier, because at €20 you need only about 400 users (estimate).

Score: 2/5 · Confidence: med

### 5.7 Top risks (abbreviated)
| Risk | Likelihood × impact | Mitigation |
|---|---|---|
| Incumbents ship your feature (or already have) | High × high | Pick a wedge that depends on freelancer-specific integrations or workflow, not "AI plans your day" |
| No affordable acquisition channel | High × high | Validate a channel (Experiment 2) before building. Start in communities you belong to |
| B2C productivity churn | High × med | Annual plans, and a niche with recurring pain (client deadlines), not a self-improvement promise |
| Platform/AI dependency: LLM cost per user, Google/Microsoft calendar API access and OAuth app verification | Med × med | Cap LLM calls, keep planning logic deterministic where possible |
| Founder time: 15 h/week split across building, support and marketing | Med × high | Spend at least half the hours on distribution from day one |

## 7. Sources
[1] Search summary of AI planner listings and roundups (Lifestack, Exoplan, Reclaim energy levels, Kairo, FlowDay, Morgen), 2026: https://www.morgen.so/blog-posts/10-best-ai-personal-planning-assistants-in-2025 · https://apps.apple.com/app/id6473464429 · https://apps.apple.com/app/exoplan/id6739639089 · https://www.trendhunter.com/trends/day-planner-by-kairo · https://appshunter.io/ios/app/flowday-ai-daily-planner/id6762070829
[2] Todoist plans & pricing, Todoist help center, 2026: https://www.todoist.com/help/articles/todoist-plans-pricing
[3] Lifestack pricing page, accessed 2026-12-01: https://lifestack.ai/pricing
[4] Reclaim.ai pricing page, accessed 2026-12-01: https://reclaim.ai/pricing
[5] Sunsama pricing page, accessed 2026-12-01: https://www.sunsama.com/pricing
[6] Akiflow pricing page, accessed 2026-12-01: https://akiflow.com/pricing
[7] MBO Partners, 2025 State of Independence (27.6M full-time / 72.9M total US independents), Sept 2025: https://www.mbopartners.com/blog/news/the-rise-of-the-independent-workforce-key-insights-from-the-2025-state-of-independence-report
[8] RevenueCat, State of Subscription Apps 2026 (productivity: 23% first annual renewal, 44% price-related churn, ~72% day-0 conversions; all-category D35 download-to-paid median 2.0%; mostly mobile B2C data): https://www.revenuecat.com/state-of-subscription-apps-2026-productivity · https://www.revenuecat.com/blog/growth/subscription-app-trends-benchmarks-2026
[9] Morgen, "Motion vs Reclaim: 2026 Review" (competitor-authored; notes on aggressive auto-scheduling and complex UI): https://morgen.so/blog-posts/motion-vs-reclaim
[10] Motion pricing per aggregators, Oct 2026: https://dupple.com/pricing/motion · https://ellieplanner.com/productivity-copilot/motion-app-pricing
[11] Motion pricing page, accessed 2026-12-01: https://www.usemotion.com/pricing
[12] any.do, "Task management for freelancers" (vendor guide): https://www.any.do/blog/task-management-for-freelancers-complete-guide/

*Quick mode: market sizing, channel benchmarks, Lean Canvas and the stress test were skipped. Market-size and reachability scores are rough and low-confidence, so this run could not have said "Go".*
