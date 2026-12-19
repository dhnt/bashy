---
id: e2b9261c20ea
kind: bug
title: bashy git clone refuses the documented flag --reference
seq: 4915
status: todo
priority: p0
labels:
    - applet
created: 2026-12-19T21:13:16.345211Z
---

Seen 2026-12-19 on Sprint 938: an agent wrote 'git clone --reference <local checkout> <url> <dir>' to make private clones cheaply. bashy git answered 'unknown flag: --reference' and ran nothing. --reference (and --reference-if-able, --dissociate) is documented upstream in git-clone(1). Wanted: accept it (borrow objects via alternates, or at least clone and ignore it with a note) with a test against git's documented behavior. Workaround used: clone from the local path, then set the origin url.
