---
id: 16d058ebd1e0
kind: bug
title: 'yoke pkg/meet: TestRoomFirstText and TestRoomWarmIsolation fail on the dev box at the unchanged base'
seq: 4864
status: done
priority: p2
labels:
    - shaping
created: 2026-12-19T00:26:16.391858Z
closed: 2026-12-24T09:30:14.573776Z
---

Found 2026-12-18 running Sprint 930 story S930.2 through the shaping lane (bashy shape wish src/yoke). Both fail on yoke 94e2c783 and on the candidate, in a plain go test of ./pkg/meet/ on the dev box (macOS). Pre-existing for this change; not classified yet as product, test or venue. Root cause first.

Causes (2026-12-24, base yoke e122e4fe, macOS). Both are test faults; no product change.

1. TestRoomFirstText: the test's stand-in assistant read its terminal in line mode. In that mode macOS drops a line over 1024 bytes (Linux: over 4096). The room's second question is 1288 bytes, so it never arrived and the turn timed out after 8 s. Proof: a bare terminal without yoke code takes 900 bytes and loses 1100; with only line mode switched off in the fixture the second reply starts after 0.23 s. Real assistants read byte by byte, so a real room does not lose its second reply. The timeout was not raised.
2. TestRoomWarmIsolation: the control socket path under the normal macOS temp folder is 106 bytes, over the limit of 103. The product refuses it with a clear fix. The fixture now uses a short home. Test 1 does not have this cause.

Fix: yoke main b5884260cda5 (approved by the supervisor as a8ba96bb7c89, rebased, patch unchanged), one test file. Evidence: the whole of pkg/meet green on macOS (as a8ba96bb7c89) and on the Linux gate host (b5884260cda5).
