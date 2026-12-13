---
id: f146abe89f41
kind: feature
title: 'Capability map: common words to vendor features for claude, codex, muse, agy, opencode, zcode'
seq: 4281
status: todo
priority: p2
labels:
    - vendor-assistant
created: 2026-12-13T12:28:12.875717Z
---

Follow-up to Sprint 858 (story S858-6). For the six already supported tools, fill the commands block of each fleet tool file so every common word (search, plan, review, schedule, delegate, code search, task tracking, memory, secrets) resolves in the order: the current tool's own feature, another vendor's feature reachable in the person's fleet or circle, the bashy built-in. Includes the cross-vendor step: how a word reaches another vendor's tool through an outpost or a circle offer, with the person's consent through the approval chain. Needs its own sprint and plan; nothing is built on this todo alone.
