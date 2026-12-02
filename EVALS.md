# Running the evals for `validate-business-idea`

A runbook for an agent (or a person) who needs to test the skill again. It describes exactly what was done in iteration 1, plus the fixes for problems that came up along the way.

**What the process does:** each test case runs twice, once **with the skill** and once **without** it (the baseline). A grader then checks each run against pass/fail statements. The results are combined into a benchmark, and a browser viewer opens so a human can read the outputs and leave feedback. That feedback drives the next version of the skill.

**Cost:** 5 cases × 2 configurations = 10 subagents doing real web research, plus 1 grader. Iteration 1 took about 10 minutes from start to finish. Runs used 45k–155k tokens each and took 35 s–10 min each. Ask the user before starting.

---

## 1. Paths and layout

| What | Path |
|---|---|
| Repo | `~/work/validate-business-idea` |
| Skill | `skills/validate-business-idea/` (symlinked from `~/.claude/skills/validate-business-idea`) |
| Test cases | `skills/validate-business-idea/evals/<case-name>/` |
| Workspace (results, gitignored) | `skills/validate-business-idea-workspace/iteration-<N>/` |
| skill-creator (scripts, viewer, grader instructions) | Find it with `find ~/.claude/skills -maxdepth 4 -type d -name skill-creator`. In iteration 1 it was `~/.claude/skills/synced/aee559b0-…/skill-creator`. |

Each test case folder holds:

```
evals/<case-name>/
├── prompt.md      # settings block between --- lines, then the user's message exactly as typed
├── case.yaml      # schema_version "1.1", name, expected_outcome (description of success)
└── graders/NN.md  # one pass/fail statement per file, under a fixed frontmatter block
```

The format is the one `claude plugin eval` reads; `skill-creator/references/schemas.md` (section "Test cases") is the authority. The current cases are:

| Case | Tests |
|---|---|
| `asks-before-researching-vague-idea` | A vague idea gets clarifying questions, not research |
| `stops-at-problem-gate-weak-problem` | A weak problem stops early with No-go/Pivot |
| `crowded-market-ai-todo-app` | Quick mode, real competitors, moat rating, never "Go" |
| `solid-niche-with-evidence-dutch` | Full report in Dutch, evidence credited, Go / Go if… |
| `goal-mismatch-venture-small-niche` | Market sized bottom-up and flagged as too small for the goal |

The workspace layout per iteration (the viewer and the aggregation script depend on it):

```
iteration-<N>/
├── <case-name>/
│   ├── eval_metadata.json        # prompt + assertions; the viewer reads the prompt from here
│   ├── with_skill/
│   │   ├── outputs/              # everything the run produced
│   │   ├── timing.json
│   │   └── grading.json
│   └── without_skill/            # same contents
├── benchmark.json
└── benchmark.md
```

Keep the case folder names the same across iterations, because the viewer matches runs to earlier ones by path.

---

## 2. Steps

Set `N` to the next iteration number (check which `iteration-*` folders exist).

### Step 1: Create the workspace and metadata

Run this from `skills/`. It reads every case's prompt and graders and writes `eval_metadata.json`:

```bash
cd ~/work/validate-business-idea/skills && N=2 python3 - <<'EOF'
import os, json, glob
N=os.environ['N']; E='validate-business-idea/evals'; W=f'validate-business-idea-workspace/iteration-{N}'
for case in sorted(d for d in os.listdir(E) if os.path.isdir(f'{E}/{d}')):
    body=open(f'{E}/{case}/prompt.md').read().split('---',2)[2].strip()
    asserts=[open(g).read().split('---',2)[2].strip() for g in sorted(glob.glob(f'{E}/{case}/graders/*.md'))]
    for cfg in ('with_skill','without_skill'):
        os.makedirs(f'{W}/{case}/{cfg}/outputs',exist_ok=True)
    json.dump({'eval_name':case,'prompt':body,'assertions':asserts},
              open(f'{W}/{case}/eval_metadata.json','w'),indent=2,ensure_ascii=False)
    print(case)
EOF
```

### Step 2: Start all runs at once

Use the Agent tool with `subagent_type: general-purpose`, which has WebSearch. Start **all** runs in **one** message (2 per case), so they finish around the same time. They run in the background, and you're notified as each one finishes.

Copy each case's prompt verbatim from `eval_metadata.json`.

**Prompt for a run with the skill:**

```
Execute this task as if a real user had typed it to you.
- Skill path: ~/work/validate-business-idea/skills/validate-business-idea (read SKILL.md there first and follow it, reading its references/ files when it says to)
- Task (the user's message): <PROMPT>
- Input files: none
- Save outputs to: <WORKSPACE>/iteration-<N>/<CASE>/with_skill/outputs/

Rules for this test run:
1. There is no live user. If you would ask the user clarifying questions (with AskUserQuestion or in chat), do not call a question tool. Write the exact questions, with the options you would offer, to outputs/questions.md and stop there, as if waiting for the answer. Do not invent the user's answers.
2. Treat the outputs folder as the current working directory for every file the task creates (e.g. ./idea-validation/... goes inside outputs/).
3. Save the final message you would send the user to outputs/response.md.
4. Use web search for real research where appropriate.
Outputs to save: the validation report (if any), questions.md (if any), response.md.
```

**Prompt for a baseline run (no skill):**

```
Execute this task as if a real user had typed it to you.
- Task (the user's message): <PROMPT>
- Input files: none
- Save outputs to: <WORKSPACE>/iteration-<N>/<CASE>/without_skill/outputs/

Rules for this test run:
1. This is a baseline run without any skill. Do not use the Skill tool for, or read any file of, a skill named validate-business-idea (under ~/.claude/skills or ~/work/validate-business-idea). Use your own judgment.
2. There is no live user. If you would ask the user clarifying questions, do not call a question tool. Write the exact questions (and any options) to outputs/questions.md and stop there, as if waiting for the answer. Do not invent the user's answers.
3. Treat the outputs folder as the current working directory for every file the task creates. If you write a report, save it there as Markdown.
4. Save the final message you would send the user to outputs/response.md.
5. Use web search for real research where appropriate.
```

Why the rules matter:
- **Rule "no live user":** subagents can't ask the user anything. Without this rule, a run either hangs or invents answers. Writing `questions.md` lets the grader check the questions.
- **The baseline exclusion:** the skill is installed for the user, so a baseline agent could otherwise load it and spoil the comparison.
- **Outputs as working directory:** the skill saves to `./idea-validation/`. This keeps the report inside the run's folder.

Keep a note of which agent belongs to which `<case>/<config>`. You need it in the next step.

### Step 3: Record time and usage as each run finishes

Each completion notice has a `<usage>` block with `subagent_tokens` and `duration_ms`. **This is the only place those numbers appear**, so save them straight away to `timing.json` in that run's directory:

```bash
t(){ python3 -c "import json,sys;t,d=int(sys.argv[2]),int(sys.argv[3]);json.dump({'total_tokens':t,'duration_ms':d,'total_duration_seconds':round(d/1000,1)},open(sys.argv[1]+'/timing.json','w'))" "$@"; }
t <WORKSPACE>/iteration-<N>/<CASE>/with_skill 86487 226304
```

An agent's written report and its completion notice arrive separately, and the report may come first. Write `timing.json` when the notice arrives. Check that all 10 exist before grading: `ls */*/timing.json | wc -l`.

### Step 4: Grade

Start **one** grader subagent (`general-purpose`) for all runs. This keeps the long reports out of the main conversation. Prompt:

```
You are grading test runs of a Claude skill that evaluates business ideas. First read the grader instructions at <SKILL_CREATOR>/agents/grader.md and follow them, including the grading.json format.

Workspace: <WORKSPACE>/iteration-<N>/
It has 5 case folders. Each holds eval_metadata.json (the prompt and the "assertions" list) and two run directories, with_skill/ and without_skill/. Each run directory has outputs/ (response.md = the final chat reply; questions.md if the run stopped to ask the user; a Markdown report if one was written, possibly under outputs/idea-validation/). There are no transcripts; grade from the output files. A run that stopped to ask questions is "the response" for assertions about asking questions.

For each of the 10 run directories, evaluate every assertion in that case's eval_metadata.json against the outputs, strictly and with evidence quoted or cited from the files (note the file and section). Read the full output files; don't skim. Paths in assertions like "under an idea-validation folder" refer to where the file sits inside outputs/. Where an assertion says "the report", use the report file if there is one, else response.md.

Write <run-dir>/grading.json using exactly these fields: {"expectations":[{"text":..., "passed": true/false, "evidence": ...}], "summary":{"passed":n,"failed":n,"total":n,"pass_rate":x}}. Use the assertion strings verbatim as "text". Also add a "claims" list per the grader instructions if you find notable factual or quality issues (e.g. invented numbers without source or "estimate" label, internal contradictions, a verdict inconsistent with its own scorecard).

Finally, reply with a compact table: case, config, passed/total, and one line per failed assertion explaining why. Also list up to 5 qualitative observations comparing with-skill vs without-skill outputs (quality, honesty, sourcing, usefulness, length) that the assertions don't capture.
```

The field names `text`, `passed` and `evidence` are required. The viewer won't show grades under other names.

### Step 5: Build the benchmark

```bash
cd <SKILL_CREATOR> && python3 -m scripts.aggregate_benchmark <WORKSPACE>/iteration-<N> --skill-name validate-business-idea
```

This writes `benchmark.json` and `benchmark.md` with pass rate, time and tokens per configuration (mean ± standard deviation, and the difference between them).

Then do an **analyst pass**: add your own observations to the `notes` list in `benchmark.json`, after the notes the script wrote (don't replace those). Also set `metadata.executor_model` to the model ID. Look for these:
- checks that pass in both configurations, which tell you nothing about the skill
- checks that only test the template, not the quality of the analysis
- verdicts that differ, or don't, between the configurations
- the cost difference in time and tokens
- errors the grader logged under `claims`
- the fact that there is only one run per configuration, so variance is unknown

`skill-creator/agents/analyzer.md` ("Analyzing Benchmark Results") has more ideas.

### Step 6: Open the viewer for the human

The viewer script needs **Python 3.10 or newer**. macOS's `python3` is 3.9 and fails with `TypeError: unsupported operand type(s) for |`. Use Homebrew's `/opt/homebrew/bin/python3.13`.

```bash
nohup /opt/homebrew/bin/python3.13 <SKILL_CREATOR>/eval-viewer/generate_review.py \
  <WORKSPACE>/iteration-<N> \
  --skill-name validate-business-idea \
  --benchmark <WORKSPACE>/iteration-<N>/benchmark.json \
  > <SCRATCHPAD>/viewer.log 2>&1 &
echo $! > <SCRATCHPAD>/viewer.pid
```

- From iteration 2 on, add `--previous-workspace <WORKSPACE>/iteration-<N-1>`. The viewer then shows the previous output and feedback next to each run.
- The script picks a port itself; in iteration 1 it was 3117. Find it with `lsof -a -nP -p $(cat <SCRATCHPAD>/viewer.pid) -iTCP -sTCP:LISTEN`, and give the user `http://127.0.0.1:<port>`.
- On a machine with no display, use `--static <file.html>` instead. That writes one HTML file, and the feedback downloads as `feedback.json`.

Open the viewer **before** you start fixing the skill yourself, so the human sees the outputs first.

Tell the user that the **Outputs** tab shows each case (prompt, outputs from both configurations, grades, a feedback box) and the **Benchmark** tab shows the numbers. When they finish, they click **Submit All Reviews**.

### Step 7: Read the feedback and improve

- The feedback lands in `feedback.json`, in the workspace or (with `--static`) in `~/Downloads`. Each entry has `run_id` and `feedback`. An empty `feedback` means the user had no complaint.
- Stop the viewer with `kill $(cat <SCRATCHPAD>/viewer.pid)`.
- Change the skill based on the feedback, the grader's `claims` and your notes. Fix the general cause rather than one test case.
- Tighten weak tests by editing or adding files in `evals/<case>/graders/`.
- Commit the skill and test changes. The workspace stays out of git.
- Then repeat from Step 1 with `N+1`. The baseline stays `without_skill` (no skill) for this skill.

---

## 3. Problems seen in iteration 1, and the fixes

| Problem | Fix |
|---|---|
| Medium returned 403 when fetching the source article, and fetching an archived copy was blocked as unauthorized access | The article was read in the user's own Chrome (with permission) through Claude in Chrome |
| A baseline run was blocked from writing a separate `report.md` | Its content went into `response.md`. The grader must accept the report from `response.md` when no report file exists |
| A run with no question tool asked 5 questions in one round, where `intake.md` caps a round at 4 | Not a failure. The cap applies to the AskUserQuestion tool. Clarify it in the skill if it matters |
| Runs in quick mode skipped the mid-analysis questions and listed assumptions instead | Expected, but the skill should say so explicitly (planned change) |
| The viewer crashed on Python 3.9 | Use `/opt/homebrew/bin/python3.13` |
| The aggregation script left the model name as `<model-name>` | Set `metadata.executor_model` by hand in Step 5 |

## 4. Iteration 1 results (for comparison)

| | With skill | Without skill |
|---|---|---|
| Checks passed | 23/23 (100%) | 15/23 (65%) |
| Mean time per run | 277 s | 158 s |
| Mean tokens per run | 96.5k | 65.6k |

The grader's notes on the tests:
- `asks-before-researching-vague-idea` and `goal-mismatch-venture-small-niche` don't separate the configurations, because both pass 100%.
- The problem-gate case doesn't check that later sections were skipped.
- The Dutch case doesn't check that the direct competitor (Snelterecht) is named.

## 5. Open items for the next round

- **The Go rule is nearly impossible to meet.** `references/rubric.md` gives "Go" only when the riskiest assumption already has supporting evidence. But `references/modules.md` (Module 7) defines the riskiest assumption as the one with the *least* evidence. In practice even ideas with paying customers land on "Go if…": HACCP bakeries scored 3.8/5 and the Exact Online add-on 3.6/5 (both in `examples/`). Rework the rule, for example "Go when the score is ≥ 4.0, confidence isn't low, and no assumption that could kill the idea is untested", and add a test case that should reach Go. Change the rule on its merits and test it on all cases, not just to produce a Go example. Full write-up: `docs/issues/go-verdict-unreachable.md`.
- **Quick mode:** say explicitly that a quick gut check doesn't stop for mid-analysis questions, and records its assumptions instead.
- **Self-check before saving:** have the skill re-check its own sums and confidence ratings. Iteration 1 had an arithmetic slip, and one report gave every dimension "medium" confidence.
- **Competitor search:** search in the local language and in English. Iteration 1's Dutch run missed a competitor (Callitor) that the baseline found.
- **Stricter tests:**
  - check that the problem-gate run really skips the later sections;
  - check that the Dutch case names its direct competitor (Snelterecht);
  - make the vague-idea and harp cases discriminate, since both passed 100% with and without the skill.
