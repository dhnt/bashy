---
id: 84bc1cc05340
kind: bug
title: One-shot output tail stays on disk when the run is killed hard
seq: 1798146365
status: todo
priority: p2
labels:
    - privacy
created: 2026-12-30T19:57:55.231294Z
---

yoke pkg/chat/task_capture.go keeps the last 32 KB of a one-shot in a private file in the room folder and removes it only when the run returns. After a hard kill it stays for ever. Remove files whose run is gone when the next one starts. Found in the review of 886da81344ff.
