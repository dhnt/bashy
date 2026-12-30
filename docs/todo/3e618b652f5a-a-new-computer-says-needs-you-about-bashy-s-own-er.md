---
id: 3e618b652f5a
kind: bug
title: A new computer says 'Needs you' about bashy's own errors on the first day
seq: 1798146258
status: done
priority: p1
created: 2026-12-29T13:31:57.818701Z
assignee: claude-opus5.6
sprint: 996
sprint_id: ebafa816-2e11-59dd-89aa-d08723f4196b
sprint_title: Today works on Mac, Linux, Windows and dhnt.io
closed: 2026-12-29T18:01:11.203022Z
closed_by: pool-sifdlqtlfejmlwze
submitted_by: claude-opus5.6
submitted: 2026-12-29T16:03:27.14675Z
---

Seen in both proofs of Sprint 996 on 29 Dec (Linux, bashy 51290096f, fresh home). Today was opened five times right after the setup. Soon after, it says 'Needs you: 3' (8 GB) or 'Needs you: 6' (4 GB, 2 processors): 'app exit-1: <path>', 'apps exit-255: <path>', 'commands exit-1', 'fetch exit-75'. A person can do nothing with these. The same calls work when they are run alone, so they fail only while the helpers are still being built or are cut off by Today's time limit; that is a guess, the cause is still to be found. The records are kept in the handoff folder of s996, proof/records. Two parts: (1) a call that Today itself cuts off or that waits for a build is not a defect and is not recorded; (2) a defect record of bashy never becomes a request to the person, agents look after it. Accept: a fresh home, Today five times at once on 2 processors, then 0 requests.

2026-12-29, cause found, by reading the code at the merged revisions and the records of both proofs:

1. yoke `pkg/feedback/sweep.go`: a command that failed three times or more since the last sweep is filed as a defect. Exit 141 (Today stopped a slow read) is left out, but 1, 75 (try again later) and 255 are not. Five Todays that ask at the same time during the first build reach three at once. The records say how often a command crossed that line, not why each call failed; the reason of the 255 is not recorded.
2. yoke `pkg/weave/sprint_agenda.go`, the loop over `in.Todos`: every open todo that came from feedback counts as a request to the person, also those with the label `bashy-source`, which bashy files about itself without the person having done anything.

Smallest repair: in 2, leave out items of class otel and self-heal (label `bashy-source`, kind not `runtime`); they stay in the todo list. In 1, leave out exit 75. Tests: one agenda test with such an item and with a wish written by the person, which must still count; one sweep test with 75.
