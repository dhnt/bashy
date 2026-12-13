---
id: "770341213417"
kind: enhancement
title: Default view shapes for the pushed sprint, meet and shape pages (hide ids, slugs and timestamps)
seq: 4346
status: todo
priority: p2
created: 2026-12-13T20:13:31.237254Z
---

Sprint 856 follow-up, 2026-12-13. The generated sprint face lists every card field (uuid, slug, created, updated_at) before the stories. A person can already hide them: bashy ui shape sprint board --set hide=uuid,slug,created,updated_at. Shipping a default shape as data for the three default pushed views would make the first page read as title, goal and stories with brief. Not built in the sprint: bashy does not guess; decide the default with the owner after first use.
