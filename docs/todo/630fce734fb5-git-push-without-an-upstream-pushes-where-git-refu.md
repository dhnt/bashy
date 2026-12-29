---
id: 630fce734fb5
kind: bug
title: git push without an upstream pushes where git refuses
seq: 1798146259
status: todo
priority: p2
created: 2026-12-29T14:05:22.186525Z
---

Found 29 Dec, Sprint 980, older than that sprint. On a branch without an upstream, 'bashy git push' and 'bashy git push origin' push the branch to the same name and answer 0. Git with push.default unset or simple refuses with 128 and names the command to run. Not in rc.64, because outpost examples/hello-tessaro/deploy.md runs a plain push without a branch, and outpost's own git command uses the same Go call. Repair: first name the branch in that example (push -u origin HEAD works since Sprint 980), then refuse on the command line only, and not where git still pushes: push.default=current, push.autoSetupRemote=true, a remote other than the branch's own. yoke has the error type NoUpstreamError already. Tests against real git.

2026-12-29, from the review of push -u: the second way into the engine (yoke git/exec_write.go nativePush, used by Go callers and not by the command line) still treats -u differently from git: with 'a:b' and when everything is up to date it sets nothing, with a tag it would write a branch setting for the tag, and without a branch name it pushes. Repair it together with this item, best by letting both ways use the one function Push.
