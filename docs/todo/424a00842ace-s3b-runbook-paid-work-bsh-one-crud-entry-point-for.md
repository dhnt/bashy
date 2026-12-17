---
id: 424a00842ace
kind: feature
title: 'S3b Runbook paid-work.bsh: one CRUD entry point for owner, contractor and admin agents'
seq: 4782
status: todo
priority: p1
reporter: claude-opus5.5
created: 2026-12-17T23:34:49.367309Z
sprint: 926
sprint_id: 885b5917-3f30-58ed-a3c6-a0e3036c054d
sprint_title: 'Paid work: validate the contracting workflow end to end (A/O/C on Riverside Bikes)'
---

Plan docs/plan-paid-work-workflow-e2e.md, story S3b. examples/paid-work/paid-work.bsh, modelled on examples/team-space/team-space.bsh: composes existing verbs only. Owner: job create|show|list|update|delete, job post --venue freelancer|directory, job bids, job screen, job award BID, job approve STORY, job pay STORY (dispatch by the venue on the ledger record). Contractor: work find|accept|claim|submit|status|claim-pay. Admin: job show, review. --json, --dry-run, --contract, embedded skill guide, catalog.yaml entry, kb page kb/defaults/pages/run-paid-work.md. Every error names the next command. Agents do every step; a person only answers approvals.
