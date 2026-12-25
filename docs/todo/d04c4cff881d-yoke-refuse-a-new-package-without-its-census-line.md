---
id: d04c4cff881d
kind: chore
title: 'yoke: refuse a new package without its census line before the merge'
seq: 1798146043
status: todo
priority: p3
reporter: claude-opus5.6
created: 2026-12-25T07:16:11.038013Z
---

Rest of a906fb64f16a, whose missing line is fixed. A new package without a line in pkg/atlas/packages.go was merged at least four times, because TestCensusCoversEveryPackage only runs in the full suite. Done when the pre-commit or submit check of yoke runs that one test.
