---
id: 424a00842ace
kind: feature
title: 'S3b Runbook paid-work.bsh: one CRUD entry point for owner, contractor and admin agents'
seq: 4782
status: done
priority: p1
reporter: claude-opus5.5
created: 2026-12-17T23:34:49.367309Z
assignee: claude-opus5.5
sprint: 926
sprint_id: 885b5917-3f30-58ed-a3c6-a0e3036c054d
sprint_title: 'Paid work: validate the contracting workflow end to end (A/O/C on Riverside Bikes)'
closed: 2026-12-18T00:38:30.617208Z
closed_by: claude-opus5.5
submitted_by: claude-opus5.5
submitted: 2026-12-18T00:38:29.649771Z
---

Plan docs/plan-paid-work-workflow-e2e.md, story S3b. The runbook bashy/examples/paid-work/paid-work.bsh is written and pushed (bashy main); FINISH it, do not redesign it. Read it, examples/freelancer/freelancer_test.go (the test template: builds bashy once, fake approve door, run helper) and bashy/shapeware/paid-work/CONTRACT.md (A-10).

Do:
1. bashy/examples/paid-work/paid_work_test.go with TestPaidWorkPaysByVenue (contract A-10). Use a fake door (PAID_WORK_BASHY points at a sh script that logs argv and answers): `sprint budget show N --json` returns a canned budget view (schema bashy-sprint-budget-v1: bid.venue, stories[].story/assignee/status/price_cents); `freelancer ...`, `paypal ...` print {"status":"sent",...} (paypal result.batch_header.payout_batch_id) or, when told, {"status":"pending"} with exit 6; `sprint budget paid ...` prints {}. Assert: venue freelancer -> `freelancer milestone release M --amount 300.00 --payee WHO` then `sprint budget paid N STORY --venue freelancer --ref M`; venue directory -> `paypal payout --to EMAIL --amount 300.00 --ref story STORY` then `sprint budget paid ... --venue paypal --ref BATCH`; any other venue -> only `sprint budget paid ... --venue VENUE --ref R`; a pending send exits 6 and records nothing; a story not done is refused with an error naming `bashy paid-work job approve`; a story with no price is refused. Add TestPaidWorkJobComposesVerbs: job create calls sprint budget set, profile card set --group, shape scope set shape --circle; job award on a freelancer job calls freelancer award, sprint budget bid ... --venue freelancer --ref BID, member invite EMAIL --circle CIRCLE. Fix the script where a test shows a defect (root cause in the commit message).
2. bashy/examples/paid-work/register.sh like examples/freelancer/register.sh (effects read,write,exec,net,spend) and a catalog.yaml entry ("Paid Work", aliases "hire a contractor", "contracting workflow"); python3 -m unittest test_catalog from examples/ must pass.
3. kb page bashy/kb/defaults/pages/run-paid-work.md: one short agent-directed page pointing at bashy paid-work (owner, contractor, admin verbs; approvals are the person's; dhnt holds no money). Follow an existing page's frontmatter; the kb lint for defaults must pass (find it with grep -rn 'kb/defaults' bashy/internal --include=*_test.go).
4. Regenerate the embedded mirror in the SAME commit: cd bashy && GOWORK=off go generate ./internal/agentos/adapterembed.
Rules: Go/Bash# only; no podman, containers or VM on this machine; tests with fakes only; commit trailers Sprint: #926 / Story: #4782 / Story-ID: 424a00842ace.
Verify: cd bashy/examples/paid-work && GOWORK=off go test -count=1 . && cd ../.. && GOWORK=off go test -count=1 -run 'TestEmbeddedAdaptersMatchSourceTree' ./internal/agentos
