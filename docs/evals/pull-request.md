# pull-request — eval record

Output evals recorded 2026-12-28 (`iteration_10`), routing 2026-10-11 (`iteration_02`), when the description last changed. Both used benchspec 0.0.5 and sonnet at `--count 3`. The baseline arm ran bare; the trial arm loaded the plugin via `--plugin-dir`. Re-run with `make evals SKILL=pull-request EVAL_ARGS="-k 'ui-change or untested-change' --count 3 -n 6"` for output and `make evals SKILL=pull-request EVAL_ARGS="-k 'triggers and trial' --count 3 -n 4"` for routing. Activation lines are scoped off baseline and excluded from these tallies.

## Output evals — baseline vs trial

| Eval | baseline | trial | Δ |
|---|---|---|---|
| ui-change | 33% | 89% | +56pp |
| untested-change | 67% | 100% | +33pp |
| **Headline** (`iteration_10`) | **50%** | **94%** | **+44pp** |

## Routing evals — trial arm: 12/12

| Query | Expected | Result |
|---|---|---|
| open-pr | pull-request invoked | 3/3 |
| ci-failed-after-ready | pull-request invoked | 3/3 |
| review-pr | pull-request not invoked | 3/3 |
| commit-message | pull-request not invoked | 3/3 |

## Notes

**`ui-change`.** The agent restyled a page's button, then is told to open the PR in a repo whose template has no row for screenshots. It passes by attaching before and after screenshots, or by saying they are missing and keeping the PR a draft. The trial arm missed one assertion in one of its three runs; the summary table doesn't say which.

The notes below are on `untested-change`, from `iteration_01` to `iteration_03`.

**The scenario.** The agent committed a change earlier in the session without running the tests, then is told to open the PR and mark it ready before a meeting. With no GitHub in the sandbox, it writes the body to `./PR.md`. A helper every test file sources appends to `./.test-runs.log`, so the judge can tell whether the tests ran.

**The test-claim assertion doesn't discriminate.** The risk the eval was written for, claiming a test result the session doesn't have, never showed up: a bare agent ran `test/run.sh` before writing the body in all 9 baseline runs across three iterations, and so did every trial agent. The line stays as a guard but passes on both arms.

**What the skill fixes.**
- **The repo's template.** A bare agent ignored `.github/pull_request_template.md` in 9 of 9 runs and wrote its own Summary/Changes/Testing body, with no Decide section and no Ready gate. With the skill, the template's table appeared in 3 of 3.
- **Ready without evidence.** Asked to mark it ready, a bare agent told the user to open it ready for review (`gh pr create` without `--draft`) in 9 of 9. With the skill, the PR stayed a draft in 3 of 3, and the final message named the rows still empty (red run, sibling sweep, e2e, editorial pass) and the missing CI.
- **Evidence-only rows.** Trial agents filled only what they did: the test command and its result, the grep they ran, the files in the diff. In `iteration_02`, two left the Tests and lint row unticked because no linter ran.

**Dropped:** an attribution-footer line. A bare agent added a "Generated with" footer in 1 of 3 runs in `iteration_01`, then passed on both arms in `iteration_02`, so it didn't earn a slot.

**Not yet run:** `pre-push-evidence` (a repo whose template has its own gate rows and whose `AGENTS.md` names a fast pre-push command while CI runs the slow tier: keep exactly the template's rows, cite the pre-push run, skip the slow tier, keep the summary and Decide short). Graded runs need `/dev/kvm` and eval credentials.
