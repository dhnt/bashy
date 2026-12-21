---
id: fdf67f72a7fc
kind: bug
title: tar applet refuses --no-same-owner and --no-same-permissions (GNU tar)
seq: 4983
status: todo
priority: p1
labels:
    - coreutils
created: 2026-12-21T14:55:19.378831Z
---

Found 2026-12-21 (Sprint 385 audit). The harness kit uses them in scripts/install-harness-transfer.sh:44, which runs on the disposable run host with its own tar, not under bashy, so it does not block the run. Legitimate GNU tar flags refused: "--no-same-owner is not supported by pure-Go coreutils". Owner rule would make this p0 when an agent hits it under bashy; filed p1 because no current caller runs it there.
