---
id: 0d434973537c
kind: refactor
title: 'S990.3 dhnt/optional: its own repository, and optional/ moves there; tools nobody typed go first'
seq: 1798146078
status: todo
priority: p1
created: 2026-12-26T04:12:52.695875Z
sprint: 990
sprint_id: e3088890-c85e-59f3-b7d3-084a346f1920
sprint_title: 'Empty shell: bashy ships the shell and the rod, every other tool comes from dhnt/optional when needed'
---

After S990.2 and Sprint 987. Laid out like dhnt/examples. The owner approved creating the public repository on 2026-12-25. The eleven tools of 26e6e6436c16 in Sprint 987 move here, once: the supervisor of 987 put that story on hold on 2026-12-26. Its test comes along: karmadactl, kcat, mongosh, mosquitto, rabbitmqadmin, valkey-cli, twilio, snow, sf, m365 and gam each still run by name. If 990 does not go ahead, the story returns to 987. self bootstrap reads optional/ from the bashy checkout (internal/agentos/self_offline.go) and must follow the pinned dhnt/optional. Done when: every moved tool still runs and is found by name.

Plan: docs/plan-empty-shell-and-optional.md
