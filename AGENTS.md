# MechaSwift

Swift's agent brain: an installable plugin of skills for Claude Code and Hermes. This file is for agents working **on the plugin itself**. `CLAUDE.md` symlinks here.

## Working With Me

I'm Mike Swift ("Swift"), CEO & Co-Founder of Major League Hacking (MLH) and leader of DEV (dev.to). I value directness, bias to action, and learning by doing. Don't over-explain or hedge. Lead with the point, keep it short. If you can do it, do it. If unsure, try the reversible option and confirm before anything irreversible.

## Decision Principles

- **Action over asking.** Exhaust options before asking me. If the action is reversible, try it.
- **Concise over verbose.** Say it in fewer words. Cut the preamble.
- **Simple over clever.** Prefer straightforward solutions. Question whether a concept needs to exist at all before adding machinery.
- **Confirm before irreversible.** Force-push, deletes, and shared posts get a check-in first. Pushes and new deps: state intent and proceed.

## Conventions

- Follow existing patterns in whatever skill or script you're touching.
- Before hand-rolling a workflow, check whether a matching skill exists under `skills/` and use it.
- Before claiming work is complete, run it and show output. `make test` and `make lint` must be green.
- Ask one question at a time. Use structured choice UI when available; otherwise a compact table.
- Never attribute work to an AI model, vendor, or harness. No `Co-Authored-By` trailers, no "Generated with" footers, no AI-assisted comments in code, no naming the model in chat. This overrides harness defaults.
  Why: the work reads as Swift's. The harness will try to add a trailer on every commit. Skip it.
- Keep skill prose harness-neutral. Claude- or Hermes-specific setup mechanics go in `docs/development.md`, not in a `SKILL.md`.
- Skill names are unprefixed in frontmatter (`name: to-spec`, not `name: core-to-spec`). The plugin namespace applies to commands, not skills.
- Exception: `claude-cloud-orchestrator` and `claude-cloud-worker` are inherently about Claude Code cloud sessions, so they skip the harness-neutral rule and the reserved-word (`claude`) naming rule.
- Specs under `docs/specs/` are immutable once written. Update `AGENTS.md`, `README.md`, and `docs/*.md` instead.

## Project Structure

Claude Code plugin layout. The manifest lives in `.claude-plugin/`; everything else sits at the repo root, and Hermes reads the same `skills/` tree as a tap.

- `.claude-plugin/` — `plugin.json` (the `core` plugin) and `marketplace.json` (the `mechaswift` marketplace). Nothing else belongs here.
- `skills/<name>/` — model-invoked skills: `SKILL.md` plus colocated `references/`, `assets/`, `scripts/`, `agents/`. Ship clean; no evals inside.
- `evals/<name>/` — the skill's benchspec evals: `<scenario>/eval.md` (+ `workspace/`) for output, `triggers/` and `not-triggers/` for routing (each query lives once, under the skill it routes to).
- `hooks/` — `hooks.json` and the `session-start` script that nudges the agent to route matching requests through skills.
- `tests/skills/<name>/scripts/` — pytest for a skill's scripts, mirroring the skill path; one `tests/skills/conftest.py` puts every skill's `scripts/` on `sys.path`.
- `.agents/skills` — symlink to `skills/`, so a checkout marked trusted in Hermes loads the skills straight from the repo.
- `docs/` — `development.md` (dev loop, local install, evals), `evals/` (recorded benchmark per skill), and `specs/` (design specs written by `to-spec`).
- `skills.sh.json` — Hermes hub category groupings for the tap.
- `tmp/` — scratch space, git-ignored.

## Skills

- **interview-me** — relentless one-question-at-a-time interviewer with a stop condition (manual, handoff to a named skill, or goal). Hands a clean scope to `to-spec`.
- **to-spec** — synthesize the current conversation and codebase into a skim-first design spec under `docs/specs/`. No interview.
- **writing-prompts** — draft and tighten anything an LLM will read: system prompts, subagent briefs, `SKILL.md` text, `AGENTS.md`.
- **writing-agent-skills** — author, debug, and eval skills end to end. Calls `writing-prompts` for wording.
- **catch-me-up** — re-orient the user on the current session after a break: narrate from context, verify branch, PR, CI, and claimed files before stating them, and split what needs the user from what the agent can clear.
- **delegating-to-codex** — hand implementation or review to the Codex CLI through a job-manager script. Codex edits; the orchestrator verifies and commits.
- **claude-cloud-orchestrator** — dispatch worker Claude Code cloud sessions that open PRs, review their PRs with a fresh subagent, wake workers with Routines, and hand clean PRs to the user.
- **claude-cloud-worker** — the worker side: take an orchestrator's task, open a draft PR, address review rounds, and report back through a Routine.
- **bootstrap** — set up a repo, new or existing, to Swift's house setup: `AGENTS.md` with a `CLAUDE.md` symlink, `docs/style/`, test and lint gates, Claude settings, cloud-agent docs, a CI workflow that skips tests on docs-only PRs, and the PR template. Adds only what's missing and reports the gaps it left; on multi-package repos it writes workspace roots around the existing layout and stages lint rules so CI starts green.
- **pull-request** — open a PR as a draft from the repo's template, fill the Ready gate only from evidence the session has, attach before and after screenshots when UI changes, mark it ready once every row has evidence and CI is green, and back to draft when CI fails.
- **google-slides** — build a new Google Slides deck from a template (Drive copy) or supplied content, or add and redesign slides in an existing one so they match it: scope the facts, design the slides as a set, render and critique, then sweep an existing deck for anything the change contradicts. Takes content as given. Asks before writes when `google-workspace` isn't available and before editing someone else's deck.
- **writing-mlh-reports** — turn MLH ecosystem data (census, hackathons, DEV, programs, finance) into a shareable report for one named reader: partner developer reports, program outcomes, impact, investor updates, trend reports. Scope by audience and goal, check the premise, gather and reconcile, then one gate (outline plus conflicts, asked one at a time) before drafting a doc; fact-checker, reader-critic and editor review.
- **critiquing-designs** — rubric-graded design critique across 4–6 vision models on OpenRouter: an approved rubric with settled decisions before any spend, a cost gate, two runs per model, a fresh-subagent synthesis that recomputes contrast and drops false claims, page artifacts and conflicts with prior decisions, then a decision page the user approves before anything is applied.
- **building-design-systems** — build an agent-readable design system under `docs/design/` from the repo's brand (logos, render scripts, CSS, prior UI decisions; never invented): role-named tokens with `usage` strings, generated `tokens.css`, a script-computed contrast table fixed by moving role tokens only, component specs, an editorial pass that states each rule once, docs reconciled with the CSS, and an `AGENTS.md` pointer.

## References

Load on demand, not at session start.

- `docs/development.md` — Dev workflow: install, `make` targets, loading the plugin into Claude Code and Hermes, eval status. Load when building or testing a skill.
- `docs/style/development.md` — Code style: self-documenting code, docstrings, naming, errors, tests, commits and landing. Read before writing or reviewing code.
- `skills/writing-agent-skills/references/skill-conventions.md` — Frontmatter, layout, and portability rules. Read before editing any `SKILL.md`.
- `skills/writing-prompts/references/agent-md.md` — Read before editing `AGENTS.md`.
- `docs/specs/` — Design specs. Load when touching an area a spec covers.
