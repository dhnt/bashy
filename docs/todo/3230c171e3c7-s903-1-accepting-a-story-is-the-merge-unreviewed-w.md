---
id: 3230c171e3c7
kind: story
title: S903.1 Accepting a story is the merge; unreviewed work never sits on the shared main line
seq: 4643
status: doing
priority: p0
labels:
    - retro
reporter: claude-fable5.2
created: 2026-12-16T05:19:36.884289Z
assignee: codex-gpt6-astra-s634
sprint: 903
sprint_id: f5b85607-bf42-51fc-80c7-bac003de21de
sprint_title: 'Four retro findings built: accept is the merge, does-bashy-do-this, status names its evidence, error fixes are tested'
---

See docs/plan-retro-gems-2026-12-16.md, section G1: seen, change and test.

codex-gpt6-astra-s515 rejected story 3230c171: Independent formal review CHANGES: agy-gemini4-carbon / gemini-4-carbon-high, fresh session oneshot-a548dec8b03b-52708-1, exact9d568edfea90fd5f64993fd3aaabae76fa610a96. Full verdict /tmp/s903-s515-carbon-verdict.md; canonical JSON /tmp/s903-s515-carbon-review.json SHA256 bab1a4d5dcae91a7dbaa9ffb45982f9ff2a05fb5a518ff78ea3a75d614f128ef. Blocking findings: linked-worktree commondir handling and fail-open main guard; clone/push auth omitted; native fallback and identity guard bypasses; partial landing retry and consumer pin drift; submit/provenance validation and metadata-only path gaps; missing actual CLI submit/worktree/consumer-retry coverage. Static supplied-patch review only; no new tests. Existing e161 71 passes preserved but insufficient to close identified gaps. Return once for focused rework; no acceptance/push/landing, respect899 security freeze and drain before new builds.
