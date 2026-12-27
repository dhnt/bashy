---
id: 52773f1e5b83
kind: bug
title: Windows refuses a clean examples checkout on repeat fetch and upgrade
seq: 1798146117
status: done
priority: p1
labels:
    - windows
created: 2026-12-26T23:59:06.559326Z
assignee: codex-174a20cf
sprint: 990
sprint_id: e3088890-c85e-59f3-b7d3-084a346f1920
sprint_title: 'Empty shell: bashy ships the shell and the rod, every other tool comes from dhnt/optional when needed'
closed: 2026-12-27T02:18:52.60385Z
closed_by: pool-kjfsijgwvmotofsu
submitted_by: codex-174a20cf
submitted: 2026-12-27T02:18:46.285863Z
---

Sprint 987 regression found by native release QA. On a clean Windows install the first source fetch works. A repeat fetch refuses all 154 executable files in the pinned examples submodule despite identical Git blob hashes. The submodule missed the Windows core.filemode setting and hydration bypassed the config-aware status check. The parent also refuses upgrade as dirty before hydration. Cover new and already populated checkouts, upgrade, repeat fetch and real edits. Keep Unix mode checks.
