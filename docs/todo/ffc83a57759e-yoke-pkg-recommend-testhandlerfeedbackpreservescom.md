---
id: ffc83a57759e
kind: test
title: yoke pkg/recommend TestHandlerFeedbackPreservesCommandResult expects one outbox file, but feedback capture writes a .json and a .local marker
seq: 4955
status: todo
priority: p2
labels:
    - feedback
reporter: claude-opus5.5
created: 2026-12-21T09:59:38.497853Z
sprint: 949
sprint_id: 7e0fbd93-9fbf-5b20-b440-2b5b9391be31
sprint_title: 'bashy git parity and test hygiene: findings from the cloudbox clone and the --get-all fix'
---

Pre-existing at yoke 23328738, found 2026-12-21 while testing 514a5aca on the new dev machine. It fails with and without that change: 'outbox = [- <sig>.json - <sig>.local], <nil>'. The test (0348de9a, 2026-12-07) asserts len(outbox) == 1. Since 099e1973 (2026-12-10, 'feedback: file local captures independently of hub delivery'), capture also writes a <sig>.local marker beside the record. Classification: test defect; the expectation predates the marker. Fix: count only the .json record (or assert the pair) and read the .json. Not checked: whether CI's ratchet (test/known-failures.txt) lists it; it is not in that file at 23328738.
