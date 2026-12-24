---
id: 92885f405355
kind: bug
title: Investigate a missing source file in an older managed Windows checkout
seq: 1798146005
status: todo
priority: p3
created: 2026-12-24T23:14:01.219769Z
---

The managed checkout lacked builds/ollama/files/package-runner.py before the rc.60 upgrade. Earlier release evidence also shows it missing. Compare a clean checkout and a refreshed checkout. Identify the cause before proposing a repair that preserves local edits.
