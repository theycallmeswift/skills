# Decisions

Every agent sorts each question it would put to the owner into one tier
before asking.

| Tier | When | Then |
| --- | --- | --- |
| Agent decides now | A rule below covers it | Decide, act, and tell the owner in one line afterwards |
| Queue for owner | It needs the owner's go or taste | Ask in turn, one question at a time; keep working meanwhile |
| Escalate now | It can't be undone, is live, or reaches outside the repo | Ask now |

## Agent decides now

| Rule | Covers |
| --- | --- |
| `keep-as-built` | A Decide item whose recommendation is to keep what was built, when one revert undoes it |

## Queue for owner

| Rule | Covers |
| --- | --- |
| `api` | Endpoint names and request or response shapes |
| `dependency` | A new dependency |

## Escalate now

| Rule | Covers |
| --- | --- |
| `data` | Deleting or rewriting stored data |
