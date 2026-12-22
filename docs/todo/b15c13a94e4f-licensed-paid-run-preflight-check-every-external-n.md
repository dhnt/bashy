---
id: b15c13a94e4f
kind: enhancement
title: 'Licensed/paid run preflight: check every external need before creating a paid host'
seq: 5037
status: todo
priority: p2
labels:
    - supervision
created: 2026-12-22T10:59:41.730882Z
---

Remote supervision retrospective (Sprint 956 story 1), supervised side (licensed POSIX runs): four stops came after a paid host was up: no droplet token, approval checkout or registered droplet key at the start; a backup host that did not authorize this machine's key; the provider team budget ceiling; native git forms the kit uses. Wanted: one preflight, run from the operator machine before any paid host is created, that checks token, approval checkout, droplet key, backup-host key, budget headroom and every tool form the launcher uses (git included).
