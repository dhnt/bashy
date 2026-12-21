---
id: 54a0e7e2ded9
kind: bug
title: bashy git config -f FILE is refused as an unknown shorthand flag
seq: 4987
status: todo
priority: p0
labels:
    - git
created: 2026-12-21T16:24:40.092178Z
sprint: 952
sprint_id: c163ec67-9ae3-54b8-b9f3-f0175e826749
sprint_title: 'bashy git parity 2: legitimate git forms the native engine refuses'
---

Seen 2026-12-21 (rc.59 pin chain, Sprint 950). An agent ran 'git config -f .gitmodules --get-regexp ...' to list submodule paths. bashy git answered 'unknown shorthand flag: f in -f' and nothing ran; host git through 'bashy git --external=true' worked. -f/--file FILE is documented git-config behaviour (git-config(1)): it reads and writes the named file instead of the repository config, and is commonly used on .gitmodules. Owner rule: a refused legitimate flag is a p0 product defect. Fix the applet: serve config -f/--file natively (get, get-regexp, list, set), with a test per form against host git. Never advise agents to avoid the flag.
