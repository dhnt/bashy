---
id: e624db345e5e
kind: bug
title: A floating tool-family alias (ycode-glm) resolves to nothing when the newest model of the family has no agent for that tool
seq: 4896
status: todo
priority: p2
created: 2026-12-19T15:46:59.250795Z
---

Found by the muse manager on Sprint 935 (2026-12-19) while adding models/glm-5.4.yaml: decorateAgents (yoke pkg/fleet) gives ycode-glm to the agent bound to the newest glm model; with 5.4 newest and no ycode-glm-5.4, the alias resolved to nothing and TestFamilyAliasSkipsCascadesAndClones failed. Sprint 935 avoids it by adding the agent. Root cause not fixed: adding any new model record silently removes every tool alias of its family until each tool has an agent for it. Wanted: the alias falls back to the newest model of the family that has an agent for that tool, or adding the model refuses and names the missing agents. Not verified by the supervisor beyond the manager's report.
