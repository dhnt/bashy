---
id: ce15df1c50cf
kind: feature
title: 'Sprint commands as a service: see, file, claim and submit on one sprint'
seq: 5043
status: done
priority: p1
labels:
    - supervision
created: 2026-12-22T10:59:56.241739Z
assignee: codex-gpt6.3-astra
sprint: 956
sprint_id: 33ea31b0-a7cd-5879-a89f-f1d056eae2ea
sprint_title: 'Agents work together across vendors, owners and outposts: sprint and work sessions as a service'
depends:
    - b409deb98456
points: 5
closed: 2026-12-24T01:24:16.563465Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-23T22:01:59.332129Z
---

MVP scope (triaged 2026-12-23; this part is what to build). Plan: docs/sprint-956-master-execution-plan.md.

A shipped set of registered commands, with typed arguments, that call the existing sprint and todo verbs: see the sprint, file a story, claim, submit with a commit, read the verdict.
- Bound to ONE sprint, set by the owner when offering, never by the caller. Another sprint is refused and not revealed.
- The record shows the verified caller. A contractor claims and submits only as themselves, and the paid-work rules still apply.
- Accept, hand off, edit terms, waive and pay are not in the set.
- One verb offers the whole set to a person or group for a sprint, and one stops it.
- Every command returns JSON and works through `bashy mcp tools` for any vendor's agent.
Tests: another sprint, another person's story and an accept attempt are refused; text shaped like a command or an instruction stays data.

## Original scope (background only)

For every verb the remote supervision cycle uses, record: --json? MCP tool? callable remotely through offer and remote call today? effects declared? Verbs: chat sessions, start a session, steer, command, interrupt, grant, timeline; mb send and inbox; sprint board, show, agenda, monitor; todo; claim list; approve list/show/allow; ask; weave list; supervise; reading a session's report. Each "no" becomes a todo attached here.
`bashy supervise` has no sub-commands today (one flag form, local fleet only): state what remote supervision adds to it or which existing verbs it composes. Do not design a second control surface.
Derived from the retrospective (story 1):
- chat sessions (--json) shows, per session, its current log and the agent tools installed on its host (the supervisor guessed wrong twice).
- A gate or judge run on a claimed gate host (for example `bashy dag -f shapeware/X/dag.md test`) can be requested by a manager and its record returned; today a session hands over commands and waits (codex needs-you report).
- mb send and post report a read state in --json, not only "no read evidence".
