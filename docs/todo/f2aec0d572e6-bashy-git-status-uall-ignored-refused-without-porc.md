---
id: f2aec0d572e6
kind: bug
title: bashy git status -uall / --ignored refused without --porcelain (refused legitimate flag)
seq: 5007
status: todo
priority: p0
labels:
    - git
created: 2026-12-21T21:32:11.831082Z
sprint: 952
sprint_id: c163ec67-9ae3-54b8-b9f3-f0175e826749
sprint_title: 'rc.59 follow-ups: Windows exit-code panic (first, before the certification freeze), then bashy git parity 2'
---

Sighting (rc.59 install verification, 2026-12-21, installed bashy fbace1c, yoke e0291806): `bashy git status -uall --ignored`, `bashy git status --ignored` and `bashy git status -uall` exit 1 with 'not served by the native git engine; retry with --external=true'. Host git: rc 0, long-format status listing untracked files individually and an Ignored files section. The --porcelain forms work (yoke e0291806, kit tests). Task: checking the kit forms after the re-freeze. Fix: serve the long format with -u/--untracked-files and --ignored, with a native-vs-host test per form.
