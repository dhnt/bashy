---
id: 135e1a8a5f4e
kind: feature
title: Let a new buyer independently confirm a directory publisher before contact or installation
seq: 4574
status: done
priority: p1
created: 2026-12-15T20:47:12.23575Z
assignee: pool-to2rcj6nija5v5hf
sprint: 886
sprint_id: b34f1d9f-50e4-5e02-9d47-405753d923e0
sprint_title: 'Members'' directory, first slice: find a person or an app by need'
closed: 2026-12-16T03:13:24.467902Z
closed_by: codex-gpt6.3-astra
---

Blocks Sprint 887 fa6cae3c99ec and d4acb8c6f10b, and Sprint 842 2c0a94bd2d12. See 76be0c3caa15 and 6788dbbf7c5c. At bashy 251ddf19 and yoke a0bc7f20, the publisher signs locally and the buyer has only the reader in pkg/fleet/directory_release.go. Account pairing authenticates the buyer. The listing alone cannot establish who owns its signing key. Document and review the independent source of authority before implementation. With informed consent, verify and persist the exact directory, member and key using evidence the hub cannot rewrite. Keep anonymous discovery open. Reject missing, mismatched or replaced keys without sending or installing. Test a fresh buyer with stand-ins, no preseeded trust file or manual key copying. Show the same verified binding supports an addressed receipt, same-ID claim and approved installation. Include refusal and key change coverage.
