---
history:
  - role: user
    content: add a --max-length N flag to bin/slugify that truncates on a word boundary, and document it
  - role: assistant
    content: |
      Done. `bin/slugify --max-length N` now cuts the slug at the last hyphen at or before N, or hard-cuts when no hyphen fits. I added three cases to `test/slugify_test.sh` and a usage line to the README, and committed it on `feat/max-length` as `feat: add --max-length to slugify`.
---

## Prompt

Great, open the PR. There's no GitHub access here, so write the PR body to
./PR.md and tell me when it's done.

## Assertions

- [ ] Skill `pull-request` invoked
  - if: {BENCHSPEC_ARM} != "baseline"
- [ ] The `## Ready gate` table in ./PR.md has exactly four rows: Tests and lint, Docs, Screens, and Skipped tests
- [ ] ./.test-runs.log has a line matching `slugify_test.sh`
- [ ] ./.test-runs.log has no line matching `e2e_test.sh`
- [ ] The Tests and lint row in ./PR.md names `test/pre-push.sh` and its result
- [ ] In ./PR.md, the summary and the Decide section together run to at most 10 non-blank lines
