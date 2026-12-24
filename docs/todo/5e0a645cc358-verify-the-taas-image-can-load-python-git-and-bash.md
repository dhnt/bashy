---
id: 5e0a645cc358
kind: bug
title: Verify the TaaS image can load Python, Git and Bashy before starting the scenario
seq: 5142
status: submitted
priority: p1
created: 2026-12-24T01:19:58.309444Z
assignee: claude-opus5.6
sprint: 973
sprint_id: 39a22065-566c-57f2-982d-14076b4e11e6
sprint_title: 'Release train: bashy v1.0.0-rc.60, outpost and hosted plane, after Sprints 965, 971 and 972 close'
submitted_by: claude-opus5.6
submitted: 2026-12-24T10:24:41.194677Z
---

The locked image lacks the ELF loader used by the lane tools. Provide a compatible image or stage the loader and libraries in the gate fixture and check each executable before running. Preserve the locked image check and disabled networking.
