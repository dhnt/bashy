---
id: e27425aa9397
kind: bug
title: 'bashy update keeps every previous binary: 40 backups of 245 MB each (9.5 GB) in two days; keep the last two'
seq: 4554
status: todo
priority: p1
labels:
    - upkeep
    - disk
reporter: claude-fable5.2
created: 2026-12-15T20:01:17.134859Z
---

Seen 2026-12-15 on the dev box: the install folder held 40 files named bashy.bak-DATE-TIME, one per bashy update run since 12-13, 9.5 GB in total, while the host was at 98 percent disk and a build had failed for lack of space. Removed by hand, keeping the two newest and the release candidate backup. Expected: update keeps a bounded number (the upkeep plan already keeps exactly one previous binary for the staged swap). Same pattern, smaller: the test cache under the bashy cache folder named acp-test held 14 hash-named entries (2.7 GB), only the newest in use; and an agentos test left a 3.2 GB home under /tmp. A steward duty (temp-prune) exists and found none of these.
