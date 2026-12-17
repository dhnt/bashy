---
id: 0617d3fa2d2e
kind: story
title: 'E2 Intake works: runtime errors, grooming and every other source land in the backlog'
seq: 4713
status: todo
priority: p0
labels:
    - workflow
reporter: claude-fable5.2
created: 2026-12-16T22:01:54.567776Z
sprint: 917
sprint_id: b994555f-6a8b-559d-8332-14e318452864
sprint_title: 'Auto evolve, started with the person: a steward per outpost, intake that works, triage as a human session'
---

Owner, 2026-12-16: 'the intake should work, i.e. a runtime error will get logged into the backlog, so are backlog grooming and all other sources.'

Inspect first, source by source, and record for each whether an item really arrives in the backlog today: failed commands and refused flags (the automatic feedback items, seen arriving on 2026-12-16), errors of services on the outpost, findings from reviews and retros, stalls and parked sprints, the person's direction in a session, grooming of the backlog itself (duplicates, stale items).
Then fix only the sources that do not arrive. An intake item is a backlog story with its source and evidence; intake never starts work.
Test: one automated case per source: the event happens, the story is in the backlog with its source.

Note 2026-12-17 (for the inspection, not a decision): yoke 29492384 changed where one source lands. A failed command or refused flag captured by the feedback drain is now filed in the host todo store (the per-reporter list under the bashy home), never in docs/todo of the repository the command ran in; the owner asked for that because the repository copies left every checkout dirty. Records labelled bashy-source already went to the host store. So for this source 'the backlog' is the host store, and a repository's own todo list no longer shows new automatic items. The explicit verb bashy feedback request still files in the current repository. Whether triage reads the host store is for this story to check.
