# Scoring rubric

## Dimensions

| # | Dimension | Weight | Main input |
|---|---|---|---|
| 1 | Problem severity & urgency | 20% | Module 1 (convert 1–10 to 1–5: 1–2→1, 3–4→2, 5–6→3, 7–8→4, 9–10→5) |
| 2 | Market size & growth, **relative to the goal** | 10% | Module 4 |
| 3 | Competition, differentiation & moat | 15% | Module 3 |
| 4 | Willingness to pay & unit economics | 15% | Modules 2, 5 |
| 5 | Reachability / distribution | 15% | Modules 2, 6 |
| 6 | Founder fit | 15% | Intake, Module 7 (founder risks) |
| 7 | Risk profile | 10% | Module 7 |

Weighted total = Σ score × weight, giving a value from 1.0 to 5.0. Round to one decimal.

## Anchors (1 / 3 / 5)

| Dimension | 1 | 3 | 5 |
|---|---|---|---|
| Problem | Little evidence anyone cares | Real, recurring, adequate solutions exist | Frequent, costly, people already pay and still complain |
| Market vs goal | Base-case SOM far below the goal | Base case reaches the goal slowly or only in the high case | Base case comfortably exceeds the goal, market growing |
| Competition & moat | Strong, cheap/free incumbents, no wedge, no moat | Clear wedge, narrow or buildable moat | Underserved niche with a clear wedge and a moat that exists or is credible for the goal |
| WTP & unit economics | Customers expect it free, or margin can't cover CAC | Plausible price, LTV/CAC around 3 on estimates | Evidence of payment (pre-sales, competitor pricing headroom), LTV/CAC well above 3 |
| Reachability | No identifiable channel, or break-even is unrealistic | A plausible channel at "stretch" | A channel the founder already has (network, audience, community) or break-even well inside benchmarks |
| Founder fit | No relevant skills, access or time for this goal | Some relevant skills or access, gaps that can be fixed | Lived the problem or worked in the industry, can build or sell it, has time and runway for the goal |
| Risk profile | A likely, high-impact risk without mitigation (e.g. regulatory block, single-platform dependency) | Several medium risks, all with mitigations | Few, manageable risks |

**Calibrate to the goal.** Rough market guidance, as heuristics: side income needs a reachable base of hundreds of customers. A lifestyle business needs SOM worth roughly €0.5–5M/year. Venture-scale needs a credible path to €50M+ ARR, which usually means TAM in the billions. A narrow or absent moat matters a lot for venture-scale and much less for side income.

## Confidence

Give each dimension low / med / high confidence (definitions in `modules.md`). **Overall confidence is low** if the Problem dimension has low confidence, or if 3 or more dimensions do.

## Gates (override the weighted total)

| Condition | Verdict |
|---|---|
| Problem score ≤ 2 (severity ≤ 4/10) with medium or high confidence | **No-go**, or **Pivot** if a stronger adjacent problem turned up |
| Unit economics can't work at any plausible price (max CAC below any realistic acquisition cost, or margin structurally negative) | **No-go**, or **Pivot** to a model or segment that works |
| The founder has no realistic way to reach the beachhead and no plan to gain one | **Pivot** (segment or channel) |
| Competition score = 1 and the goal is venture-scale | At most **Pivot** |

## Verdict mapping (when no gate fires)

| Weighted total | Verdict |
|---|---|
| ≥ 4.0, overall confidence not low, and the riskiest assumption already has supporting evidence | **Go**: build it; the evidence is there |
| ≥ 3.0 (or ≥ 4.0 with a critical assumption still untested) | **Go if…**: promising; start building only once the named assumption passes its test (name the test and threshold) |
| 2.3 – 2.9 | **Pivot**: something is worth keeping, but name what to change (segment, problem, model or channel) and why |
| < 2.3 | **No-go**: say what you would need to see to reconsider |

**Low overall confidence caps the verdict at "Go if…".** Never say Go on thin evidence.

You may move one step away from the mapping if the specifics clearly justify it (e.g. 2.9 but the founder already has 10 paying customers). Say that you did and why. The mapping supports judgment and doesn't replace it.

## Scorecard format (for the report)

```
| Dimension | Score | Confidence | Why (one line) |
|---|---|---|---|
| Problem severity (20%) | 4/5 | med | … |
| … | | | |
| **Weighted total** | **3.4 / 5** | overall: med | |
```
