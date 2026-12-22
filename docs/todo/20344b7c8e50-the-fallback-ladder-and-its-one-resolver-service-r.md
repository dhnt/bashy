---
id: 20344b7c8e50
kind: feature
title: 'The fallback ladder and its one resolver: service route, SSH, or install first; the record names the route'
seq: 5047
status: todo
priority: p1
labels:
    - supervision
created: 2026-12-22T10:59:57.38954Z
sprint: 956
sprint_id: 33ea31b0-a7cd-5879-a89f-f1d056eae2ea
sprint_title: 'Validate remote supervision: the full cycle through tools as a service, SSH only as the fallback'
---

The fallback ladder and its one resolver: paired means the service route; unpaired but reachable means SSH; a brand new host means `bashy remote install` first (existing verb), then pair or stay on SSH. The record names the route and why; an error names the next command.
Derived from the retrospective (story 1):
- The hourly OS-credential link to the other machine is the cost this ladder removes: on a paired host no OS credential is asked for; on the SSH rung the record says when one is needed and who must give it.
- A new host's first-use needs are checked by the resolver and listed in its record before work starts: git identity for commits, the release push token the runbook names, a hub vault credential for agent workers, the vendor tools a lane needs. On the new dev machine each was found only when a step failed. Same-owner credential use belongs to Sprint 955 item A (b409deb98456) and e4cd5e3f2b07.
