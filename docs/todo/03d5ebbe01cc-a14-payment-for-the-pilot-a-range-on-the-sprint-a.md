---
id: 03d5ebbe01cc
kind: feature
title: 'A14 Payment for the pilot: a range on the sprint, a weight per story, the ledger, and a claim on approval'
seq: 4746
status: done
priority: p1
reporter: claude-fable5.2
created: 2026-12-17T12:02:28.865928Z
assignee: claude-opus5.5
sprint: 926
sprint_id: 885b5917-3f30-58ed-a3c6-a0e3036c054d
sprint_title: 'Paid work: validate the contracting workflow end to end (A/O/C on Riverside Bikes)'
closed: 2026-12-18T00:08:05.767976Z
closed_by: claude-opus5.5
---

Owner, 2026-12-17: the payment features must be ready so dhnt/bashy can be tested with real work. Plan: docs/plan-everyday-users-2026-12.md sections 12 and 15. Depends on A13 (f104743f6de1), which verifies what exists and names the gaps; build only what A13 shows missing, and reuse the usage ledger behind 'bashy offer ledger' and the signed receipts design in docs/sprint-740-master-execution-plan.md. Smallest set that lets one real paid story run end to end:

1. A sprint, or a category of its stories, carries a dollar range set by the owner. A story carries a weight (its share).
2. An accepted bid inside the range is recorded, and each story price follows from bid times weight, fixed before work starts. Prices never exceed the bid; a story with no weight is not paid work.
3. The card shows range, accepted bid, committed (claimed stories), paid and remaining.
4. A ledger record per story: who, which app and story, the price, accepted when, paid when and through which venue. A record only: dhnt holds and moves no money.
5. On the owner approval of the shaped change, the contributor can claim the story amount; the claim and the owner confirmation that it was paid are recorded. For the pilot the payment itself goes through the venue the work was posted on.
6. Each operation is a command with --json output. An amount can be kept private: not written to the committed todo store, the public card text or the message board unless the owner says so.

Payment is a shapeware feature: write the contract first, one assertion per rule above, then the code until its judge passes. Not in this story: in-app payout and customer payment through an app owner own provider, and the shared payment part with its three facets; those follow once A13 has reported and the pilot has run. Prior art to record on the story before dispatch: how contracting sites and bounty platforms represent a budget range, a bid, milestones and release on approval; the known pitfalls (double payment, a claim without approval, amounts leaking into public records).

Check: unattended, with fake accounts and no real money: the owner sets a range, a fake bidder bids, the bid is accepted, prices appear on the stories, the bidder joins the work circle, claims a story, submits, the owner approves, the claim is recorded and marked paid; a claim before approval is refused with an error that says why; a bid outside the range is refused; with privacy on, no amount appears in any committed file.

Moved to Sprint 926 (owner, 2026-12-17): A14 minimal is the one budget feature the paid-work e2e needs. Plan docs/plan-paid-work-workflow-e2e.md, story S1: sprint budget range and story weight (default equal shares, percentage override), bid accept inside the range, payout claim refused before approval, payout confirm per venue, a JSON-lines ledger under the sprint store, --json on every verb, privacy keeps amounts out of committed files.
