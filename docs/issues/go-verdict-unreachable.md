# Issue: the "Go" verdict is nearly impossible to reach

**Status:** open · **Found:** 2026-12-02, while creating examples · **Affects:** `skills/validate-business-idea/references/rubric.md`, `references/modules.md` (Module 7)

## Summary

We asked the skill to evaluate two strong ideas, both already with paying customers, to get a positive example. Neither reached **Go**. Both got **Go if…**:

| Example | Evidence | Score | Verdict |
|---|---|---|---|
| [Done-for-you HACCP logbooks for bakeries](../../examples/haccp-bakeries.md) | 38 bakeries paying €65/month for 10 months, 2 cancellations, 41 on a waitlist, an association offering to promote it | 3.8 / 5, confidence med | Go if… |
| [Exact Online bank-matching add-on](../../examples/exact-bank-matching.md) | 61 firms paying €49/month (~€3k MRR), 2% monthly churn, ~12% monthly growth without marketing | 3.6 / 5, confidence med | Go if… |

Both verdicts are defensible on their own: each idea has a real, untested risk. The problem is that the rules make Go unreachable in practice. That has two causes, one logical and one numerical.

## Cause 1: the rule contradicts itself

`references/rubric.md`, verdict mapping:

> | ≥ 4.0, overall confidence not low, and the riskiest assumption already has supporting evidence | **Go** |
> | ≥ 3.0 (or ≥ 4.0 with a critical assumption still untested) | **Go if…** |

`references/modules.md`, Module 7:

> Name the **single riskiest assumption**: the belief that would kill the idea if it were false *and* is currently least supported by evidence.

So Go requires the riskiest assumption to be supported, but the riskiest assumption is *defined* as the one with the least support. Whatever is best supported never becomes the riskiest assumption. The condition can only hold if every critical assumption is already proven, and then the skill would have nothing left to test. Module 9 still asks for 3–5 experiments on "the riskiest assumptions", so there is always something "untested", and the verdict falls back to Go if….

The HACCP report applies the rule exactly as written: *"Below 4.0 and the riskiest assumption is untested → Go if…"*.

## Cause 2: a score of 4.0 is rarely reachable

A weighted total of 4.0 means scoring about 4 on *every* dimension, or 5s that offset weaker ones. Two dimensions keep early-stage ideas below that:

- **Risk profile (10%):** every new venture has real risks. 5 means "few, manageable risks", which almost never applies before launch. The examples scored 3 and 2.
- **Market size vs goal (10%)** and **Competition & moat (15%):** these usually carry real uncertainty or real competitors. A 4 needs a clear wedge *and* a moat.

The HACCP idea, with about the strongest evidence an idea can have before software exists, needed another +0.2: for example market 3 → 5, or risk 3 → 5. The Exact add-on scored 2 on risk because the platform owner launched a competing free feature. That is a real risk and it should weigh in.

## Why it matters

- **It weakens the scale.** If Go never happens, "Go if…" covers everything from "promising but unproven" to "proven, with one open question". Users can't tell a 3.0 idea from a 3.8 one by the verdict.
- **It misleads in the other direction.** A skill that never says Go looks overly cautious, and users learn to ignore its verdicts.
- **The README and examples have to explain it.** That's a sign the rule doesn't match what people expect a "Go" to mean.

Caution is still the right default. The skill should never say Go on thin evidence. The fix should make Go *possible for strong evidence*, not common.

## Possible fixes

1. **Make the Go condition about critical, unproven assumptions, not "the riskiest".** For example: *Go when the score is ≥ 4.0, overall confidence isn't low, and no assumption that would kill the idea is unsupported.* Remaining risks that would only slow growth or hurt margins don't block Go. They go into the 30-day plan as things to watch. This removes the contradiction in cause 1.
2. **Let commitment evidence count for more.** Paying customers, low churn and repeat purchases are the strongest evidence the skill can get. If the core demand assumption is backed by revenue, allow Go from a slightly lower total (e.g. ≥ 3.7), or let that evidence lift the Problem and WTP dimensions to 5.
3. **Recalibrate the Risk dimension's anchors.** Score risk relative to similar ventures at the same stage, so "normal startup risk with mitigations" can earn a 4.
4. **Split "Go if…" in two.** Keep the four verdicts, but separate *Go if… (one test away)* from *Go if… (several open questions)* in the wording and the report. This is the smallest change, but it doesn't make Go reachable.

Option 1 is the minimum: it fixes a logical error. Options 2 and 3 are calibration choices and need testing.

## How to verify a fix

Follow `EVALS.md`, and:

- **Add a test case that should reach Go:** an idea with revenue, low churn, a clear wedge and a manageable main risk, such as a variant of the HACCP case where software has already cut the time per bakery.
- **Re-run all existing cases** to check nothing gets inflated. The bench idea must stay No-go, the harp idea No-go for its goal, and the to-do app Pivot. Re-run the Exact add-on too: it should probably *stay* Go if…, because the threat from the platform's own free feature is a risk that could kill the business.
- **Avoid tuning to examples:** decide on the rule from the reasoning above, then test. Don't adjust thresholds until one example happens to flip to Go.

## Related

- `EVALS.md` section 5, "Open items for the next round"
- `README.md`, the Example section, which explains why no example reaches Go
