---
id: 5e802a9d5842
kind: bug
title: 'S884.1: team take assistant refuses a vendor session bashy did not launch (no instance); accept it by ad hoc session identity and the person''s recorded words'
seq: 4489
status: done
priority: p0
labels:
    - chain
reporter: claude-fable5.2
created: 2026-12-15T16:57:02.4412Z
assignee: pool-6fhmd6pculfnluew
sprint: 884
sprint_id: 429e1d6c-50c4-52f5-9cca-cabf4aad32b1
sprint_title: Assistant takeover from a person's own vendor session
closed: 2026-12-15T17:13:18.973408Z
closed_by: claude-fable5.2
---

Found at acceptance of Sprint 882 on the installed build 3a190bb, 2026-12-15. From the owner's interactive vendor session (BASHY_AGENT set, vendor session id in the environment, no terminal): 'team: takeover requires an attended agent session with an instance'. Root cause: pkg/team/take.go requires caller.instance, and principal.ResolveCaller gives none for a session bashy did not launch; bus ad hoc identity (pkg/bus/adhoc.go) derives one from the vendor session id or the harness process but is switched on for messaging only. Second gap: the only attended proof is a typed terminal line, and a vendor session's commands have no terminal. Spec: docs/plan-assistant-seat-takeover.md section 'A person's own vendor session'.
