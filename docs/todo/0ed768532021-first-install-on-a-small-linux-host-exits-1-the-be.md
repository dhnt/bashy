---
id: 0ed768532021
kind: bug
title: 'First install on a small Linux host exits 1: the ''best-effort'' defaults step is cancelled at its fixed 3-minute limit'
seq: 5022
status: done
priority: p0
labels:
    - install
created: 2026-12-22T02:12:15.855925Z
assignee: claude-opus5.6
sprint: 996
sprint_id: ebafa816-2e11-59dd-89aa-d08723f4196b
sprint_title: Today works on Mac, Linux, Windows and dhnt.io
closed: 2026-12-29T13:36:33.977097Z
closed_by: pool-sifdlqtlfejmlwze
submitted_by: claude-opus5.6
submitted: 2026-12-29T13:34:15.433186Z
---

rc.59 post-publish QA, 2026-12-22: 'curl -fsSL https://dhnt.io/install.sh | BASHY_VERSION=v1.0.0-rc.59-dev sh' on a fresh Ubuntu 24.04 droplet with 2 vCPU / 4 GB exited 1 after 200 s: bashy and outpost were installed (both rc.59), but 'defaults: apply failed: signal: killed'. No OOM in the kernel log (2.9 GB available). Cause: internal/agentos/self.go selfDefaultsTimeout = 3 * time.Minute (since 618481ee, 2026-11-07) wraps 'bashy --bashsharp <src>/examples/defaults/bashy-defaults.bsh apply' with exec.CommandContext; on 2 vCPUs the first, cold defaults pass takes longer than 3 minutes and is killed, and selfInstallDefaults returns the error, so the install exits 1 although the comment calls the step best-effort. The printed recovery works: 'bashy src fetch bashy' (2 s) then 'bashy bashy-defaults apply' exit 0 in 68 s (warm), 74 registered. The rc.57 install on a 4 vCPU droplet finished inside the limit. Classification: product, pre-existing; exposed by a small host. Fix: a best-effort step that runs out of time reports the recovery and exits 0 (or the limit scales with the work), with a test using a slow fake defaults script.

2026-12-28: in Sprint 996 as p0. The limit is 15 minutes since bashy a639b4ccc, and a half finished setup is repaired (35c1f9744). Left: prove it with a fresh install on a Linux computer with 2 processors and 4 GB; exit status 0 and Today opens.
