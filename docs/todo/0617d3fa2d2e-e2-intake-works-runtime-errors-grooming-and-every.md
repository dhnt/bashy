---
id: 0617d3fa2d2e
kind: story
title: 'E2 Intake works: runtime errors, grooming and every other source land in the backlog'
seq: 4713
status: done
priority: p0
labels:
    - workflow
reporter: claude-fable5.2
created: 2026-12-16T22:01:54.567776Z
assignee: muse-wonder
sprint: 917
sprint_id: b994555f-6a8b-559d-8332-14e318452864
sprint_title: 'Auto evolve, started with the person: a steward per outpost, intake that works, triage as a human session'
closed: 2026-12-17T21:45:14.626261Z
closed_by: claude-fable5.2-s917
submitted_by: muse-wonder
submitted: 2026-12-17T20:21:14.273577Z
---

Owner, 2026-12-16: 'the intake should work, i.e. a runtime error will get logged into the backlog, so are backlog grooming and all other sources.'

Inspect first, source by source, and record for each whether an item really arrives in the backlog today: failed commands and refused flags (the automatic feedback items, seen arriving on 2026-12-16), errors of services on the outpost, findings from reviews and retros, stalls and parked sprints, the person's direction in a session, grooming of the backlog itself (duplicates, stale items).
Then fix only the sources that do not arrive. An intake item is a backlog story with its source and evidence; intake never starts work.
Test: one automated case per source: the event happens, the story is in the backlog with its source.

Note 2026-12-17 (for the inspection, not a decision): yoke 29492384 changed where one source lands. A failed command or refused flag captured by the feedback drain is now filed in the host todo store (the per-reporter list under the bashy home), never in docs/todo of the repository the command ran in; the owner asked for that because the repository copies left every checkout dirty. Records labelled bashy-source already went to the host store. So for this source 'the backlog' is the host store, and a repository's own todo list no longer shows new automatic items. The explicit verb bashy feedback request still files in the current repository. Whether triage reads the host store is for this story to check.

## Inspection (2026-12-17, conductor; read-only, at the 12-17 heads)

Every intake filing goes through `issue.File` (yoke `pkg/issue/intake.go`), which marks the item `feedback:SOURCE`. Stores: host = the per-owner list under the bashy home; repository = `docs/todo`; app = the shaped app's own list.

| Source | Arrives as a backlog item? | Where | Also triggers |
|---|---|---|---|
| Failed commands and refused flags | Yes, but late: capture writes an outbox record, and the item is filed only when the drain runs, which only inbox delivery starts | host, reporter's list | a triage card |
| Panic, self-heal, telemetry-detected errors of bashy | Yes, after the same drain | host, steward list, label `bashy-source` | the bashy-source router (observe by default; at level auto it queues a fix) |
| Errors of services on the outpost (a unit that fails or hits its start limit) | **No**: a timeline event and a notice only | none | |
| Errors in a shaped app | Yes | the app's list | a repair dispatch and an app triage card |
| `bashy watch` intake sink | Yes, only with `--apply` | app, repository or host | a triage card |
| Review findings and retros | **No**: `kb retro` prints guidance; nothing files sprint review findings | none | |
| Stalls and parked sprints | **No**: thread comments and messages; only a run flagged needs-steward becomes a self-heal capture | none | |
| The person's direction (`bashy feedback request`, `bashy todo add`) | Yes | repository when inside one, else host | a triage card for feedback request |
| Grooming (duplicates, stale items) | **No** detector | none | |

Readers: `bashy feedback ls` reads the outbox, not a store. The feedback loop's counts read only the repository store when run inside a repository, so they miss the host store where automatic items now land. The steward's triage duty opens the store each card records.

To fix (only the sources that do not arrive): service failures, stalls and parked sprints, review findings and retros, grooming. Also: an item should be filed when captured or soon after, not only when inbox delivery happens to run; and the loop's counts must include the host store. Note the conflict with 'intake never starts work': a shaped-app incident starts a repair, and the bashy-source router queues a fix at level auto; both belong behind E1's switch. Not determined: whether a background drain finishes before a short command exits; whether the outpost ever runs inbox delivery.
