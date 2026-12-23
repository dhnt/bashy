# Sprint 965: both demos work on current code

Status: MVP cut on 2026-12-23 from Sprints 919, 922, 928 and 942 at the owner's
request. Hosts by role.

## Goal

The Riverside Bikes recipes and the on-call elf demo (with its Santa Mode parts)
pass on current code, from a clean start, with fakes only.

## Stories, in order

| # | Story | Pri | Pts | Work |
|---|---|---|---|---|
| 1 | `90861d75997e` run both demos | p1 | 5 | run first, list what broke by name, then fix |
| 2 | `c9383707b94c` paid-work recipe, budget to payout | p1 | 3 | seated run, agents and fakes only |
| 3 | `3dcc085216c6` ordinary approval through an assistant | p1 | 3 | sandbox with a stand-in assistant and hub |
| 4 | `a362ef47982a` --help never acts | p1 | 2 | independent |
| 5 | `92fc2509ba0c` failing profile-card test | p1 | 1 | independent |

Stories 4 and 5 can run beside 1. The last recorded elf pass is 2026-12-17, 10
of 10; about 360 commits have landed since.

## Rules

- Cause before fix, each fix with a test. A gap that is not small becomes a
  todo and is reported.
- A step that needs a model key and has none is NOT_RUN, never passed.
- Ordinary approvals only. How a person answers a reserved approval is Sprint
  966's design; nothing here changes it.
- The published tag `openclaw-challenge-2026` is never moved.

## Prior art

Both demos, their runners and their fakes exist. No new runner, no new feature.

## Checks

Both demos on the gate host's Linux system on the final pins; focused tests for
each fix; the agent-identity judge if `pkg/bus`, `pkg/principal` or the front
door changed. Module drift clean. No deploy, no release, no real account.
