---
id: b73997b57d8e
kind: task
title: Durable source for the pinned Alpine packages (musl, OpenSSL, C++ runtime, PowerShell shim)
seq: 1798146103
status: todo
created: 2026-12-26T21:08:07.931071Z
---

p1, after rc.62. Alpine removes old package revisions, so the pins in yoke pkg/muslrt break again without any change by us, in released versions too. Choose: a copy as our own release asset (check licences: MIT, Apache-2.0, GPL-3.0 with GCC exception needs its source offer), or an archive with a fallback order. The sha256 stays the check. Run the live pin tests (BASHY_LIVE_PINS=1) in every release check; join yoke branch s990-2-part4-livepins.
