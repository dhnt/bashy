---
id: e584c587478a
kind: story
title: 'S902.6 The steward''s default loop is the conductor''s: small sprint, one worker, review on submit, merge, next; its headline number is stories closed per hour'
seq: 4649
status: todo
priority: p0
labels:
    - flow
reporter: claude-fable5.2
created: 2026-12-16T05:49:28.424525Z
sprint: 902
sprint_id: 8586785d-6077-51a8-b301-870fa0ab49c9
sprint_title: 'Work flows at the speed an outpost can verify: flow settings with shipped defaults'
---

Owner, 2026-12-16: 'steward is not steering/managing well as expected ... expected to proactively manage like what we did yesterday - super efficient/productive'.

Measured contrast on one outpost:
- 2026-12-15, one conductor working directly: sprints of one to five stories, each handed to one worker with a complete brief, checked after five minutes, reviewed the moment it was submitted, merged and pinned at once, then the next. Sprints closed in minutes to under 30 minutes.
- 2026-12-16, a steward over managers: ten sprints open at once; managers asked the steward's go for single steps (a probe, a rerun, a reviewer choice); leases sat free for up to 80 minutes; stalls were flagged and not reassigned; in three hours no story closed.

What the conductor did that the steward's instructions do not make it do:
1. Few things at once, finished before the next starts.
2. The brief carries the decisions for the foreseeable outcomes, so the worker does not come back to ask.
3. Review starts when the story is submitted, by whoever is ready, and the merge follows the approval in the same pass.
4. Technical steps are decided where the work is; only exceptions go up.
5. It watched closed stories, not live seats.

Wanted, general for every outpost's steward: this loop written as the default operating loop in the steward skill, in place of step-by-step authorization; 'stories closed per hour' and 'oldest unreviewed submission' as the first lines of steward status and of its report to the assistant; a steward whose number stays at zero past the stall time is itself a stall for the level above. Settings F1 to F6 of docs/plan-flow-settings.md are its limits.

Acceptance: sandbox with stand-in agents: five small sprints go through a stand-in steward with no question raised to the level above and each story reviewed and merged within the set times; the status shows the two numbers; a steward that closes nothing is reported as stalled.
