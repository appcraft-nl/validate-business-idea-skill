> **Example output** of the `validate-business-idea` skill, generated on 2026-12-02 (Claude Opus 5.5, with web search).
> Mode: full. The idea and founder details are made up for the example.
>
> **Prompt:**
> I'm a certified food-safety (HACCP) auditor in the Netherlands. For the last 10 months I've run a manual service that keeps the mandatory HACCP logbooks for small independent bakeries: they send photos and temperature readings via WhatsApp, I keep everything in a spreadsheet and send them an inspection-ready report each month. 38 bakeries pay €65/month, only 2 have cancelled, and 41 more are on a waitlist after the regional bakers' association mentioned me in its newsletter; the association has offered to promote it to its ~1,900 members. I want to turn this into proper software so I can serve about 300 bakeries (~€20k/month) within 3 years, bootstrapped, no investors. I can build it together with a freelance developer, have €30k saved and can work on it full-time. Should I do this?
>
> Prices, figures and sources are a December 2026 snapshot and will go out of date.

---
# Idea validation: Done-for-you HACCP logbooks for independent bakeries

2026-12-02 · Mode: full · Market: Netherlands (Dutch-speaking independent bakeries) · Goal: bootstrapped lifestyle business, ~300 bakeries / ~€20k MRR within 3 years

## 1. Verdict: Go if…

The demand is proven: 38 bakeries have paid €65/month for 10 months, only 2 have left, 41 more are waiting, and the bakers' association wants to promote you. That is stronger evidence than almost any idea gets before software is written. What isn't proven yet is that software can cut **your time per bakery** far enough (to roughly ≤ 20 minutes a month) to serve 300 without losing the "I don't have to think about it" value they pay for, and that the association channel produces paying customers at the pace 300 needs (~9 new bakeries a month). **Go if** within the next 30–45 days (a) at least 20 of the 41 waitlisters pay, (b) the association mailing brings in ≥ 40 paid sign-ups, and (c) a cheap automation prototype gets you to ≤ 20 min per bakery per month across 10–15 bakeries. Build the internal back office, not a bakery-facing app: the apps already exist at €20–35 a month, and your customers chose you over them.

| Dimension | Score | Confidence | Why |
|---|---|---|---|
| Problem severity (20%) | 4/5 | high | Legally required, daily/weekly chore, NVWA fines; 38 bakeries pay €65/month and churn is ~1%/month (estimate) |
| Market size vs goal (10%) | 3/5 | med | 300 bakeries ≈ 9% of ~3,200 artisan bakery shops, in a shrinking sector; base case reaches the goal only with a price rise or adjacent segments |
| Competition, differentiation & moat (15%) | 4/5 | med | Cheap DIY apps exist, but no done-for-you rival found; clear wedge (WhatsApp + certified auditor); narrow moat (trust, association, record history) |
| Willingness to pay & unit economics (15%) | 4/5 | med | Proven payment at €65 with headroom (FoodDocs $79–299/site); delivery cost at scale is unmeasured |
| Reachability / distribution (15%) | 4/5 | med | Association offers its ~1,900-member list; one mention produced 41 sign-ups. But 300 needs ~17% of that list, and the channel is borrowed |
| Founder fit (15%) | 4/5 | high | Certified HACCP auditor who already runs the service, full-time, €30k. Gap: has not built or managed software before |
| Risk profile (10%) | 3/5 | med | Runway vs. build cost, scaling the human review, liability, channel concentration: all medium, all with mitigations |
| **Weighted total** | **3.8 / 5** | overall: med | No gate fired. Below 4.0 and the riskiest assumption is untested → Go if… |

## 2. Riskiest assumptions

1. **Software can cut your time per bakery to ≤ ~20 min/month while bakeries keep sending WhatsApp photos.** This decides whether 300 is possible for one person (plus maybe a part-time assistant). Evidence for: much of the work (collecting, typing readings into a spreadsheet, chasing missing entries, formatting a report) is mechanical. Evidence against: none yet, and no measurement of today's minutes per bakery exists. If the time goes into judgment (checking photos, spotting deviations, advising), software helps less and you will need staff sooner.
2. **The association channel converts at roughly 2% or better, repeatedly.** For: one newsletter mention produced 41 waitlist sign-ups (*evidence*, founder-reported). Against: a waitlist is interest, not payment. "~1,900 members" for a *regional* association is large next to ~3,200 artisan bakery shops nationally [1], so the number of independent bakeries actually on that list needs checking.
3. **€30k plus current revenue covers the build and your living costs until revenue does.** Today's revenue is €2,470/month (38 × €65). A custom-built MVP (a first basic version) at a typical freelance rate of €94/h [10] would cost roughly €23.5k–37.6k for 250–400 hours (*estimate*), which is all of your savings.

## 3. 30-day validation plan

| # | Experiment | Assumption tested | Method | Cost | Duration | Pass / fail (set in advance) | Decision |
|---|---|---|---|---|---|---|---|
| 1 | **Time audit** (start this week) | #1 | Log every minute spent per bakery (Toggl or a column in your sheet) for 2–4 weeks, tagged: collecting / data entry / chasing / reviewing / report / advice | €0, ~2 h | 2–4 weeks | Not pass/fail: produces your baseline and shows which tasks to automate | If "reviewing + advice" is > 50% of the time, plan for an assistant earlier and automate less |
| 2 | **Convert the waitlist, with a price test** | #2, pricing | Send all 41 a start date and a payment link (SEPA direct debit, e.g. Mollie). Randomly offer half €65 and half €79 | ~€50, 6 h | 14 days | Pass: ≥ 20 of 41 pay. Price: if €79 converts at ≥ 80% of the €65 rate, €79 becomes the new-customer price | < 10 pay → the waitlist is soft. Don't count on the association channel until experiment 3 passes |
| 3 | **Association mailing as a pre-sale** | #2 | Agree a member offer with the association (e.g. member price or first month free). Sign-up page with a SEPA mandate and a start date (phased onboarding if you hit capacity). Also ask how many of the 1,900 are independent bakeries with their own production | €0–300, 10 h | 30 days after the mailing | Pass: ≥ 40 paid or mandated sign-ups (≈ 2% of 1,900, the same rate as the first mention but with payment). Fail: < 20 | Pass → 300 in 3 years is on track. Fail → reset the goal to ~120–150 bakeries, or add a second channel (suppliers, Flanders, butchers) before building |
| 4 | **No-code automation prototype** | #1, #3 | For 10–15 bakeries: WhatsApp Business API through a provider, readings and photos landing in Airtable or a database, automatic reminders for missing entries, report generated from a template. Measure minutes per bakery against experiment 1 | €500–2,000 + 40–60 h of your time or a few freelance days | 4–6 weeks (one monthly report cycle) | Pass: ≤ 20 min per bakery per month and no late or wrong reports. Fail: > 40 min | Pass → commission the proper build with this scope. Fail → find out where the time goes. The answer may be an assistant at ~€20–25/h, not more code |
| 5 | **Liability and contract check** | Risk register | Ask your insurer for professional liability cover for record-keeping. Have the terms state that the bakery stays responsible for food safety; you keep and report the records | €0–750 | 2 weeks | Pass: insurable at a cost < ~5% of revenue | Fail → change the service wording ("record-keeping and reporting", not "compliance guaranteed") before scaling |

**This week:** start the time audit (experiment 1) and send the waitlist its payment links (experiment 2). Then call the association to agree the mailing (experiment 3). Ask for the timing, a member offer, and how many of their members are independent bakeries. Don't brief the freelance developer on a full build until experiments 1 and 4 have told you what actually takes your time. Onboarding the waitlist first matters for your finances too: 79 bakeries × €65 ≈ €5,100/month, which roughly halves the pressure on your savings.

## 4. Idea brief & assumptions

```
Idea brief
- Problem: Small independent bakeries must keep HACCP / hygiene-code logbooks (temperatures, cleaning,
  checks) and be able to show them to the NVWA. They lack the time and the habit.
- Customer: owner-operators of independent (artisan) bakeries in the Netherlands
- Solution: done-for-you logbook service. Bakeries send photos and readings via WhatsApp; a certified
  auditor keeps the records and sends a monthly inspection-ready report. Plan: turn it into software.
- Market & goal: Netherlands / bootstrapped, ~300 bakeries ≈ €20k/month within 3 years
- Evidence so far: 38 paying at €65/month for 10 months, 2 cancellations, 41 on a waitlist after one
  association newsletter mention, association offering promotion to ~1,900 members
(Assumed: see below)
```

**Assumptions made (please correct any that are wrong):**
- Your current time per bakery is unknown. The capacity maths assumes 45–90 min per bakery per month today (*assumption*), which means roughly 90–180 bakeries if you work full-time manually.
- Your personal living cost is roughly €3,000–3,500/month (*assumption*). It drives the runway maths.
- Churn: 2 cancellations over about 200 customer-months (if the base grew steadily from 0 to 40) ≈ 1%/month (*estimate*, range 0.5–1.5%).
- The association's ~1,900 members are mostly bakery businesses or shops in your reach (*unverified*, see riskiest assumption 2).
- "Proper software" means you keep running the service, with software doing the mechanical work. If you meant a self-serve app that bakeries use without you, see §5.3: that changes the price and competition picture a lot.
- Pricing is per bakery business. Multi-shop bakeries may need per-location pricing (competitors charge per location [4][5]).

## 5. Findings

### 5.1 Problem

**Evidence:**
- Every food business in the Netherlands must work to a food safety plan based on HACCP principles, either its own or an approved sector hygiene code [2][3]. The NVWA (the Dutch food safety authority) checks whether you follow it [2].
- For bakeries this is the NBC *Hygiënecode voor de Brood- en Banketbakkerij* (2008 edition) [11]. NBC material for bakers includes temperature registration sheets (cold store ≤ 7 °C, freezer ≤ −18 °C) and weekly registration of product core temperatures [11]. The NVWA's own checklist asks whether perishable food temperatures are measured *and recorded* [12].
- Fines are real but moderate. Court rulings found in search mention a €525 fine for a hygiene violation at a firm with fewer than 50 staff (2014), a €2,500 base fine for a category-3 violation (2023), and €7,500 for a repeat offence [13]. *(From search-result summaries. The full rulings could not be opened.)* The NVWA can also issue warnings and corrective measures [14].
- Artisan bakers are short of time and staff. NBC lists labour shortage as the sector's #1 long-term issue and says bakeries increasingly close on some days for lack of staff [1].
- **Workarounds and current spending:** paper lists and DIY apps (Rmoni, traqfood, Hygiënecode Online, KitchenNmbrs) exist at €20–55 per location per month [4][5][6][7]. Your 38 customers pay €65 for you to do it *instead*. That is the strongest signal: they pay a premium over cheaper DIY tools to not do it themselves (*evidence*).

**Four factors:** frequency: daily or weekly · intensity: medium (fines and inspection stress, a few hours a month of admin) · current spend: yes, €65/month to you, €20–55 for apps · workarounds: paper lists, spreadsheets, apps that go unused.

**Who doesn't have the problem:** industrial bakeries with their own QA staff and certification schemes; supermarket in-store bakeries, which come under the retailer's systems; bakers who are disciplined with paper lists and don't mind the work.

**Severity: 8/10.** It would rise to 9 with evidence that bakeries tried apps and gave up (ask your customers), and fall if churn rises once the novelty fades.

Score: 8/10 (→ 4/5) · Confidence: high
Key assumptions: your customers' reasons for buying are "not having to do it" and "inspection peace of mind", not just your personal relationship with them.
Sources: [1][2][3][4][11][12][13][14]

### 5.2 Audience & beachhead

| Segment | Pain | Current spend / alternative | Willingness to pay | Reachability for you | Main objection |
|---|---|---|---|---|---|
| **Owner-run independent bakeries, 1–3 shops, member of the regional association** | High: owner does the admin after early shifts (*evidence*: 38 customers) | Paper lists, sometimes an app | €65/month proven (*evidence*) | Very high: association newsletter, word of mouth, your auditor network (*evidence*) | "Can I trust someone else with my logbook?" (already overcome for 38) |
| Independent bakeries outside the association / other regions | Same | Same | Probably similar (*assumption*) | Medium: no ready channel; national trade media (Bakkerswereld), suppliers' field reps | Don't know you |
| Adjacent food crafts: butchers, ice-cream makers, lunchrooms, cheese shops | Same type of logs, different hygiene codes (*assumption*) | Apps like Rmoni through the Vakcentrum deal [4] | Unknown | Low today | Needs separate code knowledge per sector |
| Flemish bakeries (Belgium) | Comparable: FAVV sector guide G-026 for bakeries [15] | Unknown | Unknown | Low: other regulator, other association | Different rules and inspection culture |

**Beachhead:** owner-run independent bakeries reachable through the association. Pain, proven willingness to pay and a ready channel all point there. Adjacent segments are the second step if the association list saturates before 300.

Score: 5/5 beachhead attractiveness · Confidence: high
Key assumptions: the members match the profile of your current customers.
Sources: [1][4][15]

### 5.3 Competitors, alternatives & moat

| Alternative | What it is | Price (verified where linked) | Positioning | Weakness for your customer |
|---|---|---|---|---|
| **Status quo: paper lists / own spreadsheet** | NBC registration sheets | Free (code purchase) | Default | Has to be done daily by a tired owner; gaps appear before an inspection |
| **Vakcentrum Rmoni** (by Gullimex) | DIY digital hygiene checklists plus optional wireless temperature loggers | €28/location/month, €20.50 for Vakcentrum members; loggers €3.50/month each; starter kits €585–1,099 (Jan 2026) [4] | Food specialty retail (CBL code), sold through a trade association deal | The bakery still has to do the work; based on the retail code, not the bakery code |
| **Hygiënecode Online** (Flexiwebs / HACCP Oplossing BV) | DIY HACCP registration app with reminders and modules, lists bakeries as a sector | Price not public; free download plus login [6] | Multi-sector | 7 App Store ratings, average 3.3 [6]; still DIY |
| **traqfood** | DIY HACCP app (French origin) with a bakery-pastry module | ~€20–35/month (App Store and third-party listings) [7] | Multi-sector, international | DIY, not Dutch-code specific |
| **KitchenNmbrs** | Food-cost tool with HACCP task management | €34.99–54.99/location/month (G2 listing) [8] | Restaurants | Built for restaurants; DIY |
| **FoodDocs** (Estonia) | AI-assisted HACCP plans and digital logs | ~$79–299/site/month (third-party listings; official page shows $250–299 for Professional) [9] | International SMB food businesses | DIY; English-first; priced higher |
| **Normec Foodcare** | Large audit, inspection and lab group with a HACCP registration app, mainly for chains (e.g. 3 unannounced audits/year at FEBO's 81 locations) [16] | Price not public | Chains, multi-site | Not aimed at single artisan bakeries; could move down-market |
| **Done-for-you competitor for small bakeries** | None found | n/a | n/a | n/a |

**What the gap means:** I found no one offering done-for-you logbook keeping to small bakeries. Possible reasons: the search missed local consultants (likely, since they rarely publish), or the model doesn't scale for larger players because it needs human time. Your own results (38 paying, 41 waiting) suggest the gap is real, not a sign of no demand.

**Wedge:** "You send a WhatsApp, I handle the rest, and you get an inspection-ready report signed off by a certified auditor." Bakeries don't learn an app. Trust comes from your credentials and the association's endorsement. Note that this wedge lives in the *service*. If you turn it into a self-serve app, you land in the €20–35 DIY market against Rmoni and others, and your €65 price and your differentiation both disappear.

**Moat:** *narrow, partly existing*:
- Switching costs: medium and growing. Months of logbook history sit with you, and a bakery won't move its records just before an inspection.
- Intangibles: auditor certification, trust, and the association relationship. This is the main moat, but the endorsement could be withdrawn or given to a competitor too (Vakcentrum did exactly this kind of deal with Rmoni [4]).
- Network effects, cost advantage, efficient scale: none, or only weakly (a regional market may only support one trusted provider).

**What stops a well-funded competitor from copying this within 12 months?** Not much technically. Rmoni or Normec could add a "we check your lists" tier. What slows them down is that the human part doesn't fit their software margins, and you would already hold the association relationship and the customers' history. For a €20k/month lifestyle goal, a narrow moat is acceptable. Lock in the association with a formal member deal.

Score: 4/5 · Confidence: med
Key assumptions: no hidden done-for-you rival in your region; the association stays exclusive in practice.
Sources: [4][5][6][7][8][9][16]

### 5.4 Market size

| Level | Method | Value | Source |
|---|---|---|---|
| TAM (NL bakeries, broad) | 5,713 KVK-registered bakers (1 Jan 2026) × €780/yr | ≈ €4.5M/yr (*estimate*; upper bound, includes home and industrial bakers) | [17] |
| TAM (NL artisan bakery shops) | 3,201 shops linked to artisan bakeries (1 Jan 2025) × €780/yr | ≈ €2.5M/yr (*estimate*) | [1] |
| SAM (reachable now) | ~1,900 association members × €780/yr | ≈ €1.5M/yr (*estimate*; member count unverified) | founder |
| SOM (3 years) | low 150 / base 250 / high 400 bakeries × €780 | €117k / €195k / €312k per year (*estimate*) | — |
| Goal | 300 × €65 × 12 | €234k/yr | founder |

Business counts differ by source: NOS cited 1,500–2,000 artisan bakers in 2019 [18], NBC counts 3,201 *shops* (Jan 2025) [1], KVK counts 5,713 registered bakers [17]. The shop count falls each year: −22% over 15 years, −98 shops between June 2024 and June 2025 [1]. Over 3 years that is roughly −9% (*estimate*). New urban sourdough-style bakeries partly offset the decline [1]. No useful top-down market report exists for this niche. Global "food safety software" reports are irrelevant at this scale.

**Fit with the goal:** 300 bakeries is about 9% of NL artisan bakery shops, or 15–20% of artisan bakery businesses. That share is ambitious but conceivable with an association endorsement. The base case (250 at €65 ≈ €16k/month) falls short of the goal. **250 bakeries at €79 ≈ €19.75k/month reaches it**, so the price test in experiment 2 matters as much as volume. The high case, or adding butchers, ice-cream makers or Flanders, gives headroom.

Score: 3/5 · Confidence: med
Key assumptions: the association list holds ≥ 1,000 real bakery businesses; prices hold or rise.
Sources: [1][17][18]

### 5.5 Pricing & unit economics

| Model | Value metric | Fit |
|---|---|---|
| **Flat monthly per bakery location (current)** | Locations | Simple, matches competitors' per-location pricing [4][9]. Recommended |
| Tiered: Basic (logbook + monthly report) / Plus (wireless sensors + alerts + pre-inspection check-up visit) | Locations + sensors | Good upsell. Loggers make temperature entry automatic [4] |
| Self-serve app at €20–30 | Locations | Competes head-on with Rmoni at €20.50–28 [4]. Not recommended |

**Price anchors:** the DIY apps sit at €20–55 [4][7][8], FoodDocs at $79–299 [9], and one fine costs €525–2,500 [13]. Your €65 for a done-for-you service is cheap relative to the value. Test €79 for new customers (experiment 2). Keep existing customers at €65 as a thank-you.

**Unit economics (all estimates):**
- Revenue €65/month. Direct non-labour costs at scale: hosting, database and tools ~€2–3, WhatsApp Business API messages ~€1–2 (Meta charges per message by country [19]), payment fees ~€0.50, insurance share ~€1 → **~€5–7/month**.
- Labour is the real cost. At 20 min/bakery/month, 300 bakeries ≈ 100 h/month, which one person can handle. At 60 min it's 300 h/month, about two people.
- Gross profit before labour ≈ €58/month. Lifetime at ~1% monthly churn is long, but planning on 36 months is prudent (SMB SaaS benchmarks run 3–7% monthly [20]; your customers churn far less, but over a shorter history). **LTV (lifetime value) ≈ €58 × 36 ≈ €2,100.**
- **Max affordable CAC (cost to win one customer)** ≈ LTV / 3 (a common rule of thumb) ≈ **€700**. Through the association, real CAC is likely tens of euros (a member discount or a free first month = €65). LTV/CAC is far above 3.
- **Build cost:** custom MVP at €94/h [10], 250–400 h ≈ €23.5k–37.6k (*estimate*). A no-code or low-code first version is ~€2–8k. This is why experiment 4 comes first.
- **At goal:** €19.5k/month revenue − ~€2k tools/API − ~€2.5k for a half-time assistant − ~€1k dev maintenance ≈ **€14k/month for you before tax** (*estimate*).

**Recommendation:** keep the flat per-location monthly price, test €79 for new customers, and add a sensor tier later. Change course if experiment 2 shows €79 cuts conversion by more than 20%.

Score: 4/5 · Confidence: med
Key assumptions: churn stays near current levels; labour per bakery can be brought down.
Sources: [4][7][8][9][10][13][19][20]

### 5.6 Channels & break-even demand

**What 300 in 3 years requires (estimate):** start at 38, average base ~170 over 3 years, ~1% monthly churn → ~60 bakeries lost along the way. You need ≈ 262 + 60 = **~320 new bakeries, ≈ 9 per month**.

| Channel | Benchmark / evidence | Required | Verdict |
|---|---|---|---|
| **Association newsletter + member deal** | One mention → 41 waitlist (≈ 2.2% of 1,900 if all received it; *evidence*, interest not payment) | ~17% of members over 3 years, e.g. ~2% per mailing × several mailings + referrals | **Stretch.** Realistic for 100–150 bakeries; 300 needs repeat campaigns and referrals |
| **Referrals from existing customers** | Bakers talk to each other at association meetings (*assumption*) | 2–3 per month | Realistic, but unmeasured. Add a referral incentive (one month free) |
| Bakery suppliers' field reps, trade media (Bakkerswereld), NBC network | None measured | 2–3 per month later | Untested; use it in year 2 |

Break-even funnel for the first association mailing:

```
1,900 members → 2% sign up with payment (38) → 90% still paying after month 3 (34)
CAC ≈ member discount (€65) + your time (~2 h) ≈ €100–200, far below the €700 maximum
```

The channel is cheap and fast: you will know within 30 days of a mailing (experiment 3). The constraint isn't acquisition cost. It's whether the list is big enough and whether you have the capacity to onboard.

Score: 4/5 · Confidence: med
Key assumptions: the association repeats promotion several times; members are actual bakery businesses.
Sources: founder data; benchmarks unavailable for this niche

### 5.7 Risks

| Group | Risk | Likelihood | Impact |
|---|---|---|---|
| Financial | Build cost (€23.5–37.6k custom, *estimate*) eats the €30k runway before revenue covers your living costs | Med–High | High |
| Operational | Human review doesn't shrink with software; you hit a ceiling at ~100–150 bakeries | Med | High |
| Operational | Single point of failure: you fall ill → reports late for every bakery just as inspections happen | Med | Med |
| Market | Association list smaller than 1,900 bakeries, or conversion falls after the first wave | Med | Med |
| Market | Artisan bakery shops keep falling (~3%/yr) [1] | High | Low–Med |
| Platform | WhatsApp Business API rules and prices change (per-message pricing since July 2025 [19]); moving off your personal WhatsApp | Med | Low–Med |
| Legal | Liability if a bakery is fined or causes an incident while you kept its records; GDPR for photos and staff names; conflict of interest if you also audit the same bakeries | Low–Med | Med–High |
| Competitive | Association signs a member deal with an app vendor (as Vakcentrum did with Rmoni [4]) or a rival copies the service | Low–Med | Med |
| Founder | First software project; freelance dev scope creep; your time pulled between service delivery and building | Med | Med |

**Mitigations for the top 3:**
1. **Runway:** onboard the waitlist before building (+~€2.7k/month if all 41 join, *estimate*). Prototype with no-code first. Pay the developer in fixed-scope milestones (≤ €5k each). Keep a €10k buffer you won't spend on development.
2. **Human ceiling:** let the time audit (experiment 1) decide what to automate. Use wireless sensors so temperatures arrive without photos [4]. Have the system flag only deviations so you review exceptions, not every entry. Budget for a part-time assistant (food-technology student or junior coordinator) from ~120 bakeries.
3. **Liability / single person:** professional liability insurance; terms that keep food-safety responsibility with the bakery (the operator stays responsible by law; an app or service doesn't take that over [21]); a written backup procedure, and a second person trained by the time you pass ~100 bakeries.

**Riskiest assumptions:** (1) software can cut time per bakery to ≤ ~20 min/month; (2) the association converts at ≥ ~2% per mailing, repeatedly; (3) €30k + revenue covers build + living costs.

Score: 3/5 · Confidence: med
Sources: [1][4][19][21]

### 5.8 Lean Canvas

| Block | Content |
|---|---|
| Problem | Mandatory hygiene-code logbooks; owners have no time; inspection stress; DIY apps still need daily discipline |
| Customer segments | Owner-run independent bakeries (beachhead: association members); later butchers, ice-cream makers, Flemish bakers |
| Unique value proposition | "Send a WhatsApp, get an inspection-ready logbook, kept by a certified auditor" |
| Solution | WhatsApp intake → automated parsing, reminders, deviation flags → auditor review → monthly report; optional wireless sensors |
| Channels | Association newsletter and member deal; referrals; later suppliers and trade media |
| Revenue streams | €65–79 per location per month; sensor tier upsell |
| Cost structure | Founder time; part-time assistant later; one-off build (no-code first); ~€5–7/bakery/month tools, API and insurance |
| Key metrics | Minutes per bakery per month; new paying bakeries per month; monthly churn; % of reports delivered on time; inspection outcomes of customers |
| Unfair advantage | Certified auditor credentials, association endorsement, 10 months of customer trust and record history (narrow) |

## 6. Stress test

Critics: a skeptical bakery owner and an industry friend (another food-safety auditor) who knows the sector. The funding path is bootstrapped.

1. **"Rmoni costs €20–28. Why should I pay you €65?"** ✓ Because you don't have to do it: 38 bakeries already chose that over cheaper apps [4], and only 2 left in 10 months.
2. **"What stops Rmoni, Normec or another auditor from copying this within 12 months?"** ~ Technically nothing. Your defence is the association relationship, trust, and records history. It's narrow and should be locked in with a formal member deal.
3. **"How many minutes does one bakery cost you now, and with software?"** ✗ Unknown. Experiments 1 and 4 answer it.
4. **"Will the association's 1,900 members really turn into 300 customers?"** ~ One mention produced 41 interested bakeries, but 300 needs ~17% of the list. Experiment 3 measures paid conversion.
5. **"How many of those 1,900 are actually independent bakeries?"** ✗ Unknown. A regional list of 1,900 is large against ~3,200 artisan shops nationally [1]. Ask the association (experiment 3).
6. **"If my bakery is fined, are you liable?"** ~ By law, the operator stays responsible [21]. You need clear terms and insurance (experiment 5).
7. **"What happens when you're sick in inspection season?"** ✗ No backup yet. Needs a documented procedure and a second trained person before ~100 bakeries.
8. **"Can you afford the build?"** ~ Only if you phase it: no-code first, milestones, waitlist revenue first. A full custom build at €94/h [10] could consume all €30k.
9. **"Bakeries are disappearing. Is your market shrinking under you?"** ✓ Yes, ~3%/yr [1], but slowly relative to a 3-year plan. Adjacent food crafts and Flanders are fallbacks.
10. **"Will bakeries stay once the novelty wears off?"** ~ 10 months with ~1% monthly churn (*estimate*) is encouraging but short. Watch churn after the first NVWA visits and after any price change.

Count: 2 ✓, 5 ~, 3 ✗

## 7. Sources

[1] NBC (Nederlands Bakkerij Centrum), "Algemene beschouwing op de bakkerij 2025 en verder", 14 Oct 2025: https://www.nbc.nl/media/juwdags4/beschouwing-op-de-bakkerij-2025-en-verder_def.pdf
[2] Ondernemersplein (KVK/government), "HACCP-plan opstellen of hygiënecode gebruiken": https://ondernemersplein.overheid.nl/haccp-plan-opstellen-of-hygienecode-gebruiken
[3] KVK, "Eigen bakkerij beginnen": https://www.kvk.nl/starten/hoe-start-je-een-bakkerij/
[4] Vakcentrum, "Vakcentrum Rmoni – Uw HACCP administratie geheel digitaal" leaflet, Jan 2026: https://vakcentrum.nl/media/zzrakov4/leaflet-vc-rmoni.pdf (earlier version Jan 2024: https://www.vakcentrum.nl/media/4jbpxofp/leaflet-rmoni-digitale-haccp-01-2024.pdf)
[5] Normec Foodcare, Registration module / HACCPro: https://foodcare.normecgroup.com/digital-qa-qc-solutions/registration-module
[6] Apple App Store, "Hygiënecode Online" (Flexiwebs), v4.4, Nov 2024: https://apps.apple.com/nl/app/id1482839560
[7] traqfood App Store listing and La Fabrique du Net review: https://apps.apple.com/app/id1035360013 · https://www.lafabriquedunet.fr/logiciel/traqfood
[8] G2, KitchenNmbrs pricing: https://www.g2.com/products/kitchennmbrs/pricing
[9] FoodDocs pricing (official and third-party listings): https://www.fooddocs.com/pricing · https://toolradar.com/tools/fooddocs
[10] Knab, "Wat verdient een software developer (zzp)?" (Zzp Uurtarievenboekje 2026): https://bieb.knab.nl/ondernemen/wat-verdient-een-software-developer-zzp-bekijk-uurtarief-en-winst
[11] NBC, Hygiënecode voor de Brood- en Banketbakkerij 2008, overview of requirements: https://www.nbc.nl/media/tivcesv4/overzicht-van-wijzigingen-in-de-code-nieuwe-eisen.pdf ; registration sheet example: https://maken.wikiwijs.nl/bestanden/975684/Hygiënecode_registratie-temperaturen.pdf
[12] NVWA, Checklist (horeca): https://www.nvwa.nl/binaries/nvwa/documenten/consument/eten-drinken-roken/horeca/publicaties/index/77873+-+NVWA+-+Checklist_TG-PDFA.pdf
[13] Rechtbank Rotterdam rulings on NVWA hygiene fines (summaries via search; full text not accessible): https://uitspraken.rechtspraak.nl/api/pdfdownload/ECLI_NL_RBROT_2014_6106 · https://uitspraken.rechtspraak.nl/api/pdfdownload/ECLI_NL_RBROT_2023_5025 · https://uitspraken.rechtspraak.nl/api/pdfdownload/ECLI_NL_RBROT_2023_7549
[14] NVWA, "Toezicht, maatregelen en boetes": https://nvwa.nl/ondernemers/toezicht-maatregelen-en-boetes
[15] Bakkers Vlaanderen, Sector guide G-026 brood- en banketbakkerij v3, Jan 2024: https://www.bakkersvlaanderen.be/resources/plugins/ckfinder/userfiles/0/files/G-026_brood_banketbakkerij_versie3_12-01-2024%20pdf.pdf
[16] Normec, FEBO reference case: https://normecgroup.com/en-nl/companies/normecauditsandinspections/references/febo/
[17] KVK, bakers registered 1 Jan 2026 (via "Eigen bakkerij beginnen"): https://www.kvk.nl/starten/hoe-start-je-een-bakkerij/
[18] NOS, "Jongeren vinden het bakkersvak oubollig", 8 Jul 2019: https://nos.nl/artikel/2292536-jongeren-vinden-het-bakkersvak-oubollig-nou-echt-niet-hoor
[19] Meta, "Pricing on the WhatsApp Business Platform": https://developers.facebook.com/docs/whatsapp/pricing
[20] SMB SaaS churn benchmarks (secondary compilations, directional): https://www.lennysnewsletter.com/p/monthly-churn-benchmarks · https://userjot.com/blog/saas-churn-rate-benchmarks
[21] KitchenNmbrs knowledge base, "Welke taken kun je aan een digitale tool overlaten…": https://kitchennmbrs.app/en/knowledge-base/voedselveiligheid-en-haccp/welke-taken-kun-je-aan-een-digitale-tool-overlaten-en-welke-beslissingen-moet-jij-zelf-nemen ; KVK, "Food safety and hygiene: all about HACCP": https://www.kvk.nl/en/starting/food-safety-and-hygiene-all-about-haccp/
