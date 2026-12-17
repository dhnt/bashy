---
id: e0a54167c65d
kind: feature
title: Opening a bashy:// reference goes through the owner's gate and offer and is metered
seq: 4775
status: todo
priority: p2
created: 2026-12-17T20:58:28.230198Z
sprint: 923
sprint_id: e2f2ad04-bae1-5ced-8c96-b64ca26df368
sprint_title: One bashy:// reference for any entity or registered app, opened from anywhere
---

A reference is an address, never a grant. An open by another person passes the owner's gate and offer (audience, limit, expiry) and is counted in the usage ledger; an unshared reference is refused with the fix and raises an approval for its owner. Contract assertions first. Verify: a second fake person opens a reference; one ledger row; the unshared case is refused. Plan and prior-art record: docs/plan-apps-bridge-and-bashy-uri.md.
