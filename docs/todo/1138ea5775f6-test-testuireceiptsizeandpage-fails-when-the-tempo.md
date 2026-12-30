---
id: 1138ea5775f6
kind: task
title: 'Test: TestUIReceiptSizeAndPage fails when the temporary folder has ''private'' in its path'
seq: 1798146298
status: todo
created: 2026-12-30T01:09:53.747225Z
---

internal/agentos/ui_receipt_test.go checks that the receipt does not contain "private". The receipt names the path of the page, so the test fails when the temporary folder is below /private/tmp, a normal path on macOS. Seen 2026-12-29 at bashy 931c15ed6 on a test Mac; with the normal temporary folder it passes. No product fault.
Fix, test only: look for the marked data ("privateValue", "private note") after the first line.
