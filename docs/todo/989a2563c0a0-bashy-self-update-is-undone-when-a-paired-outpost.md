---
id: 989a2563c0a0
kind: bug
title: bashy self update is undone when a paired outpost sits beside it
seq: 1798146052
status: todo
priority: p1
labels:
    - release
    - outpost
created: 2026-12-25T16:35:57.463245Z
---

Seen on the dev box right after the release of v1.0.0-rc.61. `bashy self update` moved bashy, bash and sh from rc.60 to rc.61 and said so, with exit 0. Eight seconds later the outpost service, still rc.60, noticed the changed program, restarted and put bashy rc.60 back. bash and sh stayed on rc.61. No message told the person: they believe they have the fixes of the new release and do not.

Cause: outpost reconciles a bashy in its own folder to its own version once at each start (`reconcile` in outpost cmd/outpost/bashy.go), in both directions. `bashy self update` never changes outpost. The two rules contradict each other.

What works now: the installer (install.sh, install.ps1) replaces all four programs together. The release notes say to update both together; the daily reminder of `bashy self update` does not.

Expected:
- `bashy self update` on a computer with an outpost beside it either updates the pair through the installer path, after asking, or refuses before changing anything and names the command that does it. The reminder says the same.
- outpost never replaces a bashy release with an older one by itself, unless a version is pinned.

Tests: the release QA upgrade step used only the installer, so it could not see this. Add a case: old pair installed and running, `bashy self update`, restart of outpost, then the version of all four programs. Unit test for the resolver: newer bashy beside an older outpost stays.
