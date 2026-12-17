---
id: f314e0d11a86
kind: bug
title: 'sprint accept: no way to record the owner''s ''no review needed'' for a story whose outcome is a test result'
seq: 4728
status: todo
priority: p1
created: 2026-12-17T08:42:17.942351Z
---

Observed 2026-12-17 on Sprint 385 (two stories whose outcome is a licensed test result and an authority ruling). The owner said no review is needed: a test passes or fails. 'bashy sprint accept 385 STORY -m EVIDENCE --override --reason TEXT' still answers 'needs approval from a different vendor'; --override covers only the lease. The only routes left are a cross-vendor review run (which the owner declined, and which first needed a capacity probe) or a person typing the accept. Expected: the owner's waiver is recordable by the agent acting on the owner's instruction, with the reason on the card, for example 'sprint accept --no-review --reason TEXT' gated by the approval chain. Rule this breaks: guards need an escape hatch; agents do the work, people decide. Also seen on the way: accept needs take, take needs prepare or --unprepared, claim needs an active sprint, claim needs a prepared story; each error named the next step, but closing two finished stories took seven commands.
