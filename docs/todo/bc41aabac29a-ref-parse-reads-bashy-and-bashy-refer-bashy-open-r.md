---
id: bc41aabac29a
kind: feature
title: ref.Parse reads bashy:// and bashy refer / bashy open resolve it
seq: 4768
status: todo
priority: p2
created: 2026-12-17T20:58:10.042582Z
sprint: 923
sprint_id: e2f2ad04-bae1-5ced-8c96-b64ca26df368
sprint_title: One bashy:// reference for any entity or registered app, opened from anywhere
---

ref.Parse accepts both spellings and round-trips them; bashy refer REF|PATH prints the URI and can post it in a room; bashy open URI resolves through the ref registry and does the kind's read-only default (show a room, draw a page or app, read a file, show a tool card, hand over to the outside app). The URI is never placed into a shell command; open has no side effect; errors name the fix. Verify: ref unit tests for every spelling and the contract judge. Plan and prior-art record: docs/plan-apps-bridge-and-bashy-uri.md.
