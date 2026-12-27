---
id: 12d223997bae
kind: feature
title: The same restart for the steward and the personal assistant
seq: 1798146185
status: todo
priority: p2
labels:
    - agents
created: 2026-12-27T18:59:04.710671Z
sprint: 993
sprint_id: 5fca3775-c6dd-5fc2-a19b-94f869f1d394
sprint_title: Today and long-running agents
depends:
    - a4a0af3f3c81
---

Step 4 of 83b91f83240d. Waits for the measurement.
`steward switch` to the current agent does nothing today; add `--fresh`. The assistant gets the same. Both also get their role and rules back after a shortened conversation, as managers do since df9316e8414a.
A site's on-duty genie: first find out whether any session of it lives long enough to need this; if not, close that part with the finding.
Accept: a new session id, same role, note present, rollback works.
