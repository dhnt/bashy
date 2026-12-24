---
id: 1f01a53889e1
kind: bug
title: 'bashy internal/agentos: five tests fail at bashy 4e90bc58 with yoke 85425741 on the gate host (TestDagMdReleaseTargets, TestSelfShapingE2E, TestMCPCircleStoreDefaultProfileAndSchemas, TestSkillHelpClassicSnapshots, TestSkillHelpMCP)'
seq: 4372
status: done
priority: p1
labels:
    - test
created: 2026-12-14T07:07:55.890626Z
closed: 2026-12-24T15:59:47.166161Z
---

Found 2026-12-13 by the Sprint 851 gate lane on the Windows test host (Ubuntu-24.04 WSL, go1.27.5, run as the test user, GOWORK=off, -count=1). All five fail identically at the base commits (bashy 4e90bc58, yoke pin 85425741), so they predate Sprint 851 and are not repaired by it. Observed: TestDagMdReleaseTargets 'release-dist rc=1'; TestSelfShapingE2E gate 'fake-bashy: 13: exec: -c: not found' (exit 127); TestMCPCircleStoreDefaultProfileAndSchemas 'cannot unmarshal object into ._meta.ui of type []string'; TestSkillHelpClassicSnapshots 'human classic sprint changed'; TestSkillHelpMCP 'MCP object differs'. Root cause not yet identified: per the rule, identify by name against the last green evidence, check the venue, then bisect.
