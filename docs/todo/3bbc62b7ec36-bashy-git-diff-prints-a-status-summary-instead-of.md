---
id: 3bbc62b7ec36
kind: bug
title: bashy git diff prints a status summary instead of a unified diff
seq: 4948
status: todo
priority: p0
labels:
    - git
created: 2026-12-21T09:30:17.483372Z
sprint: 949
sprint_id: 7e0fbd93-9fbf-5b20-b440-2b5b9391be31
sprint_title: 'bashy git parity and test hygiene: findings from the cloudbox clone and the --get-all fix'
---

Agent ran: git diff > patch in a yoke checkout with one modified tracked file, to save the edit as a patch. bashy git printed 'Working tree changes: M git/configcmd.go' (3 lines) instead of the unified diff git-diff(1) prints by default, so the saved patch was useless and git apply would fail. Expected: byte-identical unified diff to host git. Found while doing todo 8a10e79f.
