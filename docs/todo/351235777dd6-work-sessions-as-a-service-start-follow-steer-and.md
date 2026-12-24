---
id: 351235777dd6
kind: feature
title: 'Work sessions as a service: start, follow, steer and stop on your other outpost'
seq: 5048
status: done
priority: p1
labels:
    - supervision
created: 2026-12-22T10:59:57.676545Z
assignee: codex-gpt6.3-astra
sprint: 956
sprint_id: 33ea31b0-a7cd-5879-a89f-f1d056eae2ea
sprint_title: 'Agents work together across vendors, owners and outposts: sprint and work sessions as a service'
depends:
    - b409deb98456
points: 5
closed: 2026-12-24T01:24:18.546037Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-23T22:02:00.006233Z
---

MVP scope (triaged 2026-12-23; this part is what to build). Plan: docs/sprint-956-master-execution-plan.md.

Owner-only registered commands over the existing weave and chat verbs, for the owner's other outpost: start a worker on a story, status, the last lines of its output, steer, stop.
- Can only be offered with --owner; any other audience is refused.
- Start, steer and stop pass that outpost's own approval path, bound to the exact request. The owner may pre-approve one sprint. Refused by default.
- Steer reports delivered, held or refused, and why, from what the session already records.
- Stop keeps the work, as `weave kill` does.
- Output passes the existing redaction.
Tests with stand-in agents only: not approved, pre-approved, a member calling, a repeated start, a steer held while a person types.

## Original scope (background only)

Start and stop a session on the other outpost as typed calls: start with a brief, wrap-up, exit; with the owner's approval where the gate asks for one. Today sessions are started by the owner by hand.
Relates 9e8109a9a1ff (sphere run/steer with no SSH) and 573b806935a9 (a command follows its owner to their other outposts).

Acceptance (added after the supervisor read the filing):
- The brief states the authority the managers had to guess: who owns the shared installed binary, the shared hosts and the cloud budget, and what counts as a retry (whether a rerun after a recorded root cause counts toward the three-failure pause; relates 76945659).
- Every vendor receives the same brief record with a task ID, revision, goal, allowed changes, stop conditions, evidence, decision owner and reply route.
