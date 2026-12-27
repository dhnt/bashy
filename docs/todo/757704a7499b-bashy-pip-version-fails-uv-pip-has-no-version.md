---
id: 757704a7499b
kind: task
title: 'bashy pip --version fails: uv pip has no --version'
seq: 1798146100
status: todo
created: 2026-12-26T20:55:55.510582Z
---

Expected as in pip: print the version. Got: uv pip usage, exit 2, on macOS arm64 and Windows amd64, bashy a8134ea5 and later. bashy pip runs 'uv pip', which has no --version option; scripts often call pip --version to check that pip exists.
