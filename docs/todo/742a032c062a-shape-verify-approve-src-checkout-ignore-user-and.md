---
id: 742a032c062a
kind: bug
title: shape verify/approve src/<checkout> ignore --user and need BASHY_PRINCIPAL, which in an agent session then needs --as PERSON to pass the authored-actor check
seq: 4299
status: done
priority: p1
labels:
    - shaping
    - src
reporter: claude-opus5.5-s849
created: 2026-12-13T15:32:08.549496Z
assignee: codex-gpt6.2-astra
sprint: 849
sprint_id: d83a4089-d9d7-5f17-a6cd-e48d72922079
sprint_title: 'Dogfood layout: the dev box is set up like every bashy user after release; bashy shapes itself and each user shapes their own today'
closed: 2026-12-13T16:13:09.667148Z
closed_by: claude-opus5.5-s849
---

Found by Sprint 849 G9 on rc.55 candidate (bashy 7e4892f8 + yoke 1f6dbc85). The shape CLI resolves r.User (defaulting to the OS user for src/ targets), but yoke pkg/src/gate.go VerifyPR/requireEvidence read only src.Principal() = $BASHY_PRINCIPAL, so 'bashy shape verify src/yoke --user U ID' fails 'no principal is resolved'. Setting BASHY_PRINCIPAL disables the ad hoc identity adoption (yoke pkg/bus/adhoc.go), so inside a codex/claude session the call is then refused as 'unattributed agent session' unless --as <person> is also given. A user asking their assistant to verify a src PR hits both. Fix: pass the CLI-resolved principal into src verify/approve (as the today path does). The G8 sandbox e2e set BASHY_PRINCIPAL, which is why it stayed green. Classification: product defect.
