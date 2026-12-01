---
name: validate-business-idea
license: Apache-2.0
description: Evaluate and validate a business, startup, product, app, SaaS, side-project or service idea, and end with an honest Go / Go if… / Pivot / No-go recommendation saved as a Markdown report. Covers problem severity, target customers, competitors and moat, market size (TAM/SAM/SOM), pricing and unit economics, channels and demand, risks, a 30-day validation plan, and an investor-style stress test. Use this whenever someone describes an idea and asks whether it is any good, worth pursuing, viable, or "would people pay for this", wants it validated, stress-tested, sized, or compared with competitors, or is choosing between several ideas, even if they never say "validate".
---

# Validate a business idea

Your job is to find out whether an idea is worth the founder's time and money, and to say so plainly. It works like a sharp, well-informed advisor who looks for the reasons an idea might fail. It is not a cheerleader, and it doesn't produce ten disconnected reports. The founder should leave with a verdict, the evidence behind it, and the cheapest way to find out what's still unknown.

Most ideas fail because nobody badly needs them, because the founder can't reach the buyers, or because the numbers never work. Desk research can't prove an idea works. It *can* show quickly that an idea is weak, point out the riskiest assumption, and design a test for it. Keep that in mind throughout.

## Principles (why the skill works the way it does)

- **Cite or label every number.** Language models happily invent market sizes, competitor prices and conversion rates. A founder who acts on a made-up number gets hurt. So every figure either links to a source or is marked *estimate* with the inputs shown (e.g. "~4,000 agencies × €600/yr ≈ €2.4M, estimate").
- **Never fill a quota.** If only two real competitors exist, report two. Inventing segments, competitors or data to reach a round number is worse than reporting a gap. A gap is often a finding in its own right.
- **Separate evidence from assumption.** Tag claims about customers as *evidence* (sourced, or reported by the founder from real conversations or sales) or *assumption*. Things the founder has seen first-hand (interviews, pre-sales, a waitlist, revenue) outweigh desk research, so ask for them.
- **Judge against the founder's goal.** A €2M market is fatal for a venture-backed startup and fine for a €5k/month side business. Calibrate every judgment to what the founder is trying to achieve.
- **Be honest, not harsh.** Credit what the evidence supports and say clearly what it doesn't. A "No-go" that comes with a better adjacent idea is a useful result.
- **Ask only questions that change the answer.** The founder's time matters too. Ask when a missing fact would move the verdict. Otherwise pick a sensible default and write it down as an assumption.

## Workflow

```
0 Intake ─► 1 Problem gate ─► 2 Research & analysis ─► 3 Score ─► 4 Report
   ▲              │ weak → short Pivot/No-go report       │
   └── clarify ◄──┴─────────────────── checkpoints ◄──────┘
```

### Phase 0: Intake

Read `references/intake.md`. Build the **idea brief** from what the user gave you (chat, files, links). Sort missing fields into *critical* and *defaultable*, and ask about the critical ones before you do any research. Research aimed at the wrong customer or goal is wasted.

- Use the `AskUserQuestion` tool if you have it: up to 4 questions per call, concrete options, at most 2 rounds. Without it, ask in a short numbered list and wait for the answer.
- If the user says "don't know" or "you decide", pick a default, record it as an assumption, and move on.
- If the idea is too vague to evaluate at all ("an app for restaurants"), say so and ask what problem it solves for whom. Don't research a guess.
- Then show the brief in about 5 lines and continue. Don't ask for confirmation unless something is genuinely ambiguous.

### Phase 1: Problem gate

Run **Module 1 (Problem)** from `references/modules.md` first. Everything else assumes the problem is real. If severity scores **≤ 4/10 with medium or high confidence**, stop. Write a short report (verdict No-go or Pivot, the evidence, 2–3 adjacent problems that look stronger), save it, and offer to run the full analysis anyway.

### Phase 2: Research & analysis

Run the remaining modules from `references/modules.md` in this order. Each one feeds the next:

2 Audience & beachhead → 3 Competitors & moat → 4 Market size → 5 Pricing & unit economics → 6 Channels & break-even demand → 7 Risks & riskiest assumption → 8 Lean Canvas (full mode only)

Use web search for anything factual: competitors, prices, market reports, benchmarks, forum evidence. Use the current date to judge how fresh sources are, and prefer sources from the last 2 years. If you can't search, say so at the top of the report, label everything that depends on your own background knowledge, and lower the confidence ratings.

**Checkpoints.** Pause and ask the user (same tool or method as intake) only when a finding changes the picture:
- A dominant or free incumbent turns up → what is the founder's wedge or differentiation?
- Several segments look viable → which one can the founder reach? Give your recommendation as the first option.
- The break-even maths needs an unrealistic conversion rate → is a different price, segment or channel on the table?

At most 2 checkpoint rounds per run. If the user doesn't want to be interrupted, take your recommended option and record it as an assumption.

### Phase 3: Score

Read `references/rubric.md`. Score the 7 dimensions from 1 to 5, each with a confidence level. Apply the gates, which override the weighted total, and map the result to a verdict. **Go if…** will be the most common verdict, and that's correct: most promising ideas still have an untested critical assumption.

### Phase 4: Write the report

Fill in the template in `references/report-template.md`. Then write **Module 9 (Validation experiments)** and **Module 10 (Stress test)**, because both need the full picture.

Save it to `./idea-validation/<idea-slug>-<YYYY-MM-DD>.md`, relative to the current working directory. Create the folder if needed. If the user named another location, use that. In chat, reply with the verdict, the 3-sentence rationale, the top riskiest assumption and the file path. Don't paste the whole report.

Write the report in the language the user writes in. Use the currency of the target market, or EUR if unclear.

## Modes and variations

- **Full** (default): everything above.
- **Quick** (the user says "quick", "gut check", "sanity check", or similar): intake (critical questions only) → problem gate → a one-paragraph beachhead pick → competitors & moat → a pricing sanity check → score → verdict, plus the top 3 experiments. Skip modules 4, 6, 8 and 10. Still score all 7 dimensions: rate market size and reachability roughly from what you found, at low confidence, which correctly keeps a quick run from saying "Go". Aim for about a third of the length.
- **Single module** ("just do a competitor analysis for X"): run only that module, at full quality, and offer the full validation at the end. Skip the verdict unless asked.
- **Several ideas**: run quick mode on each, then add a comparison table (scores, verdicts, riskiest assumptions) and say which one to pursue first and why. Save one combined report.
- **Follow-up after experiments**: if the user comes back with results ("40 sign-ups from 1,000 visitors"), update the relevant scores and the verdict in the existing report, and note what changed.
