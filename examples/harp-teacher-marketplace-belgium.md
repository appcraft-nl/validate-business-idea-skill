> **Example output** of the `validate-business-idea` skill, generated on 2026-12-01 during testing (Claude Opus 5.5, with web search).
> Mode: full. The idea and founder details are made up for the test.
>
> **Prompt:**
> Validate my startup: a marketplace that connects harp teachers with students in Belgium. Teachers list availability, students book and pay, we take 15%. I want to raise a €2M seed round and build a unicorn. I play the harp and know about 30 teachers personally. No platform built yet.
>
> Prices, figures and sources are a December 2026 snapshot and will go out of date. Two small corrections were made after generation: the base-case revenue is now consistently €26k, and the source list was renumbered to close a gap.

---
# Idea validation: Harp teacher marketplace (Belgium)

2026-12-01 · Mode: full · Market: Belgium (Flanders, Wallonia, Brussels) · Goal: venture-scale (raise a €2M seed, aim for a €1B+ "unicorn" outcome)

## 1. Verdict: No-go (for the stated goal)

As a venture-backed company, a harp-only lesson marketplace in Belgium can't get anywhere near the size a €2M seed round needs, let alone a unicorn. Belgium has roughly 1,500–2,500 harp learners in total (estimate). Most of them take subsidised academy lessons that cost €87–€401 a year. A 15% commission on the private part of that market comes to about €26k of revenue a year in the base case (estimate). A €1B valuation would need around €100M of revenue, which is about 4,000× more. What would change my mind: a credible plan in which harp is only the first step toward a market thousands of times bigger, plus evidence that students keep booking through the platform once they've found a teacher. Your network of 30 teachers is a real asset. It fits a small, bootstrapped harp project much better than a venture raise (see "How the verdict changes with the goal" below).

| Dimension | Score | Confidence | Why |
|---|---|---|---|
| Problem severity (20%) | 2/5 | low | Finding a harp teacher happens about once per student, and teachers already fill their slots through academies and word of mouth. I found little public evidence of pain |
| Market size vs goal (10%) | 1/5 | high | The base-case result (SOM) is ~€26k revenue a year. A unicorn needs ~€100M. The gap is too big for estimation errors to close |
| Competition, differentiation & moat (15%) | 2/5 | med | Subsidised academies, Apprentus and Superprof already cover harp. Network effects are local and weak, so there's no moat |
| Willingness to pay & unit economics (15%) | 2/5 | med | Students do pay €35–59 an hour [3]. But 15% of a weekly lesson with the same teacher is easy to skip by paying the teacher directly, so net revenue is ~€150 per student per year (estimate) |
| Reachability / distribution (15%) | 3/5 | med | Strong on the teacher side (30 teachers you know personally). The student side has no clear channel beyond the teachers' existing students |
| Founder fit (15%) | 3/5 | low | You play the harp and have a strong network of teachers. I don't know your product or tech skills, time or runway. And the venture goal doesn't fit this market |
| Risk profile (10%) | 2/5 | med | People bypassing the platform and the market ceiling are both likely and high-impact, and a commission model can't fix either |
| **Weighted total** | **2.2 / 5** | overall: low (3 low-confidence dimensions, including Problem) | No gate fired. Total < 2.3 → No-go |

### How the verdict changes with the goal

The same facts read differently depending on what you want:

| Goal | Verdict | Why |
|---|---|---|
| Venture-scale (€2M seed, unicorn) | **No-go** | The whole Belgian harp market is worth less in commission than the salary of one engineer you'd hire with the seed money |
| Lifestyle business (replace a salary) | **No-go** as a commission marketplace | Even the high case (~€90k a year in commission) depends on winning most of the private harp market in Belgium |
| Side project / community for harpists | **Go if…** | It's cheap to run on off-the-shelf tools, and your network covers the supply side. Go ahead if ≥ 8 of your 30 teachers list open slots and ≥ 15 *new* students book a paid trial within 30 days (see section 3) |

## 2. Riskiest assumptions

1. **"A harp-only Belgian marketplace can grow into a venture-scale business."** This is the assumption that kills the venture plan, and it's the one we already know the most about. Against it: there were 828 harp enrolments in Flemish part-time arts education (DKO) in 2020–21 [1]. Even a global, all-subjects tutoring platform like Superprof made about €60–65M in revenue in 2025 [7], and it isn't a unicorn. In favour: nothing I found. Note that this isn't something to test. The numbers already answer it.
2. **"Students will keep paying through the platform after the first lesson."** Harp lessons are a weekly relationship with one teacher. After the first booking, teacher and student both save 15% by settling directly. TakeLessons, a US marketplace that started with music lessons, was acquired by Microsoft and shut down in November 2024 [8]. Its reasons aren't public, so treat that as a caution, not proof. There's no evidence either way for your teachers yet.
3. **"Harp students struggle to find teachers, and teachers have empty slots."** Most young harp learners go through academies that assign the teacher [1][4]. Adults and lever-harp hobbyists find teachers through directories, harp societies and word of mouth [10]. Whether your 30 teachers actually have free hours they want filled is unknown, and it's the cheapest thing to find out.

## 3. 30-day validation plan

These tests are for the **side-project / small-business version**. The venture version needs no test, because the market maths already rules it out.

| # | Experiment | Assumption tested | Method | Cost | Duration | Pass / fail threshold | Decision |
|---|---|---|---|---|---|---|---|
| 1 ★ start this week | Teacher supply check | #3 (teachers have empty slots) | Message all 30 teachers. Ask each to put at least 2 *open* weekly slots and their price into a shared Google Sheet or Calendly page. Ask them for commitment, not opinions | €0, ~6 h | 1 week | **Pass:** ≥ 8 teachers list ≥ 2 open slots each. **Fail:** < 5 | Pass → run #2. Fail → teachers don't need more students, so stop the marketplace idea |
| 2 | Demand smoke test with a deposit | #3 (students struggle to find teachers) | Make a one-page "Find a harp teacher in Belgium" site in Dutch and French, listing the teachers from #1. A trial lesson is booked with a €10 deposit. Promote it in harp/music Facebook groups, at harp days (Harpe Diem harpdag, Harp Spring Days Namur) [11], and with €150 of Google Ads on "harples / cours de harpe" | ~€200, ~15 h | 3 weeks | **Pass:** ≥ 15 paid trial bookings from students who are *not* already with one of your teachers. **Fail:** < 5 | Pass → run #3. Fail → there's no unmet demand. Keep it as a free directory or drop it |
| 3 | Bypass test, done by hand | #2 (students keep paying through the platform) | For the students from #2, handle lessons 2–5 yourself (booking and payment link). Count how many lessons are still booked through you after the trial | ~€0 + payment fees, ~10 h | 4 weeks (overlaps #2) | **Pass:** ≥ 60% of lessons 2–5 go through you. **Fail:** < 30% | Pass → a commission works at small scale. Fail → switch to a flat teacher subscription (e.g. €10–15/month for profile, booking and payments) or a one-time matching fee |
| 4 | Goal reality check | #1 (venture scale) | Before you spend time on a pitch deck, show one experienced Belgian angel or seed investor the market slide from section 5.4 and ask: "What would this need to become for you to invest?" | €0, ~3 h | 1 week | **Pass:** they point to a bigger market *you* can credibly win. **Fail:** they say it's a nice small business | Fail confirms the No-go for the raise. Pass gives you the real pivot to validate (start again with a new brief) |

**This week:** send the 30 teachers one short message asking them to commit open slots and a price to a shared sheet by Friday (experiment 1). It costs nothing, and it tells you whether supply is actually waiting to be filled. At the same time, decide honestly whether a passion-sized harp business would satisfy you, or whether the unicorn goal is the real point. If it's the unicorn, this isn't the idea, and the best use of the next 30 days is looking for a bigger problem. You can then bring that idea back for validation.

## 4. Idea brief & assumptions

```
Idea brief
- Problem: harp students find it hard to find and book a teacher; teachers want to fill availability (implied, not stated)
- Customer: harp students in Belgium (payers), harp teachers (supply)
- Solution: two-sided marketplace. Teachers list availability, students book and pay online, platform keeps 15%
- Market & goal: Belgium / venture-scale: €2M seed now, unicorn ambition
- Evidence so far: founder plays the harp and knows ~30 harp teachers personally; no platform, no demand tests yet
```

**Assumptions made (please correct any that are wrong):**
- I treated harp as the **whole** scope, as you described it, and not as the first step toward all instruments. I look at broader expansion in 5.4 and the stress test.
- "Students" means both kids (usually via parents) and adults, in-person and online, in all three regions.
- Founder context: you haven't mentioned technical skills, hours per week or personal budget. I assumed a solo, non-technical founder with limited time (the skill's conservative default). That's why Founder fit is low confidence.
- Your 30 teachers haven't yet said whether they'd use or pay for such a platform. Knowing them counts as *access*, not yet as *evidence*.
- A private harp student takes ~25 lessons a year at ~€47 per hour (the simple average of the Belgian Apprentus listings [3]).
- Payment processing costs ~2% of the lesson value, so you'd keep ~13% net out of the 15% (estimate).

## 5. Findings

### 5.1 Problem

**Evidence found:**
- Flemish part-time arts education (DKO) recorded **828 harp enrolments in 2020–21** (897 in 2018–19), about 1.2% of instrument enrolments [1]. Total DKO music enrolments were 89,300 in 2025–26 [2]. Harp is a real but very small instrument.
- Academy lessons are heavily subsidised: in Flanders, under-18s pay **€87–92 a year** and adults **€395–401 a year** for a full year of lessons [4]. The status quo for most young harpists is cheap, and the academy assigns the teacher.
- On **Apprentus**, a horizontal Belgian lesson platform, there are **13 harp teachers in Belgium** charging **€35–59 per hour**, about €47 on average [3]. So private harp lessons are already listed and bookable online.
- Harp-specific advice for adult beginners points to directories (Harp Center), harp societies, online lessons and trial lessons as the way to find a teacher [10]. The difficulty is real when there's no teacher nearby, but it's solved by searching once, not repeatedly.
- I found **no public complaints** (forums, reviews) from Belgian harp students or teachers about booking or payment. That's a gap, not proof the pain doesn't exist.
- The more noticeable barrier for new harpists seems to be **getting an instrument**: Camac Belgium runs a 6–24-month rent-to-buy scheme for lever harps [12], and student lever harp rentals elsewhere run around £60 a month [12].

**Four factors:**
- *Frequency:* low. A student looks for a teacher once and then stays with them for years.
- *Intensity:* medium for rural or adult learners with no academy harp class nearby, low for everyone else.
- *Current spend:* yes, students pay €87–401 a year at academies or €35–59 an hour privately [3][4]. The spending goes to lessons, though, not to finding or booking them.
- *Workarounds:* word of mouth, academies, teachers' own websites, Apprentus and Superprof listings. These work well enough at this volume.

**Who doesn't have the problem:** academy students (most young learners) and students who already have a teacher.

**What would raise the score:** teachers saying they have empty slots (experiment 1), and new students paying deposits (experiment 2).

Score: 4/10 (→ 2/5) · Confidence: low
Key assumptions: harp-specific pain isn't discussed online. Your teachers' real situation is unknown.
Sources: [1] [2] [3] [4] [10] [12]

*Gate check:* 4/10 at **low** confidence, so per the skill I kept going with the analysis and made the problem a top riskiest assumption.

### 5.2 Audience & beachhead

| Segment | Pain | Current spend / alternative | WTP | Reachability for you | Main objection |
|---|---|---|---|---|---|
| Children/teens (parents pay) at an academy | Low: the academy assigns the teacher | €87–92 a year at the academy [4] (*evidence*) | Low for anything beyond the academy | Through teachers, but they're already matched | "Why pay €1,000+ a year privately when the academy costs €90?" |
| Adult beginners / hobbyists (often lever/Celtic harp) | Medium: few teachers, and academy fees for adults are €395+ [4] | €35–59 an hour privately [3] (*evidence*) | Medium to high (*assumption*) | Medium: harp days, Facebook groups, Google search | Small numbers. Many find a teacher once and never need the platform again |
| Advanced students preparing for conservatory, or looking for extra coaching | Medium: they want specific top teachers | Private lessons (*assumption*) | High | High: your network includes these teachers | Tiny segment. They know who the teachers are already |
| Teachers (supply) | Admin of scheduling and payments; maybe empty slots (*assumption*) | Free tools, bank transfers | Unknown | **High: you know 30 personally** | "Why give up 15%?" |

**Beachhead:** adult hobby harpists in Flanders and Brussels. They pay private rates, aren't tied to an academy and are hardest to serve today. But it's a segment of hundreds of people, not thousands (estimate).

Score: 2/5 · Confidence: med
Key assumptions: the number of adult private harp learners (300–1,000 nationally) is my estimate. No official data exists.

### 5.3 Competitors, alternatives & moat

| Alternative | Type | Offer | Price | Weakness |
|---|---|---|---|---|
| **DKO academies (Flanders) / ESAHR académies (Wallonia–Brussels)** | Status quo, main competitor | Weekly harp lessons inside a full curriculum. ~112 académies in FWB [5] | €87–92 a year for under-18s, €395–401 for adults in Flanders [4] | Fixed schedules, waiting lists, theory requirements, less suited to adults |
| **Word of mouth / teachers' own sites** | Status quo | Direct contact | Teacher's rate, no fee | Hard to find a teacher if you know no harpists |
| **Apprentus** | Direct (horizontal) | Belgian-founded lesson marketplace. 13 harp teachers in Belgium [3] | €35–59 an hour; commission added to the student's price, ~12% in one user's example [9] | Generic, thin harp supply |
| **Superprof** | Direct (horizontal) | Global tutor directory, ~€60–65M revenue in 2025 [7] | Student pass (~€29–49) instead of a commission on lessons [13] | Users complain about the pass; generic |
| **Camac Belgium** | Indirect | Harp maker and dealer with rent-to-buy for students [12] | Not public | Not a teacher marketplace, but it's a natural gatekeeper to new harpists |
| **Studio software (e.g. My Music Staff)** | Indirect (the teacher-admin job) | Scheduling, invoicing, payments for music teachers [14] | ~US$16.95/month flat [14] | English-only, US-focused |

**Wedge:** a harp-specialised, curated, bilingual (NL/FR) offer, possibly bundled with instrument rental. That's a real angle, but in a market this small a wedge only wins a small business.

**Moat: none, and it can't realistically be built for a venture goal.**
- *Network effects:* local only. A student in Ghent gets nothing from a teacher in Liège. Once a student has a teacher, they stop needing the network.
- *Switching costs:* close to zero. Leaving is as easy as paying the teacher directly.
- *Cost advantage / intangibles:* your personal relationships are an advantage today, but they don't scale and can't be defended.
- *Efficient scale:* the Belgian harp market supports one small player at most, and Apprentus or Superprof could add harp pages tomorrow at no cost.

Score: 2/5 · Confidence: med (for a venture goal this is close to 1; for a side project it's less important)
Sources: [3] [4] [5] [7] [9] [12] [13] [14]

### 5.4 Market size

**Bottom-up (all figures are estimates built from the cited inputs):**

| Level | Method | Value |
|---|---|---|
| Harp learners in Belgium | Flanders DKO ~830–900 enrolments [1] + Wallonia–Brussels ~400–700 (scaled from FWB academy size [5], estimate) + private-only learners ~300–1,000 (estimate) | **~1,500–2,500 learners** |
| SAM (learners who'd pay private rates through a platform) | 300–1,000 private learners × 25 lessons × €47 | **€0.35M–€1.2M lesson value a year → €53k–€176k a year at 15%** |
| SOM, 3 years | low 60 / base 150 / high 400 students; 25–30 lessons at €47–50 | **Revenue: low ~€11k · base ~€26k · high ~€90k a year** |
| Top-down check | Global *online* music education was ~US$2.8–4.3B in 2025, depending on the publisher [6]. Belgium's harp slice is a tiny fraction of that | Consistent with the above |

**What a unicorn would need:** a €1B valuation at roughly 10× revenue (an assumption for marketplaces) means about €100M revenue. At 15%, that's ~€670M a year in lessons, or ~14M lessons, or ~470,000 students taking weekly lessons. Belgium has ~2,000 harp learners. **That gap is about 200×, even if you captured every harp learner in the country.**

**Would expanding fix it?** You'd have to leave both harp *and* Belgium:
- All instruments in Belgium: Flanders alone has 89,300 DKO music enrolments [2], but most are in subsidised academies. Even an optimistic 50–100k private music students × ~€1,200 a year × 15% gives €9–18M a year at *100% market share* (estimate). That's still no unicorn, and you'd be up against Apprentus and Superprof directly.
- Global, all subjects: that's the market of Superprof (~€60–65M revenue in 2025, not a unicorn [7]) and Preply, which took ~14 years and ~US$300M raised to reach a US$1.2B valuation in January 2026 [15]. You wouldn't be scaling a harp marketplace any more. You'd be starting a different company against well-funded leaders.

**Growth drivers:** harp enrolments in Flanders grew slowly from 550 (2004–05) to ~830–900 (2018–21) [1]. That's steady, and small.

**Fit with the goal:** the base case is about 4,000× short of the revenue a unicorn needs, and far short of the €50M+ ARR path that seed investors usually look for. It doesn't even replace one salary.

Score: 1/5 · Confidence: high (my inputs could be off by 2–3×, but the gap is three orders of magnitude)
Sources: [1] [2] [5] [6] [7] [15]

### 5.5 Pricing & unit economics

| Model | Value metric | Fit |
|---|---|---|
| 15% commission per booked lesson (your plan) | Lessons booked | Matches value, but invites bypassing after lesson 1 |
| Flat teacher subscription (€10–15/month) | Teacher on the platform | Nothing to gain from bypassing. Benchmarked against My Music Staff at ~US$17/month [14] |
| One-time matching fee (e.g. €25–40 per new student introduced) | New student matched | Charges at the moment you create value (the introduction). Easy to explain |

**Unit economics of the 15% plan (estimates):**
- Lesson value per student a year: 25 × €47 = €1,175
- Net take after ~2% payment costs: ~13% → **~€153 per student per year**
- Lifetime on the platform: realistically 6–12 months before the pair settles directly (*assumption*) → **LTV ≈ €75–150**
- Max affordable CAC (cost to win one customer), using the LTV/3 rule of thumb: **≈ €25–50 per student**

**Recommendation:** if you build anything, start with a **one-time matching fee or a teacher subscription**, not 15% of recurring lessons. Switch to a commission only if experiment 3 shows ≥ 60% of lessons staying on the platform.

Score: 2/5 · Confidence: med
Key assumptions: 25 lessons a year, a 6–12-month on-platform lifetime, ~2% payment costs.
Sources: [3] [9] [13] [14]

### 5.6 Channels & break-even demand

| Channel | Use | Benchmark / evidence | Verdict |
|---|---|---|---|
| Your 30-teacher network | Supply, plus introductions to their waiting lists | Direct access (founder-reported) | Realistic for supply |
| Harp events & communities (Harpe Diem harpdag, Harp Spring Days Namur, Les Amis de la Harpe Mosane) [11] | Adult and advanced students | Cheap, high trust, small reach | Realistic but small |
| Google search ("harples", "cours de harpe") | Adult beginners | Search volume not measured. It's niche and probably low (*assumption*) | Test with €150 in experiment 2 |

**Break-even demand:**
- To cover a modest €5k/month (one part-time founder plus tools): €60k a year ÷ €153 = **~390 active paying students**. That's about the whole private harp market in Belgium (est. 300–1,000). **Stretch to unrealistic.**
- To cover a seed-funded team burning ~€80k/month (*assumption* for a €2M round over ~24 months): **~6,300 active students**, more than every harp learner in Belgium. **Unrealistic.**
- To cover running costs on off-the-shelf tools (~€100–300/month, estimate): **~10–25 students**. **Realistic.** This is why a side project is viable when a company isn't.

Score: 3/5 · Confidence: med (good access to supply, a ceiling on demand)
Sources: [3] [11]

### 5.7 Risks

| Risk | Group | Likelihood | Impact |
|---|---|---|---|
| Market too small for the goal | Market | High (near certain) | High |
| Teacher and student bypass the platform after the first lesson | Financial / market | High | High |
| Seed investors pass, and time goes into fundraising instead of customers | Founder / financial | High | Medium |
| Academies stay far cheaper (€87–401 a year) for most learners | Market | High | Medium |
| Apprentus or Superprof add harp-specific pages | Competitive | Low–medium | Medium |
| Running a payments marketplace: Belgian tax and VAT treatment of teacher income, the EU DAC7 platform-reporting rules (platforms must report sellers' income to tax authorities), payment licensing via a provider like Stripe Connect | Legal | Medium | Medium. Doable, but it's overhead that's large compared with ~€26k revenue |
| Founder time and skills to build a two-sided platform (unknown) | Founder | Medium | Medium |

**Mitigations for the top 3:**
1. *Market ceiling:* change the goal, not the market. Run it as a bootstrapped side project, or look for a different, bigger idea if venture is a must.
2. *Bypassing:* charge for the introduction (matching fee) or for software teachers keep using (subscription), not for every lesson.
3. *Fundraising risk:* don't raise for this. A side-project version can launch for under €1,000.

**Riskiest assumptions:** see section 2.

Score: 2/5 · Confidence: med
Sources: [1] [4] [7] [8]

### 5.8 Lean Canvas

| Block | Content (from 5.1–5.7 only) |
|---|---|
| Problem | Finding a suitable harp teacher (especially adults, outside academies); teacher scheduling and payment admin |
| Customer segments | Beachhead: adult hobby harpists in Flanders and Brussels. Supply: harp teachers |
| Unique value proposition | The one place in Belgium to find and book a harp teacher, in Dutch and French |
| Solution | Teacher profiles with open slots, trial-lesson booking, online payment |
| Channels | Your teacher network, harp days and associations, small search ads |
| Revenue streams | Matching fee or teacher subscription. A 15% commission only if lessons stay on the platform |
| Cost structure | Off-the-shelf platform tools, payment fees, your time |
| Key metrics | Teachers with open slots, new-student trial bookings, share of repeat lessons on the platform |
| Unfair advantage | Personal relationships with ~30 harp teachers. Real, but they don't scale or protect you |

## 6. Stress test (critic: seed VC partner)

1. **"How big can this get?"** ✓ Answered, and the answer hurts: ~1,500–2,500 harp learners in Belgium, roughly €26k base-case revenue a year (5.4).
2. **"What stops a well-funded competitor from copying this within 12 months?"** ✓ Nothing. Apprentus and Superprof already list harp teachers [3][7], and the network effects are local. You'd have no moat (5.3).
3. **"Why does this need €2M?"** ✗ It doesn't. A first version costs under €1,000 on off-the-shelf tools. A €2M round would burn ~€80k/month against ~€2k/month of revenue (5.6).
4. **"What's the path from harp to a €100M+ revenue business?"** ✗ I haven't seen one. All instruments in Belgium tops out around €9–18M at 100% share. Beyond that you're starting a different company against Superprof and Preply [7][15]. *You'd need a new brief to answer this.*
5. **"Once a student has found a teacher, why would they keep paying you 15%?"** ✗ Unknown. Experiment 3 answers this.
6. **"Why would a parent pay ~€1,175 a year privately instead of €87–92 at the academy?"** ~ Only adults and special cases would. That's why the beachhead is adults (5.2).
7. **"Do teachers actually have empty slots?"** ✗ Unknown. Experiment 1 answers this in a week.
8. **"Why are you the right founder?"** ~ You know the domain and the teachers, which is real. I don't know your skills in building and growing a product.
9. **"Who has tried this before?"** ~ Generic lesson marketplaces exist. TakeLessons, which started with music lessons, was shut down by Microsoft in 2024 [8]. Its reasons aren't public.
10. **"What would make this a good investment at all?"** ✓ As a venture investment, nothing in the current plan. As a small, profitable side project, the tests in section 3 would tell you.

**Count: 3 ✓, 3 ~, 4 ✗.** The answers marked ✓ are the problem: they're backed by evidence, and the evidence points against a venture case.

## 7. Sources

[1] Statistisch Jaarboek Vlaams Onderwijs 2020–2021, DKO enrolments by instrument (harp 828; 897 in 2018–19, 760 in 2016–17, 550 in 2004–05), Onderwijs Vlaanderen: https://data-onderwijs.vlaanderen.be/documenten/bestanden/STJB-2020-2021-p279-286.pdf · https://data-onderwijs.vlaanderen.be/documenten/bestanden/12811.pdf · https://data-onderwijs.vlaanderen.be/documenten/bestanden/8084.pdf (harp figures are from the search snippets of these tables; I couldn't open the PDFs directly because of a certificate error)
[2] Schoolbevolking deeltijds kunstonderwijs 2025–2026 (211,500 enrolments, music 89,300), Statistiek Vlaanderen: https://www.vlaanderen.be/statistiek-vlaanderen/onderwijs-en-vorming/schoolbevolking-deeltijds-kunstonderwijs
[3] Apprentus, Harp lessons in Belgium (13 teachers, €35–59/h), accessed 2026-12-01: https://apprentus.com/en-be/harp-lessons/belgium
[4] DKO enrolment fees 2025–26: Kortrijk https://www.kortrijk.be/media/97336/download · Oudenaarde https://www.oudenaarde.be/sites/default/files/2025-05/2025_2026_Voorwaarden_Verminderd_Inschrijvingsgeld.pdf · Vilvoorde https://www.vilvoorde.be/bekendmaking3784
[5] RTBF, "Académies de musique à l'arrêt" (112 académies, ~100,000 students in Wallonia–Brussels; Covid-era figure): https://www.rtbf.be/article/academies-de-musique-a-l-arret-un-concert-d-attentes-et-de-doutes-10509205
[6] Expert Market Research, Online Music Education Market (US$3.77B 2024 / US$4.27B 2025): https://www.expertmarketresearch.com/reports/online-music-education-market · MarketIntelo (US$2.8B 2025): https://marketintelo.com/report/online-music-education-market
[7] Superprof revenue (~€60–65M in 2025): Maddyness, May 2026: https://www.maddyness.com/2026/05/12/on-detruit-la-boite-quon-rachete-superprof-soffre-son-rival-italien/ · CFNews: https://www.cfnews.net/L-actualite/International/Operations/M-A/Majoritaire/Superprof-decroche-la-meilleure-note-outre-Atlantique-729670
[8] TakeLessons, Wikipedia (acquired by Microsoft 2021, closed 15 Nov 2024): https://en.wikipedia.org/wiki/TakeLessons
[9] Apprentus commission (user-reported example €25 → ~€28; company reply on Trustpilot): https://cademy.io/apprentus/reviews · https://ca.trustpilot.com/review/www.apprentus.com?page=5
[10] American Harp Society, New to the harp: https://www.harpsociety.org/new-to-the-harp · Harp Center teacher directory: https://www.harpcenter.com/category/a-b-teachers
[11] Harpe Diem harpdag: https://elizabethjaxon.com/harpe-diem/ · Camac, Bonne Espérance harp day with Les Amis de la Harpe Mosane: https://camac-harps.com/blog/en/uncategorized/april-24th-bonne-esperance-2016
[12] Camac Belgium rent-to-buy: https://be.camac-harps.com/en/huurkoop · Camac Wales rental (£60/month): https://wales.camac-harps.com/en/rental/
[13] Superprof, Charges & payments (student pass model): https://www.superprof.co.uk/blog/charges-payments-superprof/
[14] My Music Staff pricing (Capterra): https://www.capterra.com/p/148451/My-Music-Staff/pricing/
[15] Preply raises $150M at $1.2B valuation, tech.eu, 21 Jan 2026: https://tech.eu/2026/01/21/ukrainian-founded-language-learning-edtech-preply-hits-12b-valuation-with-150m-series-d/ · TechCrunch: https://techcrunch.com/2026/01/21/language-learning-marketplace-preplys-unicorn-status-embodies-ukrainian-resilience
