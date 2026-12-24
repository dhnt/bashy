---
id: 54a0e7e2ded9
kind: bug
title: bashy git config -f FILE is refused as an unknown shorthand flag
seq: 4987
status: done
priority: p1
labels:
    - git
created: 2026-12-21T16:24:40.092178Z
assignee: agy-gemini4-carbon
sprint: 967
sprint_id: 43322e77-4ee4-5e63-a869-7d03a6aa030d
sprint_title: 'Ready to freeze: two shell bugs, git that never does the wrong thing, green tests'
points: 1
closed: 2026-12-24T03:00:41.094904Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-23T23:01:45.415106Z
---

Triage 2026-12-23, reproduced on bashy a14e0bb2 / yoke 80b2b106: still refused. Reading with -f/--file; writing if the same code serves it.

## Original

Seen 2026-12-21 (rc.59 pin chain, Sprint 950). An agent ran 'git config -f .gitmodules --get-regexp ...' to list submodule paths. bashy git answered 'unknown shorthand flag: f in -f' and nothing ran; host git through 'bashy git --external=true' worked. -f/--file FILE is documented git-config behaviour (git-config(1)): it reads and writes the named file instead of the repository config, and is commonly used on .gitmodules. Owner rule: a refused legitimate flag is a p0 product defect. Fix the applet: serve config -f/--file natively (get, get-regexp, list, set), with a test per form against host git. Never advise agents to avoid the flag.
