> **Example output** of the `validate-business-idea` skill, generated on 2026-12-01 during testing (Claude Opus 5.5, with web search).
> Mode: full, stopped at the problem check. The idea and founder details are made up for the test.
>
> **Prompt:**
> I have an idea: a website where people in Dutch cities can rate and review public benches (comfort, shade, view), with a map. Funded by ads. Market: the Netherlands. Goal: some side income, maybe €2-3k a month. I'm a web developer and can build it myself in a few weekends. I haven't tested anything yet. Can you validate this?
>
> Prices, figures and sources are a December 2026 snapshot and will go out of date.

---
# Idea validation: Bench review map for Dutch cities

2026-12-01 · Mode: full, stopped at the problem gate · Market: the Netherlands · Goal: side income, €2–3k/month

> **Why this report is short:** the skill checks the problem first. If there is reasonable evidence that the problem is weak, it stops and does not run the full analysis (competitors, market size, pricing, channels, stress test). This idea stopped there. You can still ask for the full analysis (see the end).

## 1. Verdict: No-go (as currently framed)

An ad-funded site for rating public benches is No-go for a €2–3k/month goal. The main reason: there's little evidence that people in Dutch cities have a bench problem they care about. Several bench-rating apps already exist and have almost no users, the location data is already free, and nobody spends money or effort on workarounds. The ad model makes things worse, because €2–3k/month from display ads needs very roughly 0.6–1.5 million page views a month (estimate, see 5.2) for a low-intent, seasonal topic. I would reconsider if a cheap test showed real organic pull: for example, a one-city page that gets 1,000+ organic visitors in its first summer month without paid promotion, or people coming back by themselves to add reviews.

**Problem gate:** severity **2/10**, confidence **medium**. The gate fires (≤ 4/10 at medium or high confidence), so the remaining modules weren't run. A full scorecard isn't given, because scoring market size, pricing and channels without researching them would be invented precision.

## 2. Riskiest assumptions
1. **People in Dutch cities want to find a *better* bench and will look one up before going out.** This is the core of the idea, and nothing supports it so far. Against it: bench apps with ratings have no traction [1][2][3], and when a bench is bad, people just walk on to the next one, a café terrace or a park lawn. Nothing I found points the other way.
2. **Enough people will write reviews to make the map useful.** Crowdsourced review sites need a lot of contributors before the content is worth reading. Even HogeNood, a Dutch toilet finder that solves a much more urgent need, has only about 890 reviews per app store after many years, and a consumer programme reported that many toilets in it had no ratings [14].
3. **Display ads can pay €2–3k/month from Dutch traffic.** This needs traffic on the scale of a national niche publication (see 5.2). It is unsupported, and it rests on assumptions 1 and 2.

## 3. If you still want to test it (cheapest checks first)

| Experiment | Tests | Method | Cost | Duration | Pass / fail | Decision |
|---|---|---|---|---|---|---|
| Search-demand check | #1 | Google Keyword Planner / Google Trends for "bankje", "bankjes [stad]", "mooiste bankje", "schaduw bankje", "rustbank" in NL | €0, 1 h | 1 day | Pass: combined NL searches with clear intent of several thousand a month or more. Fail: a few hundred or fewer | Fail → stop. Pass → run the next test |
| One-city smoke test | #1, #2 | A static page with "the 25 best benches in Utrecht/Amsterdam", using OSM bench data plus your own photos and a "suggest a bench" form. Post it once in r/thenetherlands and a local city subreddit or Facebook group | €0–20, ~1 weekend | 4 weeks (best May–Aug) | Pass: ≥ 1,000 organic visitors in month 1 **and** ≥ 20 unsolicited bench submissions. Fail: under 300 visitors or under 5 submissions | Fail → stop, or keep it as a hobby/portfolio piece. Pass → only then build the review features |

Don't build the full site with accounts, reviews and an ad setup before these pass. It's the most expensive part and tests nothing.

**This week:** run the 1-hour search-demand check. If it fails, you have your answer for the cost of an evening.

## 4. Idea brief & assumptions

```
Idea brief
- Problem: (implied) people in Dutch cities can't easily find a comfortable, shaded bench with a nice view
- Customer: users = city residents and visitors (free); payers = advertisers
- Solution: website with a map where users rate and review public benches on comfort, shade and view
- Market & goal: the Netherlands / side income, €2–3k per month, bootstrapped
- Evidence so far: none (nothing tested yet)
- Founder: web developer, can build it in a few weekends
```

**Assumptions made** (correct me if any are wrong):
- The problem isn't stated outright, so I took it to be "finding a good bench". The idea brief was clear enough that I didn't need to ask questions first.
- Funding: bootstrapped, inferred from the side-income goal.
- Time: evenings and weekends, no marketing budget, no existing audience or community.
- Revenue: display ads only (no sponsorships, municipal contracts or paid tiers), as you described.

## 5. Findings

### 5.1 Problem (gate)

**Evidence found**

| # | Evidence | What it suggests |
|---|---|---|
| a | **BenchNearby** (iOS, $0.99) lets you add, rate and photograph benches and find the top-rated ones nearby or worldwide. It has too few ratings for the App Store to show a score. Last update: March 2025, an icon change [1] | A near copy of your idea already exists and has no visible users |
| b | **Benches** (iOS, free with a €1 ad-free Pro version) shows benches, fountains and toilets on an OpenStreetMap-based map. It has 7 ratings in total, and the last update was in May 2020 [2] | Even the free, ad-funded version of "find a bench" got no traction |
| c | Newer bench apps such as Bench – Hidden Places, Let's Bench It and Benchview offer ratings, photos and scenic spots. At least one has too few ratings to show a score [3][4][5] | People keep building this. Users keep not showing up. This is a pattern, not a gap |
| d | **OpenStreetMap already holds 113,966 benches in the Netherlands** (data of 30 Nov 2026) [7], and OpenBenches holds about 42k memorial benches worldwide [6]. Free map apps show this data | The "where is a bench" part is already solved for free. Only the subjective rating would be new |
| e | Bench rating does attract attention **as entertainment**: an Instagram account, "Rate This Bench", rates benches out of 10 for fun [8] | Interest is in funny content, not in a tool to look benches up. That kind of attention is hard to turn into repeat visits and ad income |
| f | The people who really need benches are **older people and people with limited mobility**: 23% of 700 surveyed seniors in Lier (BE) said there aren't enough benches [9]. Dutch research links rest points on walking routes to older people's independence [10][11] | A real problem exists, but it's a **supply** problem (too few benches) that municipalities solve by placing benches. A review site doesn't fix it, and this group is the least likely to use a crowdsourced review map |
| g | Heat and shade: Rotterdam and Amsterdam already publish free "cool spot" maps and apps [13], and the national climate stress test uses a norm of a cool outdoor spot within 300 m of every home [12] | The "shade" angle is already covered by free government tools |

**The four factors**

- **Frequency:** low and seasonal. Most people choose a bench a few times a summer, and on the spot.
- **Intensity:** very low. A bad bench costs a few minutes of walking. Nothing is lost.
- **Current spend:** none found. Nobody pays money or puts in real time to find better benches.
- **Workarounds:** none found. Nobody keeps bench spreadsheets or private maps. Absent workarounds are a strong sign of a nice-to-have.

**Who doesn't have the problem:** most working-age city residents, who don't plan around benches. The group that does care (older people with limited mobility) needs more benches, not reviews of the existing ones.

**What would change the score:** clear Dutch search demand with local intent (e.g. thousands of searches a month for "bankje + city"), or a test page that collects bench submissions without being pushed. Either would raise it to about 4–5. A failed search-demand check would lower it further.

```
Score: 2/10 · Confidence: med
Key assumptions: users make bench choices on the spot rather than planning ahead; app-store traction of existing bench apps is representative of demand; no Dutch search-volume data was checked (no keyword tool available)
Sources: [1]–[13]
```

### 5.2 Sanity check on the ad model (not a full module)

Not needed for the gate, but it explains why the goal makes things harder:

- Page RPM (ad revenue per 1,000 page views) is about $4.59–6.15 for English-speaking tier-1 countries [15]. I found no reliable Dutch-specific figure. Dutch traffic plus cookie-consent losses under GDPR point lower. I assume **€2–4 RPM** (estimate).
- €2,500 / €4 × 1,000 ≈ **625,000 page views a month**. At €2 RPM it's ≈ **1.25 million** (estimate).
- For comparison, that would mean every one of the 113,966 Dutch benches on OSM [7] getting 5–11 page views a month, all year, including winter (estimate).
- Seasonality: bench interest peaks in a few summer months, so winter revenue would be a fraction of the peak (assumption).

Even if the problem were real, the ad model needs national-scale traffic for a few thousand euros a month. That's the second reason for No-go.

### 5.3 Adjacent problems that look stronger

These come from the evidence above. None of them has been validated. They're directions worth a quick look, not recommendations to build.

1. **Bench and rest-point coverage for municipalities (B2G).** Dutch municipalities work on being "senior-friendly" (seniorvriendelijke gemeente) and on climate adaptation, including the 300 m cool-spot norm [11][12][16]. Flemish Turnhout even wrote a dedicated bench policy plan at seniors' request [17]. A tool that uses OSM data to map gaps in bench coverage along walking routes from care homes or senior housing, or distance to cool spots, solves a problem someone already has a budget for. Downsides: slow public-sector sales, and they may already get this analysis from consultancies or their own GIS teams. For a side income, 5–10 municipalities paying a few hundred euros a month would reach your goal (estimate), which is far fewer customers than millions of page views.
2. **Accessible walking routes for people with limited mobility** (rollator, wheelchair, early dementia): routes with a bench every few hundred metres, toilets and step-free paths. The need is real and the group is defined [9][10][11]. It could be monetised through care organisations, welfare foundations or municipalities rather than ads. Downside: this group is harder to reach online, so it works better B2B2C via care providers.
3. **Keep the bench idea as content, not a product.** If bench rating appeals to you as fun, the evidence points to entertainment (an Instagram/TikTok "rating Dutch benches" series [8]) rather than a utility. It's cheap to try with your phone, and it may lead to sponsorships. It's unlikely to reach €2–3k/month reliably, so treat it as a hobby with upside.

## 6. Want the full analysis anyway?

I stopped at the problem gate, which is what this process is for: no point sizing a market for a problem people don't feel. If you think I've misread the problem (for example, if you meant this for a specific group such as tourists, older people or dog walkers), or you want competitors, market size, pricing, channels and a stress test anyway, say so and I'll run the full validation, or run it for one of the adjacent ideas above.

## 7. Sources
[1] BenchNearby, Apple App Store (version 3.1.1, 28 Mar 2025): https://apps.apple.com/us/app/benchnearby/id1643425316
[2] Benches, Apple App Store (version 1.7, 22 May 2020; 7 ratings): https://apps.apple.com/us/app/benches/id962734704
[3] Bench – Hidden Places, Apple App Store: https://apps.apple.com/us/app/id6761012171
[4] Let's Bench It, Apple App Store: https://apps.apple.com/us/app/lets-bench-it/id6760179562
[5] Benchview, Apple App Store: https://apps.apple.com/us/app/benchview/id6756587712
[6] OpenBenches, open data on memorial benches (~42k benches, undated cached pages): https://openbenches.org
[7] OSM Taginfo Netherlands (Geofabrik), amenity=bench: 113,966 objects, data until 2026-11-30: https://taginfo.geofabrik.de/europe:netherlands/tags/amenity=bench
[8] "This guy rates random benches on Instagram", Interesting Engineering: https://interestingengineering.com/culture/this-guy-rates-random-benches-on-instagram
[9] Ouderenbehoefteonderzoek Lier (VUB), 2023: https://www.lier.be/sites/default/files/2023-07/Verslag%20voorstelling%20resultaten%20ouderenbehoefteonderzoek%20VUB.pdf
[10] "Oude mensen, zwakke schakel", PBL, 2007: https://pbl.nl/downloads/cj9-2007-oudemensenzwakkeschakelpdf
[11] "Goede publieke ruimte helpt redzaamheid ouderen", Binnenlands Bestuur: https://www.binnenlandsbestuur.nl/ruimte-en-milieu/herindeling/goede-publieke-ruimte-helpt-redzaamheid-ouderen
[12] "Afstand tot koelte", Klimaatadaptatie Nederland (stresstest): https://klimaatadaptatienederland.nl/stresstest/bijsluiter/bepalen-dreigingen/hitte/afstand-koelte
[13] "Hitte (2): bewoners krijgen hulp van apps en sites", Binnenlands Bestuur: https://www.binnenlandsbestuur.nl/digitaal/gezondheid-en-sport/hitte-2-bewoners-krijgen-hulp-van-apps-en-sites
[14] HogeNood app (store ratings ~890 reviews each): https://en.hogenood.nl; Kassa, "Toilet-app HogeNood handig maar niet accuraat": https://www.bnnvara.nl/kassa/artikelen/toilet-app-hogenood-handig-maar-niet-accuraat
[15] "How much ad revenue can a website make in 2025?", MonetizeMore: https://www.monetizemore.com/blog/website-ad-revenue
[16] Seniorvriendelijkheid gemeenten (ANBO-PCOB), Heemstede council papers, Oct 2025: https://gemeentebestuur.heemstede.nl/Vergaderingen/Gemeenteraad/2025/02-oktober/20:00/Lijst-ingekomen-stukken/01-Seniorvriendelijkheid-gemeenten-ANONIEM.pdf
[17] "Turnhout zilverroutes zitbanken", VRT NWS, 24 Sep 2024: https://www.vrt.be/vrtnws/nl/2024/09/24/turnhout-zilverroutes-zitbanken/

*Not checked: Dutch keyword search volumes (no keyword tool available), and current download numbers for the bench apps (the App Store shows only rating counts).*
