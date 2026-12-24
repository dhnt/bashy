---
id: 974b33f2e8ed
kind: feature
title: 'Prove the route with three records: claude-calendar, claude-review, agy-image'
seq: 5133
status: done
priority: p2
labels:
    - vendor-services
reporter: claude-opus5.6
created: 2026-12-23T23:08:59.927219Z
assignee: claude-fc54dc6e
sprint: 969
sprint_id: 3f21b6e6-c0f1-5a84-9508-7a3e438e67c0
sprint_title: 'Vendor features as registered commands: agents add them as data'
depends:
    - 78d9573b7383
    - 6a26e8b6f440
    - 44f36fd0b393
    - a362ef47982a
points: 5
closed: 2026-12-24T03:20:58.364977Z
closed_by: claude-fc54dc6e
submitted_by: claude-fc54dc6e
submitted: 2026-12-24T00:33:25.303478Z
---

Spec: docs/sprint-969-master-execution-plan.md. Repo: bashy. Depends on the three other stories of this sprint and on a362ef47982a (--help never acts, Sprint 965).

Use vendor-features to add claude-calendar (calendar.read, read only), claude-review (review) and agy-image (image.generate). No Go change; if one is needed, the route is not proven, so say so. A record whose probe fails is not registered; its result is recorded here.

Also: service-door rows calendar and review in examples/defaults/bashy-defaults.bsh; a synopsis for every door verb (the MCP description is blank today); move search-claude onto tool:.

Related: 6c5ddbb761b0 (mail, calendar and files through the assistant's own connector), f146abe89f41 (capability map); this delivers part of each and closes neither.

Done when each record has a passing live probe or a recorded failure, the defaults and service-door tests pass, and search-claude still returns cited results. claude-calendar declares unset_env as story 6a26e8b6f440 defines it (owner said yes, 2026-12-23), if the connectors prove hidden. agy-image needs the owner's go first if it uses paid credits.

Added at handoff, 2026-12-23 (supervisor):
- S4a: this repository is public. A live calendar, mail or drive probe records outcome, count, time and version only: never a title, name, address, body or link. The same holds for logs and board posts.
- S4b: agy-image waits for the owner's go if it uses paid credits; ask through bashy approve request, and finish the rest meanwhile.

## Results (2026-12-24, claude 2.1.355, claude-fc54dc6e)

| Record | Probe | Time | Outcome |
|---|---|---|---|
| claude-calendar | count of events, next 7 days | 6.2 s | unavailable: not registered |
| claude-review | one inline function with a planted defect | 5.4 s | success; through `bashy review` in a small repository it found the defect in 9 s and changed nothing |
| agy-image | not run | - | waits for the owner's go; it may use paid credits |

- claude-calendar: the record is right and the tool was called, but the vendor answered that the calendar connector needs to be connected in the account. The vendor's own connector list says "Connected" all the same. Next: the owner renews that sign-in, then the probe is run again.
- Neither record needed a Go change.
- search-claude stays a script. `bashy search` accepts its answer only when the vendor's raw output counts a real web search, and a tool: record's result does not carry that count. With the record it was refused: "did not use WebSearch". Moving it needs a Go change that keeps this check; dropping the check would let an answer from memory pass as a search result.
- The review door now runs the vendor in the caller's folder. It ran in an empty one, so there was nothing to review.
- Round 2: the claude-review record let `git diff`, `git log` and `git show` write a file with `--output`. That flag is now denied. Live in a throwaway repository, six ways to write a file were denied and none appeared; `git diff --external=true HEAD` still ran. The prompt asks for `--external=true` until every install has the fix for 7d2ee7f00ab5. Probed again: success, 6.1 s.
