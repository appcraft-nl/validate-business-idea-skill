> **Example output** of the `validate-business-idea` skill, generated on 2026-12-02 (Claude Opus 5.5, with web search).
> Mode: full. The idea and founder details are made up for the example.
>
> **Prompt:**
> A year ago I built a small add-on for Exact Online that automatically matches incoming bank transactions to open invoices for Dutch bookkeeping firms, including the messy cases (partial payments, combined payments, wrong references). It's listed in the Exact App Center. Today 61 bookkeeping firms pay €49/month per firm (MRR about €3k), monthly churn has been around 2%, and new sign-ups have grown about 12% a month for the last 6 months without any marketing, mostly through the App Center and word of mouth. Firms tell me it saves each bookkeeper 3-5 hours a week. I'm a developer and work on it about 3 days a week next to freelance work. Goal: grow it to ~€20k MRR within 3 years as a bootstrapped lifestyle business, then go full-time. Is it worth going all-in on this?
>
> Prices, figures and sources are a December 2026 snapshot and will go out of date.

---
# Idea validation: Bank-to-invoice matching add-on for Exact Online (Dutch bookkeeping firms)

2026-12-02 · Mode: full · Market: Netherlands (Exact Online NL) · Goal: bootstrapped lifestyle business, ~€20k MRR within 3 years, then full-time

## 1. Verdict: Go if…

This is no longer an idea. It's a small business with real product-market fit in its niche: 61 firms pay, monthly churn is 2% (at the "great" end for SMB SaaS), and growth comes in without marketing. So the question isn't whether it works but whether it can triple-to-sevenfold in 3 years. The biggest threat is that Exact now advertises its own AI **Bank Agent**, which matches bank transactions to sales and purchase invoices and "comes standard" with Exact Online [1][2]. If that agent becomes good enough, your reason to exist shrinks. **Go all-in if, within the next 30 days, a head-to-head test on 5 customer administrations shows your add-on correctly auto-matches at least 15 percentage points more transactions than Exact's Bank Agent (especially partial, combined and wrong-reference payments).** If that holds, put the extra time into pricing and distribution rather than more features, and cut freelance hours step by step (see section 3).

| Dimension | Score | Confidence | Why |
|---|---|---|---|
| Problem severity (20%) | 4/5 | high | Daily, costly work in a sector with a structural staff shortage; 61 firms pay and stay |
| Market size vs goal (10%) | 3/5 | low | Goal needs ~400 firms at €49 or ~200 at €99, i.e. 3–14% of an estimated 3,000–6,000 Exact firms; base case reaches it only with a price change |
| Competition, differentiation & moat (15%) | 3/5 | med | Clear wedge (messy cases) proven by retention, but a free bundled platform feature and a direct rival at €50 (Autoboeker); moat is narrow |
| Willingness to pay & unit economics (15%) | 4/5 | high | Real payment, LTV ≈ €2.3k vs near-zero CAC; price is far below value, but competitors anchor at ~€50/firm |
| Reachability / distribution (15%) | 4/5 | med | App Center + word of mouth already deliver ~8–9 new firms/month (estimate) at no cost; only 6 months of data, and no tested second channel |
| Founder fit (15%) | 4/5 | high | Built and runs the product, 3 days/week, freelance income as runway; gaps in sales/marketing and in time for scale |
| Risk profile (10%) | 2/5 | med | Single-platform dependency on Exact, which is bundling the same job into its own product |
| **Weighted total** | **3.6 / 5** | overall: med | No gate fired |

## 2. Riskiest assumptions

1. **Your matching stays clearly better than Exact's built-in Bank Agent, and firms keep paying for the difference.** This is critical because Exact offers the agent at no extra cost [2] and monitors over 100 million transactions a month to train it [1]. *For:* firms pay you today and churn is low, while Exact already markets the agent as standard. *Against:* you don't know how long the Bank Agent has been live for your customers, how good it is on messy cases, or how fast Exact is improving it (it shipped yet another agent in September 2026 [17]). Nobody has measured the gap.
2. **Acquisition keeps up at about 8–10+ new firms a month for 3 years without paid marketing.** You have 6 months of data from one channel (the App Center plus referrals). App-marketplace channels often flatten once the early adopters have found you. If new sign-ups stay flat at today's level, you end up around 236 firms (~€11.6k MRR at €49) after 3 years, not 408 (section 5.4).
3. **Firms will accept a higher price or a value-based price metric without churn going up.** At €49 flat per firm, the goal needs ~408 firms. At an average of ~€99 it needs ~202. *For:* the time saved is worth roughly €1,300–2,400 per bookkeeper per month in billable capacity (estimate, section 5.5). *Against:* Autoboeker charges €50 per firm including 200 bookings [5], and Exact's agent is free, so the price ceiling is set by alternatives, not by value.

## 3. 30-day validation plan

| # | Experiment | Assumption | Method | Cost | Duration | Pass / fail (set in advance) | Decision |
|---|---|---|---|---|---|---|---|
| 1 ★ start this week | **Head-to-head vs Bank Agent** | #1 | With permission, take last month's bank lines from 5 customer administrations (mix of small and large clients). Run them through Exact's Bank Agent and through your add-on. Count correct auto-matches, wrong matches and lines left for manual work, split by simple / partial / combined / wrong-reference. | €0 · ~12–16 h | 2 weeks | **Pass:** you correctly auto-match ≥ 15 pp more lines overall, or ≥ 2× as many of the messy cases, with no more wrong matches. **Fail:** gap < 5 pp. | Pass → go all-in and use the numbers in your App Center listing. Fail → don't quit freelance; reposition on what Exact doesn't do (see Pivot options in 5.3) |
| 2 | **Customer and churn calls** | #1, #3 | Call 8–10 active customers and every firm that churned. Ask: did you try the Bank Agent, what would you do if we disappeared, how many bookkeepers and administrations use it, what would you pay for a tier with X. | €0 · ~10 h | 2 weeks | **Pass:** ≥ 6 of 10 say they'd go back to manual or look for another add-on (not "Exact does it now"); churned firms didn't leave for the Bank Agent. | Fail → treat #1 as confirmed risk; prioritise differentiation over growth |
| 3 | **Price test on new sign-ups** | #3 | For new sign-ups only, replace €49 flat with tiers by number of administrations or bookkeepers (e.g. €49 up to 25 administrations, €99 up to 100, €179 above). Keep existing customers on €49 for now. | €0 · ~6 h | 30–60 days | **Pass:** new sign-ups ≥ 75% of the previous 3-month average and average new MRR per firm ≥ €80. | Pass → move existing customers with 3 months' notice (grandfather small firms). Fail → keep €49, add a paid "messy-case pack" or usage tier |
| 4 | **Referral push** | #2 | Email all 61 firms: one free month for both sides per referred firm. Add a short case study (firm name, hours saved) to the App Center listing. | ~€300 in free months · ~6 h | 30 days | **Pass:** ≥ 5 referred trials. | Pass → make it permanent. Fail → test a second channel (NOAB community, Accountancy Vanmorgen, Exact partner events) |
| 5 | **Get your own numbers straight** | #2 | Export monthly new sign-ups, churn and MRR per month since launch; tag each new firm by source. | €0 · ~3 h | 1 day | Not pass/fail: it decides which growth scenario in 5.4 you're in. | Use as the baseline for experiments 3 and 4 |

**This week:** run experiment 5 (half a day) so you know your real baseline, then start experiment 1 with three or four of your most engaged customers. Book the customer calls (experiment 2) in parallel. On "all-in": don't drop all freelance work on day one. If experiment 1 passes, go from 3 to 4 days a week and spend the new day on pricing, referrals and the App Center listing, not on features. Go fully full-time when MRR covers your personal monthly costs plus tax, or when you have 9–12 months of savings runway, whichever comes first. Your plan to wait for €20k MRR is very conservative, and waiting that long probably slows the growth that would get you there.

## 4. Idea brief & assumptions

```
Idea brief
- Problem: Matching incoming bank transactions to open sales invoices in Exact Online is time-consuming, especially partial payments, combined payments and wrong references.
- Customer: Dutch bookkeeping/administration firms (administratiekantoren) that keep client books in Exact Online.
- Solution: Exact App Center add-on that auto-matches bank lines to open invoices, including messy cases.
- Market & goal: Netherlands / bootstrapped lifestyle business, ~€20k MRR in 3 years, then full-time.
- Evidence so far: 61 paying firms at €49/month (~€3k MRR), ~2% monthly churn, ~12%/month growth for 6 months with no marketing; firms report saving 3–5 h per bookkeeper per week.
(Founder: developer, ~3 days/week on it alongside freelance work.)
```

**Assumptions made** (correct me if wrong; several change the numbers):
- "Grown about 12% a month" is read as the **customer base** growing ~12% net per month (≈31 firms six months ago → 61 now). With 2% churn, that means roughly 8–9 new firms a month at the moment (estimate). If you meant the *number of new sign-ups per month* grows 12%, your position is stronger than modelled here.
- "All-in" is read as dropping most or all freelance work to work on this full-time, earlier than your €20k MRR plan.
- Your personal monthly costs, savings runway and tax situation are unknown, so the full-time trigger is given as a rule, not a number.
- Gross margin ~93% (estimate): hosting, Exact developer subscription (~€15/month per country [9]) and payment fees. No revenue share to Exact was found [9].
- You haven't benchmarked against Exact's Bank Agent and don't know when it became available to your customers.
- Customers are mostly in the Netherlands. Belgium (also Exact Online) is not counted in the base case.
- "3–5 hours saved per bookkeeper per week" is customer-reported, not measured.

## 5. Findings

### 5.1 Problem

**Evidence**
- *Founder evidence (strongest):* 61 firms pay €49/month, churn ~2%/month, growth without marketing, and firms report 3–5 h saved per bookkeeper per week.
- Exact's own standard matching works on description and amount and can be switched on per bank journal [16]. Messy cases (partial, combined, wrong reference) are exactly where description-and-amount rules break, which fits why firms pay for your add-on.
- Several vendors now sell AI bank matching for Dutch accounting software and call out the same messy cases: Autoboeker lists partial payments, combined references, credit notes and payment plans [4]. Custom integrators charge €4,000–6,000 for integrations that include bank-statement matching and name partial payments and missing references as the hard cases [7]. Others spend money on this problem.
- Staff shortage is structural in the sector: a July 2026 NOAB survey says administration and tax offices increasingly outsource work, with staff shortage "by far the main reason" [12]. Offices invest in automation more than other sectors, and for 50% staff shortage is the main brake on productivity [13].
- Admin offices realise about €109 per client hour on average (agreed €101) [11], so every hour saved is billable capacity, not just a cost saving.

**Four factors**
- **Frequency:** daily to weekly, on every client administration with sales invoices.
- **Intensity:** 3–5 h per bookkeeper per week (founder-reported) ≈ €1,300–2,400 of billable capacity per bookkeeper per month (estimate: 3–5 h × €101–109 × 4.33 weeks). Wrong matches also corrupt open-items lists and debtor follow-up.
- **Current spend:** firms already pay for you, for Autoboeker (€50/firm/month [5]) and for custom integrations [7]. Exact now bundles a Bank Agent into the subscription [2].
- **Workarounds:** manual matching in Exact, matching rules, Excel exports, client calls to ask "what's this payment?". Autoboeker even builds a client-question flow for unmatched lines [4].

**Who doesn't have the problem:** one-person firms with a few small clients (low volume), firms on other packages (Twinfield, SnelStart, Moneybird), and businesses with mostly card/PSP payments (handled by tools such as Combidesk's Mollie/Stripe modules [8]).

**What would change the score:** a measured time saving (experiment 1) would raise confidence. If the Bank Agent turns out to handle messy cases well, the *problem* stays real but stops being *yours to solve*. That shows up in competition and risk, not here.

Score: 8/10 (→ 4/5) · Confidence: high
Key assumptions: customer-reported time savings are roughly right
Sources: [1] [4] [7] [11] [12] [13] [16]

### 5.2 Audience & beachhead

| Segment | Pain | Current alternative | Willingness to pay | Reachability for you | Main objection |
|---|---|---|---|---|---|
| **Small and mid-sized admin offices (2–15 bookkeepers) on Exact Online, NL** | High: many client administrations, lots of B2B invoices with messy payments (*evidence: your customers*) | Manual matching, Exact rules, Bank Agent | Proven at €49 (*evidence*); higher tiers untested (*assumption*) | Very good: App Center + referrals already work (*evidence*) | "Exact does this now" |
| Larger offices (25+ FTE) | High volume, but often own processes, IT policies | Same, plus in-house automation, enterprise tools | Higher in absolute terms (*assumption*) | Weaker: need demos, security reviews (ISO 27001/SOC 2, DPA). Autoboeker targets them with a separate plan [5] | Security/compliance, procurement |
| One-person firms (eenpitters) | Lower: few clients, lower volume | Manual | Low; €49 may already be steep (*assumption*) | Good via App Center | "Not worth it for my volume" |
| Belgian bookkeeping firms on Exact Online | Similar job (*assumption*); Exact calls itself "an important player" in Belgium [3] | Manual / Exact | Unknown | Same App Center, different country instance (needs separate registration [10]) | Different bank formats/structured references (*assumption*) |

**Beachhead:** stay with small and mid-sized Dutch admin offices on Exact Online. It's where your evidence, channel and product are, and you're far from saturating it (61 of an estimated 3,000–6,000 firms). Belgium is the most natural second market, because the platform is the same.

Score: 4/5 · Confidence: high
Key assumptions: the 61 customers are mostly in this segment
Sources: [3] [5] [10]

### 5.3 Competitors, alternatives & moat

| Alternative | What it offers | Price | Positioning | Weaknesses / notes |
|---|---|---|---|---|
| **Exact Bank Agent** (built-in) | AI agent that processes bank transactions and links payments to sales and purchase invoices and the right ledger [1] | Included: "AI-agents come standard" [2] | Platform owner, used by >10,000 accountants [2] | Unknown how well it handles partial/combined/wrong-reference payments; no public accuracy figures for it [1] |
| Exact standard matching | Rule-based automatic matching on description and amount, toggle per bank journal [16] | Included | Default | Breaks on exactly the messy cases you target |
| **Autoboeker** | AI bank matching for Exact Online, Twinfield and SnelStart; partial and combined payments; confidence thresholds; unmatched lines become client questions; also invoice processing [4][5] | €50/month per firm incl. 200 bookings, then €0.20/booking; custom pricing for 25+ FTE [5] | Multi-package "AI bookkeeping" for offices | Newer (SOC 2/ISO 27001 "in progress" [5]); no customer numbers public; processes roughly daily [5] |
| Boekie | AI bookkeeper connected to Exact Online, processes bank lines and invoices, reconciliation in higher tier [6] | €49–299/month (sources conflict) [6] | Aimed more at SMEs than at offices | Broader product, less focused on offices' matching workflow |
| Nance | Bank-transaction matching for Exact Online, Twinfield, Moneybird, Xero (from search; not verified on its own site) | Not public | Not verified | Not verified |
| Custom integrators (e.g. OpenKlauw) | Bespoke AI integrations including bank matching [7] | €4,000–8,000 one-off + €100–300/month [7] | Custom builds | Expensive, not a product |
| PSP matching modules (Combidesk) | Matching for Mollie/Stripe payouts in Exact [8] | See listing | Adjacent (PSP payments, not bank transfers) | Different job |
| **Status quo** | Manual matching by bookkeepers | Staff time | Default | Costly in a tight labour market [12] |

**Wedge:** Exact-only depth on the hard cases, bought by bookkeeping offices through the App Center, at a price that's a rounding error against the time saved. Retention (2%/month) suggests the wedge is real *today*.

**Moat:** narrow, and it would mostly have to be built.
- Network effects: none.
- Switching costs: low to moderate. Per-client matching rules and learned patterns, plus bookkeeper habits. Worth building on purpose (per-client history, audit trail, client-question workflow).
- Cost advantage: you're cheap to run (solo, ~93% margin, estimate), but so are competitors.
- Intangibles: App Center reviews and ranking, word of mouth among offices, a year's head start on edge cases. Real but copyable.
- Efficient scale: partly. A niche this size supports few dedicated players, but Autoboeker is already one.

**What stops a well-funded competitor from copying this in 12 months?** Honestly, not much. Autoboeker already offers the feature set at the same price, and Exact owns the platform. For a lifestyle goal that's survivable (many good small SaaS businesses have no moat), but it means your edge must be maintained through quality and focus, and measured.

**Pivot options if experiment 1 fails** (if the Bank Agent turns out to match as well as you do): (a) go multi-package (Twinfield, SnelStart) where there may be no bundled agent; (b) move up the workflow, e.g. client-question handling for unmatched lines, debtor follow-up, or month-end checks for offices; (c) Belgium, if the Bank Agent there is weaker on Belgian structured references (assumption to check).

Score: 3/5 · Confidence: med
Key assumptions: Bank Agent quality on messy cases is unknown; Nance not verified
Sources: [1] [2] [4] [5] [6] [7] [8] [16]

### 5.4 Market size

| Level | Method | Value |
|---|---|---|
| TAM (NL accountancy, admin & tax firms) | CBS SBI 692 firm count | ~37,200 firms in Q3 2026 [14] (incl. tax advisers, auditors and many one-person firms; 31,490 in 2016 [15]). At €588/yr ≈ €21.9M (estimate, upper bound; most don't fit) |
| SAM (firms doing client bookkeeping in Exact Online with enough volume) | Exact claims >10,000 accountants as customers [2][3] (unclear if people or firms). Assume 3,000–6,000 firms with recurring sales-ledger volume (estimate) | €49/month: €1.8–3.5M/yr; at a blended €90/month: €3.2–6.5M/yr (estimate) |
| SOM (3 years) | Simulation from 61 firms, 2% churn, ~8 new firms/month today (estimate) | see scenarios below |

**3-year scenarios** (estimate; customers after 36 months → MRR at €49 / at blended €79 / at blended €99):

| Scenario | Assumptions | Firms at 36 mo | MRR @ €49 | @ €79 | @ €99 |
|---|---|---|---|---|---|
| Low | Bank Agent bites: new firms fall to 4/month, churn 3.5% | ~106 | €5.2k | €8.4k | €10.5k |
| Base A | New firms stay flat at ~8/month, churn 2% | ~236 | €11.6k | €18.7k | €23.4k |
| Base B | New firms grow 5%/month for a year, then flat | ~380 | €18.6k | €30.0k | €37.6k |
| High | New firms keep growing 12%/month for a year, then flat | ~750 | €36.8k | €59.3k | €74.3k |

**Fit with the goal:** €20k MRR needs ~408 firms at €49 (7–14% of the estimated SAM) or ~202 firms at €99 (3–7%). At today's price, only Base B (just short) or High gets there. With an average price around €80–100, even Base A reaches the goal. **Pricing is the biggest lever you control, more than acquisition.** Growth drivers: structural staff shortage [12][13] and offices automating. Headwind: Exact bundling AI agents into the base product [2][17]. Upside not counted: Belgium and other packages.

Score: 3/5 · Confidence: low (Exact's firm count and the true sign-up trend are uncertain)
Key assumptions: 3,000–6,000 firms in SAM; 8 new firms/month baseline
Sources: [2] [3] [12] [13] [14] [15] [17]

### 5.5 Pricing & unit economics

| Model | Value metric | Fit | Note |
|---|---|---|---|
| Flat per firm (current, €49) | Firm | Simple, proven | Leaves most value on the table with larger offices; needs ~408 firms for goal |
| **Tiered per number of administrations (recommended to test)** | Client administrations connected | Grows with the office's value; small firms stay at €49 | e.g. €49 ≤ 25 admins, €99 ≤ 100, €179 above (estimate; test in experiment 3) |
| Per bookkeeper / seat | Bookkeeper | Maps to "3–5 h per bookkeeper" | Offices may share logins to avoid seats |
| Usage (per matched line) | Transactions | Like Autoboeker's €0.20 over 200 [5] | Fair, but unpredictable bills annoy offices |

**Anchors:** competitors cluster at ~€50/firm (Autoboeker [5], Boekie's entry tier [6]); Exact's agent is included [2]. The value is ~€1,300–2,400 of billable capacity per bookkeeper per month (estimate, 5.1). So the ceiling is set by alternatives, not by value. That's why the price test must be on *new* sign-ups and per *administration volume*, where small firms don't feel it.

**Unit economics (estimates):**
- Gross margin ≈ 93% (hosting, Exact developer subscription ~€15/month per country [9], payment fees).
- Churn 2%/month → expected lifetime ≈ 50 months. That's at the good end for B2B SMB SaaS, where 2.5–5% monthly is "good" and < 1.5% "great" [18].
- LTV ≈ €49 × 0.93 × 50 ≈ **€2,280**.
- Max affordable CAC (LTV / 3, a common rule of thumb) ≈ **€760**.
- Actual CAC today ≈ €0 in cash (organic). LTV/CAC is effectively unbounded. Even a paid channel at a few hundred euros per firm would work.

**Recommendation:** keep €49 as the entry tier, add volume tiers for new sign-ups, and grandfather existing customers for 3–6 months before moving them. Change course if new sign-ups drop below 75% of baseline.

Score: 4/5 · Confidence: high
Key assumptions: ~93% margin; churn holds at ~2%
Sources: [2] [5] [6] [9] [18]

### 5.6 Channels & break-even demand

| Channel | Status | Benchmark / evidence | Break-even need | Verdict |
|---|---|---|---|---|
| **Exact App Center + word of mouth** | Working: ~8–9 new firms/month (estimate) at €0 cash | Founder data, 6 months | To hit €20k at €49 in 36 months, you need roughly 15 new firms/month on average (estimate, from simulation) | **Realistic** at a higher price (Base A needs ~8/month at €99); **stretch** at €49 |
| Referral program (to add) | Not tried | 61 happy firms; offices talk to each other | ≥ 5 referred trials/month | Unknown, cheap to test (exp. 4) |
| Sector community and media (NOAB, Accountancy Vanmorgen, Exact partner events, LinkedIn) | Not tried | No benchmark found for this niche | A case study or webinar that brings 3–5 trials pays for itself within a month at €760 max CAC | Plausible; a slow signal (1–3 months) |
| Paid search ("afletteren Exact Online") | Not tried | Low search volume niche (assumption) | — | Low priority |

**Break-even funnel (example, estimate):** spending €760 to win one firm is affordable. A webinar costing ~€500 in time and promotion that brings 20 office sign-ups → 30% trial (6) → 50% paid (3) gives CAC ≈ €170, well inside the limit. You don't need paid ads. You need a second organic channel in case the App Center flattens.

Score: 4/5 · Confidence: med (combined with 5.2)
Key assumptions: App Center growth continues; sign-up source tagging (exp. 5) confirms it
Sources: founder data; [18]

### 5.7 Risks

| Risk | Group | Likelihood | Impact | Mitigation |
|---|---|---|---|---|
| Exact's Bank Agent gets good enough on messy cases | Market / platform | **Med–high** | **High** | Measure the gap (exp. 1), publish it, focus R&D on what the agent gets wrong; build workflow around matching (client questions, audit trail) |
| Exact changes API, App Center terms or ranking, or delists | Platform | Low–med | High | Read the developer and App Center terms now; keep a direct sales path (own site, referrals); diversify (Twinfield/SnelStart, Belgium) over 12–24 months |
| App Center growth flattens | Market | Med | Med–high | Referral program, community content, case studies (exp. 4) |
| Price stuck at ~€50 by Autoboeker and free agent | Financial | Med | Med | Volume tiers for larger offices, where value is highest (exp. 3) |
| Wrong auto-matches corrupt client open-item lists | Operational / legal | Low–med | Med | Confidence thresholds, review queue, audit log, clear liability clause in terms |
| GDPR: you process bank data of the firms' clients | Legal | Med (larger offices will ask) | Med | Data processing agreement (verwerkersovereenkomst), EU hosting, security page; ISO 27001 later only if larger offices demand it (Autoboeker is pursuing it [5]) |
| Rate limits (60/min, 5,000/day per company, app combo) as volume grows | Operational | Low | Low–med | Batch and cache; limits are per company administration [10] |
| Solo founder: support load, illness, bus factor | Founder | Med | Med | Self-serve onboarding, docs, status page; by ~€10k MRR budget for part-time support |
| Leaving freelance too early, with income gap | Financial / founder | Med | Med | Staged move: 3→4→5 days, triggered by MRR ≥ personal costs or 9–12 months runway |

**Top 3 mitigations:** (1) run the Bank Agent benchmark and repeat it every quarter: it's your early-warning system. (2) Start a second channel (referrals) before you need it. (3) Plan a second platform or country within 18 months so Exact isn't the only door.

**Riskiest assumption:** your edge over Exact's included Bank Agent holds. Next: acquisition doesn't flatten; firms accept higher tiers.

Score: 2/5 · Confidence: med
Sources: [1] [2] [5] [10]

### 5.8 Lean Canvas

| Block | Content |
|---|---|
| Problem | Matching bank lines to open invoices in Exact Online eats 3–5 h per bookkeeper per week; partial, combined and wrong-reference payments break standard rules |
| Customer segments | Small and mid-sized Dutch admin offices on Exact Online (beachhead); later Belgian offices and larger offices |
| Unique value proposition | "The messy payments Exact can't match, matched for you": measurably more auto-matched lines than the built-in agent (to be proven, exp. 1) |
| Solution | Exact App Center add-on with AI/rule matching for partial, combined and wrong-reference payments |
| Channels | Exact App Center, word of mouth, referrals (to add), sector community (to test) |
| Revenue streams | Monthly subscription, €49 per firm today; volume tiers (to test) |
| Cost structure | Founder time, hosting, Exact developer subscription (~€15/month [9]), payment fees; ~93% gross margin (estimate) |
| Key metrics | New firms/month by source, monthly churn, auto-match rate vs Bank Agent, average MRR per firm |
| Unfair advantage | None yet in a strict sense. A year of edge-case know-how, App Center reviews and happy-customer referrals are a head start, not a moat |

## 6. Stress test

Critics: a skeptical first customer (owner of a 6-person admin office) and a skeptical friend who knows the Exact ecosystem.

1. **"Exact says the Bank Agent comes standard. Why would I keep paying you €49?"** ✗ Can't answer with evidence yet. Firms pay today, but nobody has measured the gap. → Experiment 1.
2. **"What stops a well-funded competitor from copying this within 12 months?"** ~ Little. Autoboeker already offers similar matching at €50 across three packages [4][5]. Your defence is focus and quality on edge cases, App Center reputation and support. That's enough for a lifestyle business only if you keep measuring and improving.
3. **"What if Exact changes its API terms or pushes you down in the App Center?"** ~ Today the cost of being on the platform is low (~€15/month developer subscription, no revenue share found [9]), but you're 100% on one platform. Diversification is a plan, not a fact.
4. **"Will App Center and word of mouth keep bringing 8+ firms a month for 3 years?"** ✗ Only 6 months of data, from one channel. → Experiments 4 and 5.
5. **"Would firms pay more than €49?"** ✗ Untested. The value math says yes, but competitors anchor at €50. → Experiment 3.
6. **"Does it really save 3–5 hours a week, or is that what happy customers say?"** ~ Customer-reported, consistent with retention, not measured. Experiment 1 can measure lines no longer touched by hand.
7. **"What happens when your tool matches a payment to the wrong invoice?"** ~ Depends on your confidence thresholds, review queue and audit trail. Make sure the terms limit liability and the UI shows why a match was made.
8. **"You handle my clients' bank data. Where's your data processing agreement and security policy?"** ✗ Not known from the brief. Larger offices will ask. A DPA and a security page are cheap. Certification can wait.
9. **"Can one developer support 400 offices and keep up with Exact's changes?"** ~ Possible with self-serve onboarding and good docs, but plan for part-time support help by around €10k MRR.
10. **"Is €20k MRR in 3 years realistic, and why wait that long to go full-time?"** ✓ The arithmetic works in the base case if the average price rises to ~€80–100 (section 5.4); at €49 flat with flat acquisition you'd land near €11.6k. Waiting for €20k before going full-time probably slows the growth that gets you there.

**Count: 1 ✓, 5 ~, 4 ✗** (the ✗s map to experiments 1, 3 and 4/5, plus a DPA you can write this month)

## 7. Sources

[1] Exact – "Work more efficiently and improve your insight" (AI agents, Bank Agent), exact.com, accessed 2026-12-02: https://exact.com/about-us/artificial-intelligence
[2] Exact – Products page ("Powerful AI-agents and Exact AI Assistant come standard"; "More than 10,000 accountants rely on Exact"), accessed 2026-12-02: https://www.exact.com/products
[3] Accountancy Vanmorgen – Exact Online partner page (sponsored; "ruim 10.000 accountants als klant", also Belgium), 2025-11-27: https://www.accountancyvanmorgen.nl/partner/exact-online/
[4] Autoboeker – AI bankmatching voor Exact Online, Twinfield en SnelStart, accessed 2026-12-02: https://autoboeker.nl/oplossingen/ai-bankmatching
[5] Autoboeker – Veelgestelde vragen (pricing €50/office incl. 200 bookings, €0.20 extra; SOC 2/ISO 27001 in progress), accessed 2026-12-02: https://autoboeker.nl/veelgestelde-vragen
[6] Capterra – Boekie pricing & features, 2026: https://www.capterra.com/p/10041630/Boekie/
[7] OpenKlauw – AI + Exact Online: boekhouding en facturatie automatiseren [2026]: https://openklauw.nl/blog/ai-exact-online-boekhouding
[8] Exact App Store – Mollie aflettermodule (Combidesk): https://www.exact.com/app-store/mollie-aflettermodule-combidesk
[9] Apideck – Accounting API pricing guide (Exact Online ~€15/month per country site, checked Oct 2026): https://www.apideck.com/accounting-api-pricing ; Exact developer page (subscription required for App Store listing): https://www.exact.com/app-store/developer
[10] Apideck – The complete guide to Exact Online API integration in 2026 (rate limits, app review): https://dev.to/apideck/the-complete-guide-to-exact-online-api-integration-in-2026-529c
[11] Accountant.nl – Administratiekantoren realiseren meer per uur dan afgesproken (€101 agreed / €109 realised), Oct 2026: https://www.accountant.nl/nieuws/2026/10/administratiekantoren-realiseren-meer-per-uur-dan-afgesproken-accountants-evenveel/
[12] Accountant.nl – Administratiekantoren moeten door personeelstekort steeds vaker werk uitbesteden (NOAB survey, 90 offices), 2026-07-15: https://www.accountant.nl/nieuws/2026/7/administratiekantoren-moeten-door-personeelstekort-steeds-vaker-werk-uitbesteden/
[13] Accountancy Vanmorgen – Accountants maken meeste werk van automatisering als oplossing personeelstekort, 2025-05-30: https://www.accountancyvanmorgen.nl/2025/05/30/accountants-maken-meeste-werk-van-automatisering-als-oplossing-personeelstekort/
[14] Searchlab – Accountancy & financieel advies marketing statistieken 2026 (37,200 SBI 692 firms, Q3 2026): https://searchlab.nl/statistieken/accountancy-financieel-advies-marketing-statistieken-2026
[15] Accountancy Vanmorgen – Stevige groei aantal eenpitter accountants- en administratiekantoren (31,490 firms), 2016-08-29: https://www.accountancyvanmorgen.nl/2016/08/29/stevige-groei-aantal-eenpitter-accountants-en-administratiekantoren/
[16] Exact – Samenvatting Exact PSD2-bankkoppeling voor Rabobank, voor accountants (automatic matching and processing toggle per bank journal): https://files.exact.com/static/web/pdf/NL-Samenvatting-Exact-PSD2-bankkoppeling-voor-Rabobank-en-Rabo-BoekhoudKoppeling-voor-accountants.pdf
[17] Accountancy Vanmorgen – Exact lanceert AI-agent voor financiële analyses, 2026-09-03: https://www.accountancyvanmorgen.nl/2026/09/03/exact-lanceert-ai-agent-voor-financiele-analyses/
[18] Lenny's Newsletter – What is good monthly churn (B2B SMB: 2.5–5% good, < 1.5% great), 2022-02-08: https://www.lennysnewsletter.com/p/monthly-churn-benchmarks

*Notes on sources:* Exact's firm count is a vendor claim, and it's unclear whether it counts people or firms. Autoboeker's and Boekie's details are self-reported by those vendors. Nance came up in search but wasn't verified on its own site. No public accuracy data for Exact's Bank Agent was found. Scenario figures are my own simulation, marked as estimates.
