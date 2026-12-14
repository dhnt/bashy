---
id: 774893a8deed
kind: feature
title: 'Ready for your test: a state on the Steward dashboard that says what the owner can test now, and on which build'
seq: 4455
status: todo
priority: p1
created: 2026-12-14T23:21:25.355019Z
sprint: 875
sprint_id: 88412382-c031-5940-b7a6-6012816c2117
sprint_title: 'Steward UI: decide in one click, a manager on request from the dispatcher, see a stalled session'
---

Order: second, after the decisions list; independent. Repos: yoke (pkg/board, Steward app), bashy.
Owner 2026-12-14, ranked second of what helps him most: he tests what agents close, and needs to know when a test is meaningful.
Check first what exists: bashy --version and bashy update, the release notes and tags, sprint done state with accepted stories and their commits, bashy self install, the steward tool-upgrade duty.
Change: a panel 'ready' on bashy steward dashboard --json and a block at the top of the Steward dashboard, beside the decisions list. For each sprint closed since the owner last tested: title, what to try (one or two lines the supervisor writes at close, from the acceptance), and whether the build running on this host contains it. Contained is computed, not asserted: the closing commits are ancestors of the commit the installed bashy was built from. When it is not contained the block says what is missing and shows the one command that installs it; the supervisor runs that command at close unless it would replace a running shell, and then asks through the decisions list. The owner marks an item tested, with pass or a note; a note becomes a todo linked to the sprint. bashy sprint ready [--json] lists the same for agents; bashy sprint ready N --tested [--note TEXT] records the result.
Skill supervisor: a sprint is reported ready for test only when this state says contained.
Acceptance: pkg/board tests: a closed sprint whose commits are in the installed build shows ready; one that is not shows the install command; marking tested removes it and a note files a todo. Sandbox e2e with a stand-in person.

OWNER RULE 2026-12-14 (portable to the dhnt.io hub later): everything on the dashboard is a gauge. This item is one too: a compact cue (an image or symbol, a value or count, a level) that links to its detail. The detail described above is what the link opens; it is not laid out on the dashboard itself. The gauge is data from the gauge record (story "One gauge record"); the Steward app only draws it.
