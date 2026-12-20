---
id: cae63c9bcd96
kind: task
title: Verify the 19 product field-note pages in the umbrella kb against current behaviour and graduate the ones that hold into bashy kb/defaults
seq: 4931
status: todo
priority: p1
created: 2026-12-20T11:36:40.816749Z
sprint: 945
sprint_id: dab7edc8-4768-532d-ade9-1352dd03e701
sprint_title: 'Measure Bash# communication across bands: person to agent, peer, premier to lower'
---

On 2026-12-20, 19 pages about bashy and outpost as tools were distilled from the assistants' private notes into docs/kb (umbrella commit 09cb5fced), status candidate. They were not shipped to every user because they mix durable behaviour with dated gap lists, and some gaps are fixed (git commit -F, git commit with paths). For each page: run the commands it names, delete what is fixed, file a p0 for each legitimate flag still refused, then add the page that remains with bashy kb add --dir kb/defaults in the bashy repo.
