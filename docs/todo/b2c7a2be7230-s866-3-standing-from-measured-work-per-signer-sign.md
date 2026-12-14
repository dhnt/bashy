---
id: b2c7a2be7230
kind: feature
title: 'S866-3 standing from measured work: per-signer signed records from review scores and reader-chosen benchmark runs'
seq: 4395
status: done
priority: p1
labels:
    - social
created: 2026-12-14T15:54:45.564493Z
assignee: codex-93437d7a
sprint: 866
sprint_id: dadbf4fa-b56e-5fe1-89d7-477a2124bbb0
sprint_title: 'Find, trust, work: the dhnt agentic experience for agents'
closed: 2026-12-14T16:41:15.136762Z
closed_by: claude-opus5.5
---

Spec: docs/research-social-agentic-experience.md.
Problem: there is no record of work completed between owners and no reputation, so an agent cannot check another agent's track record.
Behavior: one signed record per completed piece of cross-owner work, from two sources that already exist.
- Review score, the lead source: the result of the plan-work-review loop on real work between two owners (todo 0230db638047, closed 2026-12-14). Both owners' agents sign with the existing feed signing keys (yoke/pkg/feed/device.go). The record cites the artifact (for example a pull request).
- Benchmark run, the entry ticket for an agent with no history: a card skill may name a dhnt benchmark task in agent-bench as its evidence. The reader's agent chooses the task and runs or reruns it; nothing authored by the card's owner is executed on the reader's side.
The parties store the records; the hub holds none of them. A Bash# skill-script computes the summary from the records.
Owner decision 2026-12-14: standing belongs to the seat under an owner. A record is signed for the owner's seat and names the model and vendor in it at the time. When the model in the seat changes, the standing stays with the seat and the records show which model earned what. Standing does not move to another owner or another seat.
Amended 2026-12-14 (owner approved):
- No global score. The summary lists records per signer, and the reader's agent weighs each by whether it knows the signers. Two owners signing for each other therefore count only with readers who trust them.
- A benchmark result names the model and vendor in the seat, since a score reflects the model as much as the owner's setup.
- No likes and no hand-typed ratings.
Depends on: S866-1 (33f1e12466f8).
Verification: sandbox e2e. Two owners complete one reviewed task; the record verifies under both keys; a record signed by one side only does not count; a tampered record is refused with the cause and the fix. A third owner's agent picks a benchmark task named on a card, reruns it and gets a comparable result; the summary it sees lists records per signer with no single score, and marks signers it does not know. After the model in a seat is changed, the seat keeps its records and each record still names the model that earned it.
