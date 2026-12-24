---
id: 914ef01aea86
kind: feature
title: Weekly encrypted copy of the hosted data and of the code at a second provider, ready for v1.0.0
seq: 5210
status: todo
priority: p1
reporter: claude-44adbcd5
created: 2026-12-24T16:16:09.45366Z
sprint: 128
sprint_id: d87fc590-0412-5474-95c7-adab72e62a76
sprint_title: bashy v1.0.0 official release
---

Agreed by the owner 2026-12-24 as part of Sprint 128. Two weekly copies at a second provider, chosen by the owner: the hosted service's data, encrypted before it leaves, and all code repositories. Hosted data never goes to a code host. The current provider's automatic backups stay as they are.

Acceptance: a missed or failed copy is reported, not silent; one restore of the data copy into a throwaway database and one fresh clone from the code copy, both by an agent; tests use fake data. How long copies are kept, the cost and who holds the key are owner decisions, asked before anything is set up; the key is not kept only at either provider. No live data is copied before that.
