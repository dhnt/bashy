---
id: bb2f89d66b75
kind: bug
title: bashy git apply refuses a patch file written by git format-patch
seq: 5253
status: todo
priority: p2
labels:
    - git
    - agents
created: 2026-12-24T20:49:33.866656Z
---

Seen: 'bashy git apply FILE.patch' ends with 'fatal: unrecognized input', exit 128, when FILE was written by 'git format-patch' (mail header, message, --- and the diffstat before the first 'diff --git'). git itself applies the same file: it skips the text before the first diff.

Expected: text before the first 'diff --git' and the signature after the last hunk are skipped, as git apply documents; --check, --stat and --cached the same.
Test: one format-patch file with a changed and a new file, compared with git's result.
Way round until then: 'bashy git apply --external=true FILE.patch' was not tried; the system git works.
Task at hand: checking several patches together before a review.
