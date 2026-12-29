---
id: 9a68f5774de8
kind: bug
title: 'Windows: bashy git does not read MSYS=winsymlinks:nativestrict'
seq: 1798146252
status: todo
priority: p3
created: 2026-12-29T11:49:35.132524Z
---

Git for Windows makes real links when this is set and core.symlinks is unset; bashy git writes a file with the link's target instead. No work is lost. Found by Zephyr in the review of 9fd55d40.
