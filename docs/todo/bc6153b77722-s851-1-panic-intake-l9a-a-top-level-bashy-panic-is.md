---
id: bc6153b77722
kind: task
title: 'S851.1 panic intake (L9a): a top-level bashy panic is captured through feedback.Capture before it re-panics'
seq: 4212
status: done
priority: p1
labels:
    - feedback
created: 2026-12-13T03:21:35.89487Z
assignee: claude-opus5.5-s851
sprint: 851
sprint_id: 7c9d3e8c-05e6-5e20-9ed2-5a53494e7f3c
sprint_title: 'Self-repair loop: bashy fixes itself from runtime evidence (L9 + L6)'
closed: 2026-12-14T07:35:15.72448Z
closed_by: claude-opus5.5-s851
---

Problem: the front-door recover() in bashy/internal/agentos/agentos.go (ExecHandlerFunc around dispatchWithContext) re-panics a non-frontDoorExit value without recording it, so crashes never reach issue.File (design-autonomous-feedback-loop.md L9).
Change: before panic(v), call yoke feedback.Capture with class panic: redacted stack signature (top frames, no paths under a home directory), bashy version, verb. Exit behaviour is unchanged.
Acceptance: unit test forces a panic in a front-door verb -> exactly one outbox record of class panic; a second identical panic dedupes by signature (issue.File repeat count 2); exit status and stderr unchanged versus before. Regression: existing agentos tests green.
Survey: docs/survey-self-improving-bashy.md.

Plan (2026-12-13): story 1 (intake) of docs/sprint-851-master-execution-plan.md, together with 239197ab.
