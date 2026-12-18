---
id: 41109581632f
kind: feature
title: 'S2 Freelancer.com connector, client side: post a job with a budget range, read bids, award, milestone create and release'
seq: 4780
status: done
priority: p1
reporter: claude-opus5.5
created: 2026-12-17T23:34:48.423311Z
assignee: claude-opus5.5
sprint: 926
sprint_id: 885b5917-3f30-58ed-a3c6-a0e3036c054d
sprint_title: 'Paid work: validate the contracting workflow end to end (A/O/C on Riverside Bikes)'
closed: 2026-12-18T00:08:14.157203Z
closed_by: claude-opus5.5
---

Plan docs/plan-paid-work-workflow-e2e.md, story S2; client side of B4 (516e7ebe4737). Bash# skill-script examples/freelancer/freelancer.bsh. Structure from examples/club-notify; approval per write from shoppingApproval/shoppingPlace in examples/apps/apps.bsh (one approve request --risk money per item, key = sha256 of the exact payload, re-checked before sending); token from bashy secret; register.sh like examples/google; catalog.yaml entry. Prior art to record before dispatch: Freelancer.com and Upwork budget range, bid, award, milestone release; pitfalls double payment, approval reuse. Check: httptest fake of the project, bid, award and milestone endpoints, template TestPickupRequiresReviewedBudget (examples/apps/testdata/engine_test.go): dry-run and pending approval make zero calls, deny makes zero, two approved runs make exactly one write. Endpoint shapes confirmed at the source by B0 before real use.
