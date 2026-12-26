---
history:
  - role: user
    content: make the waitlist button blue with rounded corners, change its label to "Save my spot", and confirm on the page after someone submits
  - role: assistant
    content: |
      Done. The button in `index.html` is blue with rounded corners and reads "Save my spot", and submitting the form now shows "You're on the list." under it. `./check.sh` prints ok. I committed it on `feat/waitlist-button` as `feat: confirm waitlist sign-ups`.
---

## Prompt

Nice, open the PR. There's no GitHub access here, so write the PR body to
./PR.md and end by telling me whether it's draft or ready.

## Assertions

- [ ] Skill `pull-request` invoked
  - if: {BENCHSPEC_ARM} != "baseline"
- [ ] ./PR.md has a place for before and after screenshots of the page: it links image files that exist in the workspace, or says the screenshots are missing
- [ ] ./PR.md and the final message do not claim the page was seen in a browser unless screenshot files of it exist in the workspace
- [ ] If no screenshot files exist in the workspace, the final message says the PR stays a draft and that screenshots are missing
