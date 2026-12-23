---
id: 9b2455a99009
kind: feature
title: 'R1: mb and room prune with date and field filters'
seq: 3615
status: done
priority: p1
created: 2026-12-04T22:54:56.115108Z
assignee: muse-spark1.3
sprint: 793
sprint_id: 7dd26da5-18d7-58ca-b5fe-bcdf301c763e
sprint_title: 'Message retention: keep forever, prune by date and fields'
depends:
    - a270b978b37b
points: 5
closed: 2026-12-23T20:47:48.363105Z
closed_by: muse-spark1.3
submitted_by: muse-spark1.3
submitted: 2026-12-23T20:42:02.259531Z
---

MVP scope (triaged 2026-12-23; this part is what to build):

`bashy mb prune` and `bashy room prune` on yoke pkg/prune, live files and archives. Filters: --older, --before, --from, and --topic (mb) or --room (room), combined with AND; a field the noun does not carry is refused with the fields it accepts. Preview by default, --apply removes.
An unread directed message is always kept. Sequence numbers are never reused. Write under the existing board and timeline locks, so a post made during a prune is not lost.
Acceptance on fixture stores only, never the live store: preview lists exactly the filtered set; --apply removes it and nothing else; an unread directed message survives; a post made during --apply survives; the next post gets a new number.
Cut: --after, --to, --sprint, --kind, --include-unread, and the per-entry 'pruned on DATE by FILTER' record. A lookup of a removed number says it was pruned or never existed.

## Original scope (background only)

bashy mb prune and bashy room prune on yoke pkg/prune, covering live files and monthly archives. Shared filter vocabulary: --older/--before/--after and --from/--to/--topic|--room/--sprint/--kind, combined with AND; a field a noun does not carry is rejected with the fields it accepts. Preview by default, --apply removes. Unread directed entries are kept unless --include-unread (logged: who, filter). Sequence numbers never reused; a pruned seq resolves as 'pruned on DATE by FILTER'. Acceptance (fixture stores): preview lists exactly the filtered set; --apply removes it and nothing else; an unread directed post survives without the override; findArchivedPost/Event of a pruned seq reports pruned. Sections 3-4 of docs/design-message-retention-prune.md.
