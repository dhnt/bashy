---
id: 5964419acb2f
kind: story
title: 'S912: keep the detached caller check on adapter coordination commands'
seq: 4686
status: done
priority: p1
created: 2026-12-16T13:52:29.004616Z
assignee: pool-qwjlzig5eybyso7t
sprint: 912
sprint_id: 5b9ca285-6e4d-540c-9700-93a816dc0f11
sprint_title: A fixed roster of named team members, and rooms that answer
closed: 2026-12-16T13:58:10.715997Z
closed_by: pool-qwjlzig5eybyso7t
prepared_by: instance/7bd6e52f-d990-4e33-846e-f582b38f65cc
prepared: 2026-12-16T13:52:36.301264Z
prepared_digest: sha256:28dee286946440cfae7a224eef270727c1b4f569c242c69d619cfee487080be3
submitted_by: pool-qwjlzig5eybyso7t
submitted: 2026-12-16T13:54:29.214185Z
---

The P0 process probe found that host adapter mode skips the identity check. Apply the same attribution gate to coordination verbs, keep hint suppression, verify direct and adapter calls plus gateway coverage.
