---
id: 7b72b4304610
kind: bug
title: Needs you still counts refused options and failed commands of agents
seq: 1798146266
status: todo
priority: p1
created: 2026-12-29T16:04:29.582044Z
---

Follow-up of 3e618b65 (Sprint 996). Measured 29 Dec on a computer in daily use: the agenda says 'Needs you: 1130'. 1035 of the entries could be traced to their record: 552 are automatic records with the label bashy-source (3e618b65 stops counting them), 453 are automatic too (origin feedback:feedback) but have no label: options and commands that agents tried and that bashy refused. A person can do nothing with these either; they hide the few real requests (7 red ones). Not in 3e618b65 on purpose, its limits were set by the reviewer. Decide: an automatic record never counts unless it is p0, whatever its class; it stays in the todo list, and agents or the wish review look after it. Also decide what happens with the old ones (close by age, or group into one line). A new computer starts at 0 but fills up in the same way as soon as agents work on it. Accept: a home with such records and one real request shows 1.
