---
id: 8a634b38d414
kind: bug
title: 'Release dist: a stage cut off by the 300 s budget loses its work, so a cold cache needs one run per slow stage'
seq: 4938
status: todo
priority: p1
labels:
    - release
reporter: claude-fable5.2
created: 2026-12-20T21:11:02.859376Z
---

Seen 2026-12-20 building v1.0.0-rc.58-dev at bashy f8dd6180 on the gate host. Eight release-dist runs were needed. Runs 3, 4, 5 and 7 each passed preflight and ended with 'dist budget exhausted during STAGE' at linux/arm64-outpost, darwin/arm64-outpost, windows/arm64-bashy and package-amd64-deb in turn: each run completed one more stage from cache than the last. Run 8 passed. Outpost stages take 80 to 100 s cold and 10 to 12 s cached.

Also seen: the host dist target refuses DIST_ARGS, so --budget-seconds (1..1800) cannot be passed for a candidate; the build container mounts the cache volume with :U, which re-owns the whole volume on every run (podman at 70 percent of a core for about 170 s before the timed stage); release-dist leaves its /tmp/bashy-dist.* root (3 to 6 GB) behind on a failed run; the preflight requires a runner PATH that holds only bashy and the runbook does not say how to make one (a folder with one symlink worked).

Wanted: a warm-up that does not count against the budget, or stages that keep finished work when the deadline passes; the smallest of these that makes a first build of a new candidate pass in one run.
