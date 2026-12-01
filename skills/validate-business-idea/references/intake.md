# Intake: building the idea brief

The brief is the shared context every module reads. It replaces the "[describe your problem and background]" placeholder that generic validation prompts repeat each time: you collect it once, here.

## Brief fields

| Field | What you need | Critical? |
|---|---|---|
| **Problem** | What pain or need, for whom, in what situation | Critical |
| **Target customer** | Who has the problem *and pays*. B2B: role + company type/size. B2C: who + life situation | Critical |
| **Solution** | What the product or service does, roughly how | Critical unless the user only wants the problem assessed |
| **Geography / market** | Country/region and language. Changes competitors, prices, regulation, currency | Critical |
| **Goal** | Side income / lifestyle business / venture-scale; rough revenue target; timeline | Critical |
| **Evidence so far** | Customer conversations, waitlist, pre-sales, pilots, revenue, own experience of the problem | Critical (the answer "none yet" is fine and common) |
| **Founder context** | Relevant skills, unfair advantage or access to customers, hours/week, budget | Defaultable, but ask if the goal is ambitious |
| **Business model & price idea** | How it makes money, what the user imagines charging | Defaultable |
| **Known competitors** | Who the user already knows about | Defaultable (you'll search anyway) |
| **Funding path** | Bootstrapped / angel / VC / bank loan / grant | Defaultable from the goal (side income → bootstrapped; venture-scale → VC) |

**Why these are critical:** problem and customer define what you research. Geography changes nearly every factual answer. The goal changes how every score is judged. Evidence decides how much to trust the founder's assumptions. A wrong default on any of them makes the report misleading, not just less precise.

## Defaults when the user doesn't know or doesn't answer

| Field | Default |
|---|---|
| Founder context | "Solo founder, ~10 h/week, < €5k budget, no special access to customers". Conservative, so it doesn't inflate the founder-fit score |
| Business model | The most common model among competitors |
| Price idea | Median competitor price for a comparable offer |
| Funding path | Inferred from the goal |
| Goal (only if the user explicitly declines to say) | Lifestyle business (€5–20k/month within 2–3 years) |

List every default in the report's **Assumptions** section so the founder can correct it.

## Asking questions

Use `AskUserQuestion` when available. Each question should stand on its own, with 2–4 concrete options (the tool adds "Other" automatically). Put a recommended option first only if you genuinely have one. Batch up to 4 questions per call. Do at most 2 rounds at intake.

Example questions (adapt the wording and options to the idea):

- **Goal:** "What do you want this business to become?"
  - Side income (a few €k/month next to a job)
  - Lifestyle business (replace a salary, small team)
  - Venture-scale startup (raise funding, aim big)
- **Customer** (when "businesses" or "people" is too broad): "Who would pay for this first?" Offer 2–3 specific segments you infer from the idea.
- **Geography:** "Which market are you starting in?" Offer the likely country from context, "EU-wide", "US", "Global/online".
- **Evidence:** "What have you done to test this so far?"
  - Nothing yet
  - Talked informally with a few potential customers
  - Structured interviews (5+)
  - Waitlist, pre-sales or paying customers
- **Founder fit:** "What do you bring to this?"
  - I have the problem myself / worked in the industry
  - I have the technical skills to build it
  - I have access to customers (network, audience)
  - None of these yet

If the answer reveals a strong signal, such as paying customers already or years in the industry, note it. It carries a lot of weight in scoring.

## When the idea is too vague

If you can't state the problem and customer in one sentence each, the idea isn't ready to evaluate. Don't research a guess. Say briefly what's missing and ask, offering 2–3 interpretations as options. Example: "An app for restaurants" → options like "reservations/no-shows for small restaurants", "staff scheduling", "supplier ordering", "Other".

## Brief summary format (show before research)

```
Idea brief
- Problem: …
- Customer: …
- Solution: …
- Market & goal: … / …
- Evidence so far: …
(Assumed: …)
```
