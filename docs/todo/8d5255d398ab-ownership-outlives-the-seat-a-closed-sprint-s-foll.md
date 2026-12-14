---
id: 8d5255d398ab
kind: enhancement
title: 'Ownership outlives the seat: a closed sprint''s follow-ups and mail to its retired manager reach a successor, and undeliverable mail fails loudly'
seq: 4377
status: todo
priority: p1
created: 2026-12-14T12:11:09.33366Z
---

Found 2026-12-14 in Sprint 863: a regression from Sprint 851 (e33fb643) was reported to the 851 conductor by bashy mb send; that sprint had ended and its manager retired, so the message was 'queued on the board' with no reader, no bounce and no successor. Follow-ups listed by 'sprint end' have no owner either. Flaw: work and mail are addressed to transient instances/seats, not to a durable owner. Proposal (MVP, owner to approve before a sprint): (1) sprint end records a successor for its follow-ups and its seat (default: the board's owner queue / chain of command); mail to a retired seat and its follow-ups route there. (2) mb send to a seat with no live session and no successor fails non-zero with the fix (the successor or bashy ask), never a silent queue. (3) A defect whose commits trace to a closed sprint goes to triage (Needs-you / the autopilot intake), carrying that sprint's history, not to the retired manager. (4) An unread direct message escalates up the chain after a set time. Reuse: sprint end follow-up list, mb delivery cursors ('delivery UNVERIFIED' already detects no reader), the approval chain.
