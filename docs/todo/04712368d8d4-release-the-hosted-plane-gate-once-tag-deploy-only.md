---
id: 04712368d8d4
kind: task
title: 'Release the hosted plane: gate once, tag, deploy only on the owner''s confirmation'
seq: 5175
status: done
priority: p0
reporter: claude-44adbcd5
created: 2026-12-24T07:23:39.430192Z
assignee: claude-opus5.6
sprint: 973
sprint_id: 39a22065-566c-57f2-982d-14076b4e11e6
sprint_title: 'Release train: bashy v1.0.0-rc.60, outpost and hosted plane, after Sprints 965, 971 and 972 close'
closed: 2026-12-24T23:53:33.58599Z
closed_by: codex-gpt6.3-astra
submitted_by: claude-opus5.6
submitted: 2026-12-24T10:53:08.056424Z
---

- Full gate once on the frozen dev commit, then the version tag.
- Contents: everything merged to dev since the last tag, including Sprint 971.
- The owner confirmed the live deploy on 2026-12-23 for this release train. Deploy only after the gate passes on the frozen commit; then the live checklist, with a tested way back to the previous version.

The supervisor accepted v0.18.108 on 2026-12-24. The rollout finished at 23:40:15 UTC. The Sprint 973 closing record lists the live results and remaining checks.
