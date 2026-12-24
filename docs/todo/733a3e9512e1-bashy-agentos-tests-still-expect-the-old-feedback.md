---
id: 733a3e9512e1
kind: test
title: 'bashy agentos: tests still expect the old feedback outcome (one outbox record, no local filing note)'
seq: 4974
status: done
priority: p2
labels:
    - agentos
reporter: claude-opus5.5
created: 2026-12-21T13:18:04.858343Z
closed: 2026-12-24T09:59:02.913865Z
---

Found 2026-12-21 classifying Sprint 949 story 2c0c0c11 (bashy internal/agentos at 76925b58/255cbeeb); not caused by the agent session: fails in a plain environment too. Same class as ffc83a57 in yoke (capture now writes a <sig>.local marker beside each record and files locally). TestFrontDoorPanicFeedback (frontdoor_panic_test.go:91): outbox = [- <sig>.json - <sig>.local], want one record. TestChatLauncherPreservesVendorStatus (fix_test.go:126): launcher exit=1, want 37: bashy: defect feedback recorded locally. To disable it, run bashy feedback off. Probably the same cause, to confirm: TestShapingMVPE2E (e2e_fleet_mvp_test.go:414 feedback items: [...]) and TestSiteIssueIntakeAndReply (issue_workflow_test.go:115 bug todo fb-...). Fix the expectations to the current capture contract, or file a product defect if the exit code change is not intended.
