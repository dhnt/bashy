---
id: e87e7dc21ab1
kind: feature
title: 'S856-9 Hub: a person''s pushed views beside today on dhnt.io, niwota.info and tessaro.sh'
seq: 4328
status: done
priority: p1
labels:
    - hub
created: 2026-12-13T19:03:21.564489Z
assignee: claude-fable5.2-s856
sprint: 856
sprint_id: 08e0a2cc-fccd-5ead-9a11-12ba3721a4b1
sprint_title: 'A face for every bashy tool: generated view per surface, shapeable'
closed: 2026-12-13T20:24:08.621451Z
closed_by: claude-fable5.2-s856
---

Hub side of S856-7, developed in the hosted workspace; this item records the public contract only. The content route PUT /api/v1/content/{kind}/{key} already takes a kind and a key. Needed: the signed-in home lists the person's pushed views beside today; one page per key on all three domains, framed as today --html is, refreshing itself; the gateway serves one generic view card for tools that return a view document (S856-4). Done when merged to dev and verified on the gate host; it ships with the next release train, live-site checks are a train item.
