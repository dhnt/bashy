---
id: 4cfb91a67903
kind: doc
title: 'shape contract: state whose version line an app without a bound owner is shaped on'
seq: 5212
status: todo
priority: p2
labels:
    - shape
created: 2026-12-24T17:55:12.151403Z
---

The rule exists in code and Go tests only (bashy 5ec8b72fb, 38f423ec2, Sprint 832): an app with no bound owner that the console serves is shaped on the host owner's line `os:<OS user>`; a self-served app keeps the owner's own line. shapeware/shape/CONTRACT.md has no case for it, so an older end-to-end check still expected the owner's account and turned red in Sprint 973.

Acceptance: CONTRACT.md states the rule in plain words with one assertion each for a console-served app, a self-served app and an app with a bound owner; the surface's judge passes. No behaviour change.
