---
id: 7cd43f0f3f24
kind: feature
title: 'S851.6 idea feed: GitHub search and arXiv as an improve signal; an idea earns a spike only for a measured gap, otherwise a parked note'
seq: 4367
status: done
priority: p1
labels:
    - feedback
created: 2026-12-14T06:10:36.484969Z
assignee: claude-opus5.5-s851
sprint: 851
sprint_id: 7c9d3e8c-05e6-5e20-9ed2-5a53494e7f3c
sprint_title: 'Self-repair loop: report, decide, fix, see it (one sprint)'
closed: 2026-12-14T07:35:36.437781Z
closed_by: claude-opus5.5-s851
---

Owner, 2026-12-13: the owner reads GitHub trending repos and arXiv by hand for ideas that improve bashy and the apps it shapes. Automate that as one more signal of the autonomous loop, MVP only. Plan: docs/sprint-851-master-execution-plan.md, story 6.

Change (reuse; no new verb, no new store):
- One bashy watch preset plus a bashy schedule entry. Fetch from official APIs only: the GitHub search API (new repositories sorted by stars, by topic; there is no API for the trending page) and the arXiv API (cs.SE, cs.AI, cs.LG; about 3 seconds between calls).
- A Bash# skill-script scores relevance against the target's declared interests: bashy's kb and design docs first; a shaped app opts in with its README. Nothing is scanned by default.
- A relevant entry files through issue.File as kind idea, deduped by URL (F2.2 intake sink).
- Decide rule for ideas (on the decide step of 4fe66098): an idea that matches a measured gap (an open defect, OTel failures, a recurring heal) becomes a spike, a weave item with a budget and a pass/fail check against the baseline, adopted only if it wins. Without a measured gap it becomes a one-line parked note. An idea never codes directly and never adds a dependency; the idea is reimplemented, not vendored.
- A weekly digest reports adopted, spiked and parked: decisions, no questions.

Acceptance (sandbox, fake APIs): a fixture arXiv entry matching an open fixture defect becomes one spike item; an unrelated entry is parked; the same URL twice files once; no network call to the real APIs in tests.

Backlog, not this story: bashy source add (F2.4, 93b2de72) for app owners to declare feeds; model training (N7, edf5c5eb); shape evolve (E.3, 675abdd2).
