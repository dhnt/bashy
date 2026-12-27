---
id: 1f8440a2b779
kind: task
title: 'bashy git: support rev-parse --path-format=absolute|relative'
seq: 1798146108
status: todo
created: 2026-12-26T21:39:32.339575Z
---

Feature wish, for the list of Sprint 980. As written: git rev-parse --path-format=absolute --show-toplevel. Expected: the absolute path of the work tree, as in git 2.31 and later. Got: 'not served by the native git engine; retry with --external=true'. Task: ycode scripts/ci-run.sh --print-mounts, called by the tests in ycode/scripts, when the first git on PATH is bashy's. Used meanwhile: the system git first on PATH.
