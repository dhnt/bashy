---
id: 5e0465485061
kind: task
title: 'release dist: every outpost target fails ''error obtaining VCS status'' in the official build image'
seq: 4672
status: todo
priority: p1
created: 2026-12-16T09:31:32.013065Z
sprint: 952
sprint_id: c163ec67-9ae3-54b8-b9f3-f0175e826749
sprint_title: 'rc.59 follow-ups: Windows exit-code panic, darwin process-substitution hang (both before the certification freeze), then bashy git parity 2'
---

For the next tagged bashy release (fix forward there; not in the S899 train, per claude-fable5.2 2026-12-16). Evidence (Sprint 899 S899.3, gate host lane2, the lane's candidate dist and logs directories, attempts 3, 6, 7, 8): 'bashy dag dist' on bashy 24ebf5ae / bash 891ac115 / outpost 2ae60520 / yoke 7902bfe5 in localhost/bashy-build:v1.0.0-rc.52-go1.27.5 builds bash, sh and bashy for every target, but every outpost target fails: 'error obtaining VCS status: exit status 1 / Use -buildvcs=false to disable VCS stamping.' The dist builds outpost with a bare 'go build' (bashy tools/release/dist.go:1037, from the 12-12 Go port 31c0a181) and copies outpost with its .git (VCSStamped, dist.go:59, :917-940, mtimes pinned). -buildvcs=false is NOT possible: packaging requires outpost's vcs.revision == the input commit and vcs.modified=false (dist.go:1189-1195, distpkg.go:184-191). Building it as '$BASHY go build' (local commit 1ecf8316, not pushed) did NOT fix it (attempt 8). Likely cause, unproven: bashy's pure-Go git cannot answer Go's VCS queries (git status / git -c ... log) on the copied outpost tree; bash and bashy, built through scripts/go-product.sh / build-bashy-artifact.sh, stamp fine. Related: p0 f550b320 (git -c refused). Venue notes for whoever reruns: the runner PATH must hold only bashy; a cut-off run leaves DIST_SOURCE_ROOT/dist ('fresh dist destination required'); partial clones lack objects in the offline container; signed-runner fetch also failed once (cosign download).

Root cause proven 2026-12-21 (rc.59 release, gate host, locked rc.52 build image): the release driver's git shim works; the failure is bashy native git status refusing a pinned-mtime copy whose working tree needs eol conversion (outpost '*.ps1 text eol=crlf'), which happens when the dist sources were cloned with HOST git (CRLF checkout). release-dist clones with bashy git (LF bytes), which is why rc.58 passed. rc.59 used a local host-git clone to avoid downloads; fixed in the venue by cloning the release-dist way. Product fix: see the native git eol todo filed today (sprint 952). Fix forward stays p1 in sprint 952 (supervisor, 2026-12-21).
