---
id: 6e75c5946d3b
kind: task
title: Test TestDeskRegisterScriptsUsePublicShapedAppPath leaves a form server running
seq: 1798146300
status: todo
priority: p3
created: 2026-12-30T02:35:37.28166Z
---

Each run on macOS leaves one 'form serve -addr 127.0.0.1:0' process of its temporary folder behind (seen twice, 2026-12-29). The test must stop what register.sh starts. bundled/desk.
