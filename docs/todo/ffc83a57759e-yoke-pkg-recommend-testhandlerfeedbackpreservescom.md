---
id: ffc83a57759e
kind: test
title: yoke pkg/recommend TestHandlerFeedbackPreservesCommandResult expects one outbox file, but feedback capture writes a .json and a .local marker
seq: 4955
status: done
priority: p2
labels:
    - feedback
reporter: claude-opus5.5
created: 2026-12-21T09:59:38.497853Z
assignee: claude-opus5.5
sprint: 949
sprint_id: 7e0fbd93-9fbf-5b20-b440-2b5b9391be31
sprint_title: 'bashy git parity and test hygiene: findings from the cloudbox clone and the --get-all fix'
closed: 2026-12-21T11:41:18.094081Z
closed_by: claude-opus5.5
---

Pre-existing at yoke 23328738, found 2026-12-21 while testing 514a5aca on the new dev machine. It fails with and without that change: 'outbox = [- <sig>.json - <sig>.local], <nil>'. The test (0348de9a, 2026-12-07) asserts len(outbox) == 1. Since 099e1973 (2026-12-10, 'feedback: file local captures independently of hub delivery'), capture also writes a <sig>.local marker beside the record. Classification: test defect; the expectation predates the marker. Fix: count only the .json record (or assert the pair) and read the .json. Not checked: whether CI's ratchet (test/known-failures.txt) lists it; it is not in that file at 23328738.

## Root cause verified (test defect)

The one-file assertion dates to 0348de9a. Commit 099e1973 introduced the local marker during drain. Commit 65a47fb5 brought that marker into the path this test exercises when Capture began calling fileCapturedRecord immediately. The outbox now has one JSON record and may also hold filing metadata. Count JSON records and keep checking the coalesced count, redaction, diagnostic and exit result. The test is absent from test/known-failures.txt at 9096225b.

The supervisor accepted 4599b6d9 after the entire recommend package passed on the gate host. Yoke main 67407d9a preserves the reviewed test after rebase. The next Yoke pin move will include the test.
