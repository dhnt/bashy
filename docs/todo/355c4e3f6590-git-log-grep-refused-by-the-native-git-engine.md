---
id: 355c4e3f6590
kind: bug
title: git log --grep refused by the native git engine
seq: 4402
status: todo
priority: p0
labels:
    - bashy
created: 2026-12-14T15:55:01.46739Z
sprint: 952
sprint_id: c163ec67-9ae3-54b8-b9f3-f0175e826749
sprint_title: 'bashy git parity 2: legitimate git forms the native engine refuses'
---

An agent ran 'git -C yoke log --oneline -i --grep=PATTERN' in the bashy shell on 2026-12-14 and got: 'is not served by the native git engine; retry with --external=true to run it on a host git: git: not supported by the pure-Go implementation'. --grep (and -i with it) is a documented git log flag. Per the agents-are-the-customer rule this is a product defect: support log --grep, -i, --all-match and --invert-grep natively, with a test per flag against real git's documented behaviour. Task at the time: finding the commits that added Copilot and Grok support.
