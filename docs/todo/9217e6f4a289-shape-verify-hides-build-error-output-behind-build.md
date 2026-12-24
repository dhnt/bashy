---
id: 9217e6f4a289
kind: task
title: shape verify hides build error output behind 'build failed' — include failing check stderr/detail directly in the verify output
seq: 5168
status: todo
priority: p1
created: 2026-12-24T06:39:20.073289Z
---

First after rc.60, and before the owner's real shop opens (Sprint 974).

The storefront check takes about 50 s on a dev machine and the verifier stops at 2 minutes, so a slow or busy machine can refuse a good wish with only "build failed" and no reason.

Wanted: the failing check's name and its output in the verify reply, and a timeout named as a timeout with the next step.
