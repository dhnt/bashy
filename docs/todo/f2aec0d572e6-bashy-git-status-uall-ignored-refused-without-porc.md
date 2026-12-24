---
id: f2aec0d572e6
kind: bug
title: bashy git status -uall / --ignored refused without --porcelain (refused legitimate flag)
seq: 5007
status: done
priority: p1
labels:
    - git
created: 2026-12-21T21:32:11.831082Z
assignee: agy-gemini4-carbon
sprint: 967
sprint_id: 43322e77-4ee4-5e63-a869-7d03a6aa030d
sprint_title: 'Ready to freeze: two shell bugs, git that never does the wrong thing, green tests'
points: 2
closed: 2026-12-24T03:00:46.758849Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-23T23:01:46.036241Z
---

Triage 2026-12-23, reproduced on bashy a14e0bb2 / yoke 80b2b106: still refused in the long format; the --porcelain forms work.

## Original

Sighting (rc.59 install verification, 2026-12-21, installed bashy fbace1c, yoke e0291806): `bashy git status -uall --ignored`, `bashy git status --ignored` and `bashy git status -uall` exit 1 with 'not served by the native git engine; retry with --external=true'. Host git: rc 0, long-format status listing untracked files individually and an Ignored files section. The --porcelain forms work (yoke e0291806, kit tests). Task: checking the kit forms after the re-freeze. Fix: serve the long format with -u/--untracked-files and --ignored, with a native-vs-host test per form.
