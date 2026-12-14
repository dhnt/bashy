---
id: 470d3c65319e
kind: task
title: 'S863 N4a Stable Today push digest: a timestamp-only render is not uploaded'
seq: 4374
status: done
created: 2026-12-14T11:16:33.553096Z
assignee: claude-opus5.5-s863
sprint: 863
sprint_id: b7c6c1df-1fab-5af2-b58e-1f3bd9eb7340
sprint_title: On-demand Today updates and request delivery for outposts without satellites
closed: 2026-12-14T11:16:48.635817Z
closed_by: claude-opus5.5-s863
---

Part of N4, delivered first. bashy 2bc02153: local comparison ignores generated_at; wire digest unchanged (hub validates it). Test TestPushSkipsTimestampOnlyChange fails without the change. Umbrella pin a086fa43b covers it.
