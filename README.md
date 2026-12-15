# Skills

A small, curated library of Claude Code skills for **coding, planning and UI work**.
22 skills. Every one earned its place on quality gained per token spent, and no two do the same job.

This repo is a **library, not a project**. Do not open Claude Code in it expecting the skills to be active.
You copy only the skills a project needs into that project (see [Import](#import-into-a-project)).

---

## Why it is small

- Every installed skill puts its description in context at the start of every session (roughly 100 tokens each).
  All 22 here cost about 1.7k tokens combined (estimate). Importing only what a project needs costs less.
- On a Claude Pro plan the 5-hour window is mostly spent re-reading context, so fewer, sharper skills beat more skills.
- Skills that run many subagents, generate huge outputs, or duplicate another skill were left out on purpose.

---

## Contents

### 1. Plan and refine (use in this order)
| Skill | What it does | Use when |
|---|---|---|
| `idea-refine` | Expands a vague idea into options, then converges and stress-tests it | You have a rough idea, not yet a spec |
| `spec-driven-development` | Interviews you and writes a spec file (scope, edge cases) before any code | New feature or project with no spec |
| `planning-and-task-breakdown` | Splits the spec into small, ordered tasks | You have a spec and the work is large |
| `incremental-implementation` | Builds one thin slice at a time and checks each | Implementing any multi-file change |

### 2. Engineering core
| Skill | What it does | Use when |
|---|---|---|
| `test-driven-development` | Writes the failing test first, then the code | Adding behavior or fixing a bug with a test |
| `debugging-and-error-recovery` | Finds the root cause before changing code | Anything broke or a test fails |
| `code-review-and-quality` | Reviews a diff on correctness, design, security, performance | Before merging, including your own code |
| `git-workflow-and-versioning` | Clean commits, branches, PRs, releases, changelogs | Committing, opening PRs, cutting releases |
| `security-and-hardening` | Checks auth, input handling, secrets and common vulnerabilities | Anything touching users, data or the network |
| `source-driven-development` | Checks the approach against official docs and cites them | A framework/library where outdated patterns are a risk |

### 3. Efficiency
| Skill | What it does | Use when |
|---|---|---|
| `ponytail` | Smallest change that solves the task, short replies (`lite`/`full`/`ultra`) | Always-on for coding; fights over-engineering and verbose output |
| `graphify` | Turns a codebase into a queryable graph so Claude reads less | Questions about a big or unfamiliar codebase |

### 4. UI and web
| Skill | What it does | Use when |
|---|---|---|
| `frontend-design` | Sets a distinctive visual direction and avoids generic AI looks | **Default** for generating new UI (cheap) |
| `frontend-ui-engineering` | Accessible, responsive, production-quality components and state | Building or changing real UI |
| `impeccable` | Design critique, audit and polish commands (including motion) | **Final pass only** on UI that already exists |
| `break-ui` | Feeds worst-case data to a component and reports what breaks | Before shipping any data-driven UI |
| `pick-ui-library` | Picks a library for a frontend task from a curated list (manual-invoke) | Choosing charts, drag and drop, toasts, state, etc. |
| `mobile-native` | CSS/meta fixes that make a web app feel native on phones | Mobile web, PWAs, full-screen layouts |
| `design-taste-frontend` | Anti-slop frontend rules for professional, plain-styled sites | Company or product sites that must not look AI-made |
| `install-anti-slop` | Installs and configures the anti-slop Oxlint plugins | Adding lint rules that catch generic UI code |

### 5. Writing and creative choices
| Skill | What it does | Use when |
|---|---|---|
| `antialgorithm` | Spots the first, average pick and moves off it with a reason (seed scripts included) | Names, copy, visual style, concepts left open to the model |
| `pfd` | Design, marketing and copy guidance | Copywriting, marketing pages, communication |

---

## How overlaps were resolved

Each job has exactly one owner. If a skill you know is missing, it was cut for overlap or cost.

| Job | Owner | Left out (and why) |
|---|---|---|
| Clarify an unclear request | `spec-driven-development` (asks questions as part of the spec) | `interview-me` (duplicated the spec interview) |
| Stress-test a decision | `idea-refine` (ideas), `code-review-and-quality` (code) | `doubt-driven-development` (spawns reviewers, high token cost) |
| Generate UI | `frontend-design` (look), `frontend-ui-engineering` (accessibility and state) | `ui-ux-pro-max`, `design-taste-frontend` (5-8x the time and cost in a published test), `interface-design`, `ui-styling`, `design-system`, `design` |
| Polish UI and motion | `impeccable` (covers motion too) | `animate`, `choreograph`, `gestures`, `review-animations`, `improve-animations`, `find-animation-opportunities`, `remove-animations`, `animation-performance`, `animation-vocabulary`, `emil-design-eng`, `apple-design` |
| Control output size | `ponytail` | caveman-style terse skills (measured 4-9% real savings) |
| Project context setup | A short `CLAUDE.md` in each project (see below) | `context-engineering`, `constraint-driven-development`, `using-agent-skills` |

**The one rule inside the UI group:** `frontend-design` generates, `impeccable` audits and polishes. Do not run `impeccable` to generate a whole page; in a published test it took about 4x longer and cost about 5-6x more than no skill.

Other skills (CI/CD, observability, migration, docs/ADRs, shipping checklists, API design, performance, Swift, Expo animation, slides, brand, multi-agent delegation, browser DevTools testing) are not here because they are situational. They are still in the private `PitWall-` repo; copy one across only when a project needs it.

---

## Import into a project

A skill is a folder with a `SKILL.md`. Claude Code loads skills from a project's `.claude/skills/` folder. Commit that folder so it works on **Claude Code on the web**, where your home folder does not persist between sessions, and on the desktop app.

### Option 1: the import script (recommended)

```bash
# from a clone of this repo
./import.sh /path/to/your-project core          # a bundle
./import.sh /path/to/your-project ui            # another bundle
./import.sh /path/to/your-project ponytail break-ui   # individual skills
./import.sh --list                              # show bundles and skills
```

Then, in the target project:

```bash
git add .claude/skills && git commit -m "Add Claude skills"
```

### Option 2: copy by hand

```bash
mkdir -p your-project/.claude/skills
cp -r skills/test-driven-development your-project/.claude/skills/
```

### Option 3: the open `skills` CLI
```bash
npx skills add 09avyan/Skills --skill ponytail
```
Check what it writes before committing. Behavior can change between versions.

### Bundles

| Bundle | Skills | Import when |
|---|---|---|
| `core` | idea-refine, spec-driven-development, planning-and-task-breakdown, incremental-implementation, test-driven-development, debugging-and-error-recovery, code-review-and-quality, git-workflow-and-versioning, ponytail | Every coding project |
| `secure` | security-and-hardening, source-driven-development | Projects with users, data or fast-moving frameworks |
| `ui` | frontend-design, frontend-ui-engineering, impeccable, break-ui | Any project with a frontend |
| `ui-extras` | pick-ui-library, mobile-native | Frontend projects that need library choices or mobile polish |
| `codebase` | graphify | Large or unfamiliar codebases |

### Do not import everything
Importing all 18 into every project defeats the purpose. A typical backend project needs `core` (about 9 skills). A typical frontend project needs `core` + `ui`.

---

## Recommended workflow

1. **Vague idea:** `idea-refine`
2. **Clear intent:** `spec-driven-development`, which writes `SPEC.md`
3. **Large work:** `planning-and-task-breakdown`, which writes the task list
4. **Build:** `incremental-implementation` with `test-driven-development`; use `debugging-and-error-recovery` when something breaks
5. **UI:** `frontend-design` to generate, `break-ui` to stress-test, `impeccable` to polish last
6. **Before merging:** `code-review-and-quality`, plus `security-and-hardening` if relevant
7. **Commit and ship:** `git-workflow-and-versioning`

### Add a per-project `CLAUDE.md` (stands in for the removed context skills)
Keep it under about 500 tokens: the stack, the commands to run tests and build, naming and layout rules, and for UI projects a short design tokens section (colors, fonts, spacing, component rules). Project-specific facts raise output quality more than extra general skills do.

### Habits that protect your usage limit
- Run `/context` in a fresh session; if it is above about 20% before you type anything, remove skills or trim `CLAUDE.md`.
- Use Sonnet by default and keep Opus for planning.
- `/clear` between unrelated tasks; `/compact` at about 60% context.
- Name the files you want read instead of letting Claude explore.

---

## Rules for adding a skill here

A skill enters only if all are true:
1. It beat your current setup on one real task (quality, not just novelty).
2. No existing skill already owns that job. If one does, replace it instead of adding.
3. Its description is short, and it does not spawn many subagents or generate large outputs.
4. You verified its source and license.

Remove a skill if you have not used it in a month.

---

## Sources and licenses

Skills here come from different authors. Their licenses are not all verified, so check each skill's own `LICENSE` or frontmatter before reusing or redistributing.

| Skill | License or note |
|---|---|
| `frontend-design` | Anthropic; see `skills/frontend-design/LICENSE.txt` |
| `impeccable` | Apache 2.0 (declared in its `SKILL.md`) |
| `ponytail` | MIT (declared in its `SKILL.md`) |
| `spec-driven-development`, `planning-and-task-breakdown`, `incremental-implementation`, `source-driven-development`, `test-driven-development`, `debugging-and-error-recovery`, `code-review-and-quality`, `git-workflow-and-versioning`, `security-and-hardening`, `idea-refine` | Appear to come from the public `addyosmani/agent-skills` set (not verified here); confirm the upstream license |
| `graphify`, `break-ui`, `pick-ui-library`, `mobile-native` | Origin not recorded; confirm before sharing |

**This repository is currently public.** If the licenses above are not confirmed, make the repo private (GitHub: Settings, General, Danger Zone, Change visibility) until they are.
