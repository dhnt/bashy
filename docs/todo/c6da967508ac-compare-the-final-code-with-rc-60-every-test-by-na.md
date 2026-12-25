---
id: c6da967508ac
kind: test
title: 'Compare the final code with rc.60: every test by name, the sealed Bash gate and the file-loss probes'
seq: 1798146026
status: done
priority: p0
created: 2026-12-25T02:02:42.325499Z
assignee: claude-44adbcd5
sprint: 982
sprint_id: 8f994a68-af0d-54c2-991d-8c060e7d67a5
sprint_title: 'After rc.60: tools that lose files or give wrong results'
closed: 2026-12-25T14:01:30.161568Z
closed_by: claude-opus5.6
submitted_by: claude-44adbcd5
submitted: 2026-12-25T14:01:29.493967Z
---

Needs all fixes of this sprint merged and pinned. yoke, bashy, ycode on Linux as an ordinary user, rc.60 beside the final code; coreutils because ln and mv change. A test that passed in rc.60 and fails now blocks the close.

## Where it stands 2026-12-24 (stopped by the owner, plan the release first)

The rc.60 side runs on the gate lane; its results go to the private handoff folder `regression-2026-12-24`, with the runner `side2.sh` and `cmp.py`. The final side runs once, on the final code of the next release, not before the owner agreed the release plan.
