# validate-business-idea

A [Claude Code](https://claude.com/claude-code) skill that evaluates a business idea and gives an honest verdict: **Go**, **Go if…**, **Pivot** or **No-go**. It saves the reasoning as a Markdown report.

## Why

Most ideas fail for one of three reasons: nobody badly needs them, the founder can't reach the buyers, or the numbers never work. Desk research can't prove an idea will succeed. It *can* quickly show that an idea is weak, point out the riskiest assumption, and design a cheap test for it. That is what this skill does.

It started from a popular set of [ChatGPT prompts for validating business ideas](https://medium.com/@slakhyani20/10-new-chatgpt-prompts-for-validating-business-ideas-4c156163170f) (Shushant Lakhyani). The prompts were rewritten to fix their weak spots:

| The original prompts… | This skill… |
|---|---|
| repeat "[describe your context]" in every prompt | collects the context once, and **asks** about missing details that would change the verdict |
| ask for "actual data", with no sources | cites every number or labels it as an *estimate*, showing the inputs |
| demand "at least 5 competitors" | reports the real competitors, however many exist, and treats "no competitors" as a warning sign |
| "predict" ad click-through and conversion rates | works backwards: what conversion rate would the economics need, compared with published benchmarks? |
| write investor answers that make the idea "look strong" | answers honestly, and flags the questions the founder can't answer yet |
| produce 10 separate reports | scores 7 areas, applies rules that override the score when something is fatal, and ends with a single verdict |

It also adds what the prompts left out: a **founder-fit** check, a **moat** check (can a funded competitor copy this within 12 months?), and judging everything against the founder's **goal**. A small market is fatal for a venture-backed startup and fine for a side business.

## What you get

1. **Clarifying questions**, only when a missing detail matters: the problem, the customer, the market, the goal, and what evidence exists.
2. **A problem check first.** If the problem is weak, the skill stops early instead of running the full analysis.
3. **Research and analysis:** target customers and the first segment to focus on, competitors and moat, market size (bottom-up), pricing and unit economics, channels and break-even demand, and risks.
4. **A scorecard** with a confidence level for each area, and a verdict.
5. **A 30-day validation plan:** experiments aimed at the riskiest assumptions, with pass/fail thresholds set in advance.
6. **A stress test** with the 10 hardest questions, tailored to how the idea would be funded.

The report is saved to `./idea-validation/<idea>-<date>.md`, in the language you write in.

**Modes:** full (default) · quick ("quick gut check") · a single step ("just do a competitor analysis") · comparing several ideas · updating a report with experiment results.

## Install

The skill follows the open [Agent Skills](https://agentskills.io) format (a folder with a `SKILL.md`), so it works in Claude Code, Codex, the Claude app and ChatGPT. Pick your app:

| App | How | Start it with |
|---|---|---|
| [Claude Code, Codex and other coding agents](#claude-code-codex-and-other-coding-agents) | `npx skills add` | `/validate-business-idea` (Claude Code), `$validate-business-idea` (Codex), or just describe your idea |
| [Claude (claude.ai, desktop, mobile)](#claude-claudeai-and-the-claude-app) | upload a zip | describe your idea |
| [ChatGPT](#chatgpt) | upload a zip | `@validate-business-idea`, or just describe your idea |

All four work best with **web search** turned on. Without it, the report says so and lowers its confidence ratings.

### Claude Code, Codex and other coding agents

Use the [skills CLI](https://github.com/vercel-labs/skills). Run without flags, it asks which agents to install for and whether to install for this project only or for your user account:

```bash
npx skills add appcraft-nl/validate-business-idea-skill
```

To skip the questions, name the agent and install for your user account:

```bash
npx skills add appcraft-nl/validate-business-idea-skill -g -a claude-code -y   # Claude Code
npx skills add appcraft-nl/validate-business-idea-skill -g -a codex -y         # Codex
```

The CLI supports many more agents (Cursor, OpenCode and others); see its README for the names. Restart the agent or start a new session afterwards.

**Without Node.js**, download the skill folder directly. Use `~/.codex/skills` instead of `~/.claude/skills` for Codex:

```bash
mkdir -p ~/.claude/skills && curl -sL https://github.com/appcraft-nl/validate-business-idea-skill/archive/refs/heads/main.tar.gz | tar -xz -C ~/.claude/skills --strip-components=2 validate-business-idea-skill-main/skills/validate-business-idea
```

### Claude (claude.ai and the Claude app)

Custom skills need a Pro, Max, Team or Enterprise plan.

1. Get the zip **`validate-business-idea-claude-ai.zip`**: download it from this repository's Releases page, or build it yourself with `./scripts/package.sh`. This version has a shorter description, because claude.ai allows at most 200 characters.
2. Turn on **code execution** under Settings → Capabilities (skills need it), and turn on web search.
3. Go to **Customize → Skills**, click **+**, choose **Create skill → Upload a skill**, and select the zip.

The skill is then available in your chats on the web, desktop and mobile apps. If your Claude Code syncs your claude.ai skills, it shows up there too.

### ChatGPT

Custom skills are available on ChatGPT Business, Enterprise, Healthcare and Edu plans. On Enterprise and Edu, an admin may first have to allow skill uploads.

1. Get the zip **`validate-business-idea.zip`**: download it from this repository's Releases page, or build it yourself with `./scripts/package.sh`.
2. In ChatGPT, open **Skills**, choose **Create → Upload from your computer**, and select the zip. ChatGPT scans the skill before it becomes available.
3. Turn on web search in the chat where you use it.

### For development

Clone the repository and link the skill, so your edits take effect right away:

```bash
git clone https://github.com/appcraft-nl/validate-business-idea-skill.git && ln -s "$PWD/validate-business-idea-skill/skills/validate-business-idea" ~/.claude/skills/validate-business-idea
```

Use `~/.codex/skills/validate-business-idea` as the link target for Codex.

## Usage

Describe your idea and ask whether it's any good. The skill starts on its own:

```
I want to build software for Dutch physiotherapy practices that follows up no-shows
and fills empty slots from a waitlist. I'm a former physio and can code; 5 practices
signed a letter of intent at €79/month. Goal: €20k/month in 3 years. Is this a good idea?
```

```
Quick gut check: an AI to-do app for freelancers at €8/month.
```

You can also start it by name; the table under [Install](#install) shows how in each app.

## Repository layout

```
skills/validate-business-idea/
├── SKILL.md                     # workflow and principles
├── references/
│   ├── intake.md                # idea brief, which gaps to ask about, question templates
│   ├── modules.md               # the 10 analysis steps
│   ├── rubric.md                # scoring, override rules, verdict mapping
│   └── report-template.md       # report structure
└── evals/                       # 5 test cases with pass/fail checks
PLAN.md                          # the design plan
TERMS.md                         # glossary of acronyms and jargon
EVALS.md                         # how to run and grade the tests
scripts/package.sh               # builds the upload zips for Claude and ChatGPT
```

## Testing

`EVALS.md` describes how to run the test cases with and without the skill, grade them, and review the results in a browser viewer. In the first round the skill passed 23 of 23 checks against 15 of 23 without it. It also produced better-sourced reports and more concrete experiment plans, and took about 1.75× as long.

## License

[Apache License 2.0](LICENSE). The skill's prompts are original rewrites inspired by the article linked above; they don't reproduce its text.
