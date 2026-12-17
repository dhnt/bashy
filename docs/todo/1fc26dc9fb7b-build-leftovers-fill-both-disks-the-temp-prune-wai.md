---
id: 1fc26dc9fb7b
kind: bug
title: 'Build leftovers fill both disks: the temp prune waits a day and only runs with the steward; nothing caps the gate host''s build cache'
seq: 4720
status: todo
priority: p1
labels:
    - disk
    - workflow
reporter: claude-fable5.2
created: 2026-12-17T00:08:46.886334Z
---

Seen 2026-12-16. Both happened in one afternoon and each stopped a build.

Dev box: a build failed with "no space left on device". The temp folder held 2,492 `go-build*` directories, 29 GB, each untouched for over three hours with nothing open in it. They are left by builds and tests that are killed before they clean up (many agents at once, and the watchdog that kills tests on this box).

Gate host (Linux side): 0 bytes free of 1 TB. The Go build cache alone was 100 GB. About 220 old sprint work directories under the work root and about 1,650 entries in the temp folder are still there.

Root cause, checked:

1. The prune exists (bashy `internal/agentos/temp_prune.go`, the steward's hourly `temp-prune` duty, from story 546792e42be1). It ran at 12:27 that day and reported "freed 0.0 MiB in 0 tree(s); kept 2468". It removes a tree only after 24 hours idle (`tempPruneIdle`), and one day of many agents leaves more than the disk has.
2. It is a steward duty, so it stops when the steward is stood down or its seat lapses. It was stood down that afternoon.
3. The gate host has no steward running, so nothing prunes there, and nothing caps the Go build cache (Go only trims entries unused for several days).
4. Nothing removes a sprint's work directory on the gate host when the sprint closes. Related: bf2f149daa87 (delete is the default) and 95a61d1f2176 (agent launches leave temp directories).

Smallest fix to consider, in this order:

- Make the idle time depend on free space: keep 24 hours when there is room, drop to about three hours when free space is under a floor. The whole-tree idle check and the no-open-file rule stay as they are.
- Run the prune from the scheduler that is always up (the one that runs `today push`), so it does not depend on a steward seat being held. The steward still reports it.
- In the same duty, trim the Go build cache when it passes a size cap.
- Run the same duty on the gate host.

Not in this story: deleting the gate host's old sprint work directories. Some hold evidence; that is a decision for the owner.

Acceptance: an automated test with a temp root holding trees of several ages, run once with free space above the floor and once below it, showing which trees go; a test that a tree with a recent file anywhere inside is kept; the duty's report in `bashy resource temp` names the idle time it used and why.
