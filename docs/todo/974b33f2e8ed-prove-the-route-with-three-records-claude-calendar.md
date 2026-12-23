---
id: 974b33f2e8ed
kind: feature
title: 'Prove the route with three records: claude-calendar, claude-review, agy-image'
seq: 5133
status: todo
priority: p2
labels:
    - vendor-services
reporter: claude-opus5.6
created: 2026-12-23T23:08:59.927219Z
sprint: 969
sprint_id: 3f21b6e6-c0f1-5a84-9508-7a3e438e67c0
sprint_title: 'Vendor features as registered commands: agents add them as data'
depends:
    - 78d9573b7383
    - 6a26e8b6f440
    - 44f36fd0b393
    - a362ef47982a
points: 5
---

Spec: docs/sprint-969-master-execution-plan.md. Repo: bashy. Depends on the three other stories of this sprint and on a362ef47982a (--help never acts, Sprint 965).

Use vendor-features to add claude-calendar (calendar.read, read only), claude-review (review) and agy-image (image.generate). No Go change; if one is needed, the route is not proven, so say so. A record whose probe fails is not registered; its result is recorded here.

Also: service-door rows calendar and review in examples/defaults/bashy-defaults.bsh; a synopsis for every door verb (the MCP description is blank today); move search-claude onto tool:.

Related: 6c5ddbb761b0 (mail, calendar and files through the assistant's own connector), f146abe89f41 (capability map); this delivers part of each and closes neither.

Done when each record has a passing live probe or a recorded failure, the defaults and service-door tests pass, and search-claude still returns cited results. claude-calendar declares unset_env as story 6a26e8b6f440 defines it (owner said yes, 2026-12-23), if the connectors prove hidden. agy-image needs the owner's go first if it uses paid credits.

Added at handoff, 2026-12-23 (supervisor):
- S4a: this repository is public. A live calendar, mail or drive probe records outcome, count, time and version only: never a title, name, address, body or link. The same holds for logs and board posts.
- S4b: agy-image waits for the owner's go if it uses paid credits; ask through bashy approve request, and finish the rest meanwhile.
