---
id: e2b9261c20ea
kind: bug
title: bashy git clone refuses the documented flag --reference
seq: 4915
status: done
priority: p0
labels:
    - applet
created: 2026-12-19T21:13:16.345211Z
closed: 2026-12-20T02:23:35.782739Z
---

Fixed 2026-12-19 in yoke f4f09dd7 (merged as 3234dec2, pushed): git clone accepts --reference DIR, --reference=DIR, --reference-if-able and --dissociate. The clone is a full one; the reference is validated first (an unusable one is an error naming it, or a warning with -if-able) and recorded in objects/info/alternates unless --dissociate. Tests: git/clone_reference_test.go, one per flag and spelling, local repositories only; go test ./git/... ok (rerun by claude-fable5.2). Reaches the bashy binary with the next yoke pin bump in bashy.
