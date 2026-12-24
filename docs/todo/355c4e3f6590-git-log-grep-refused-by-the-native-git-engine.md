---
id: 355c4e3f6590
kind: bug
title: git log --grep refused by the native git engine
seq: 4402
status: done
priority: p1
labels:
    - bashy
created: 2026-12-14T15:55:01.46739Z
assignee: agy-gemini4-carbon
sprint: 967
sprint_id: 43322e77-4ee4-5e63-a869-7d03a6aa030d
sprint_title: 'Ready to freeze: two shell bugs, git that never does the wrong thing, green tests'
points: 2
closed: 2026-12-24T03:00:39.04982Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-23T23:01:45.115937Z
---

Triage 2026-12-23, reproduced on bashy a14e0bb2 / yoke 80b2b106: still refused. --grep and -i now; --all-match and --invert-grep only if they come at no extra cost. With 7cc5c2430d73.

## Original

An agent ran 'git -C yoke log --oneline -i --grep=PATTERN' in the bashy shell on 2026-12-14 and got: 'is not served by the native git engine; retry with --external=true to run it on a host git: git: not supported by the pure-Go implementation'. --grep (and -i with it) is a documented git log flag. Per the agents-are-the-customer rule this is a product defect: support log --grep, -i, --all-match and --invert-grep natively, with a test per flag against real git's documented behaviour. Task at the time: finding the commits that added Copilot and Grok support.
