---
id: f314e0d11a86
kind: bug
title: 'sprint accept: no way to record the owner''s ''no review needed'' for a story whose outcome is a test result'
seq: 4728
status: done
priority: p1
created: 2026-12-17T08:42:17.942351Z
closed: 2026-12-17T08:52:13.038321Z
---

Observed 2026-12-17 on Sprint 385 (two stories whose outcome is a licensed test result and an authority ruling). The owner said no review is needed: a test passes or fails. 'bashy sprint accept 385 STORY -m EVIDENCE --override --reason TEXT' still answers 'needs approval from a different vendor'; --override covers only the lease. The only routes left are a cross-vendor review run (which the owner declined, and which first needed a capacity probe) or a person typing the accept. Expected: the owner's waiver is recordable by the agent acting on the owner's instruction, with the reason on the card, for example 'sprint accept --no-review --reason TEXT' gated by the approval chain. Rule this breaks: guards need an escape hatch; agents do the work, people decide. Also seen on the way: accept needs take, take needs prepare or --unprepared, claim needs an active sprint, claim needs a prepared story; each error named the next step, but closing two finished stories took seven commands.

Result (2026-12-17): fixed. yoke d1df54d2: an operator directive with `--preapprove no-review:STORY` (or `no-review:*`) lets the sprint's manager accept without the cross-vendor review; the acceptance names the directive; a blanket `*` pre-approval waives nothing; the refusal names both commands. Test `TestSprintOwnerWaivesReview`. Contract changed first: chain-of-command rule text and assertion A-45 (bashy 9f48d078). Used the same day to close two Sprint 385 stories. Not done: the chain-of-command judge has not been run on the gate host with this change (the new test and the existing accept and review tests pass locally at the pinned commit); the seven-command path to close a finished story is not shortened.
