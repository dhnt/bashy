---
id: ff912c0a97cd
kind: refactor
title: Everything of bashy's own lives in ~/.bashy and /tmp
seq: 1798146143
status: wontfix
priority: p1
labels:
    - disk
created: 2026-12-27T08:47:03.72067Z
sprint: 992
sprint_id: 434b5f0c-3594-53de-8379-e65c207ee861
sprint_title: 'bashy fits a small computer: it watches, cleans up and reminds who caused the growth'
closed: 2026-12-28T13:00:39.838756Z
---

Owner rule, 2026-12-27: bashy's own operations are restricted to ~/.bashy and /tmp; other folders only as the apps require. See docs/plan-bashy-fits-a-small-computer.md, story 14. Today bashy also writes to ~/.cache/bashy, ~/Library/Caches/bashy, ~/.cache/outpost, ~/.config/bashy, ~/.local/share/bashy, ~/.agents/otel and ~/Library/Application Support; about 140 places in the code choose such a path. Module by module, with a one-time move and a test that fails on any other write.

Settings: BASHY_HOME (exists, default ~/.bashy) is the base; BASHY_TEMP is new (default /tmp/bashy-UID, for its user only; on Windows a bashy folder in the user's temp folder). Definitions and rules are in the plan, "Where bashy may read and write".

Won't fix (pool-6xco5cnt72iyfaix, 2026-12-28): Sprint 992 closed as won't do at the owner's word, 2026-12-28; never started. The plan stays in docs.
