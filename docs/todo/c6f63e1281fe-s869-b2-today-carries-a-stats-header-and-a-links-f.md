---
id: c6f63e1281fe
kind: feature
title: S869-B2 today carries a stats header and a links footer as data
seq: 4409
status: done
priority: p2
labels:
    - today
created: 2026-12-14T17:02:09.846976Z
assignee: codex-577dc41b
sprint: 869
sprint_id: 0c354a3d-87ba-5744-95df-39514e0c73b6
sprint_title: 'today: a way out, a stats line and links'
closed: 2026-12-14T17:50:30.166224Z
closed_by: claude-opus5.5
---

Spec: docs/plan-views-on-request.md.
Problem: today says nothing about the person's machines and offers no link to all apps or the three sites.
Behavior: two additive, optional fields in the today document, stats and links. stats is one line: machines online of the total, and processor, memory and disk for this machine, read with bashy resource system --json and the peer status inside today's existing read budget and cache. links is one line below the caught-up line: all apps, dhnt.io, tessaro.sh, niwota.info; the defaults live in today's view settings, so bashy shape wish today changes them. Terminal, JSON, page and card show the same two lines. No other row is added.
Verification: fixture and cross-surface comparison show the same lines; with the stats read made slow, today still answers within 3 seconds and names the read as still updating; a shape wish changes the links and can be undone. Existing today tests stay green.
