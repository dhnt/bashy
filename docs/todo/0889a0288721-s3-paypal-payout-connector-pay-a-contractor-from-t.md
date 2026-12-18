---
id: 0889a0288721
kind: feature
title: 'S3 PayPal payout connector: pay a contractor from the app owner''s own account, with a go'
seq: 4781
status: done
priority: p1
reporter: claude-opus5.5
created: 2026-12-17T23:34:48.906622Z
assignee: claude-opus5.5
sprint: 926
sprint_id: 885b5917-3f30-58ed-a3c6-a0e3036c054d
sprint_title: 'Paid work: validate the contracting workflow end to end (A/O/C on Riverside Bikes)'
closed: 2026-12-18T00:08:22.156781Z
closed_by: claude-opus5.5
---

Plan docs/plan-paid-work-workflow-e2e.md, story S3; payouts part of S892.2 (04b3c7fccbb7). Bash# skill-script examples/paypal/paypal.bsh, same skeleton as S2: OAuth client-credentials token exchange, payouts send to an email with sender_batch_id = approval digest (idempotent), payouts status; amount and payee shown in the approval; read verbs free. Check: httptest fake provider; no call without approval; replay sends nothing new. dhnt holds and moves no money.
