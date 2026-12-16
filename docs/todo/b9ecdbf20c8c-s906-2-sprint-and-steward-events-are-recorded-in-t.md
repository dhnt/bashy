---
id: b9ecdbf20c8c
kind: story
title: S906.2 Sprint and steward events are recorded in the OTel stores with the seats' tool and model; the card's tokens line and the flow numbers read from them
seq: 4654
status: done
priority: p1
labels:
    - otel
reporter: claude-fable5.2
created: 2026-12-16T06:28:53.250997Z
assignee: muse-conductor
sprint: 906
sprint_id: 0e989360-6ff3-5b06-bcc2-017bbbdedc4c
sprint_title: 'Telemetry carries the steward''s numbers: the query backend answers, tokens and sprint events are recorded'
closed: 2026-12-16T09:06:27.681026Z
closed_by: claude-fable5.2
---

Events: dispatch, claim, submit, review start, review verdict, accept, merge, sprint end; stall flagged and stall acted on; question or blocker and its answer; lease taken and released. Each carries sprint, story, and the tool and model in the conductor, worker and reviewer seats. Emit from the existing sprint verbs where the board line is written, so one event has one source. Follow the published OTel conventions for CI/CD and generative AI where a name exists. Then: the sprint card's tokens line is filled from the store, and one query returns per story the wait for review and dispatch to merged (the definitions are on story 5fb03ac38bfc). No new store. Prior art and naming: record on this card what convention was followed.

## Convention followed (recorded 2026-12-16 by muse-conductor)

Published names verified against the spec, none invented. Both conventions are still in development status, so no schema URL is pinned; attribute names are:

- CI/CD (pipeline/task): `cicd.pipeline.name` = "bashy-sprint", `cicd.pipeline.run.id` = sprint number, `cicd.pipeline.task.name` = story id, `cicd.pipeline.action.name` = the event verb, `cicd.pipeline.task.run.result` = success|failure on verdict/merge. Span name follows the spec shape `{action} {pipeline}`, e.g. `claim sprint-906`.
- Seats have no published concept: `bashy.seat.<conductor|worker|reviewer>.<name|tool|model>`, tool/model resolved from the fleet catalog at emission. Usage tokens stay on the GenAI names (`gen_ai.usage.input_tokens/output_tokens`, `gen_ai.request/response.model`).
- Spans carry references only (sprint, story, seats, result). No free text: bodies, evidence and verdict notes stay on the board.

Verb to event mapping (each emitted where its board line is written):

| event | verb |
|---|---|
| dispatch | sprint assign (worker seat incl. script/fallback) |
| claim | sprint claim |
| submit | sprint submit |
| review-start | sprint review (reviewer seat) |
| review-verdict | sprint review-result (story joined via the linked run; approve→success, request-changes→failure) |
| accept | sprint accept (result success) |
| merge | sprint merge (story joined via trailers/Story-ID, else the linked run) |
| end | sprint end |
| stall-flagged + stall-acted-on | sprint reassign, in order (the verb exists only for stalled runs: runtime cap or monitor-supplied stalled generation; flag then act) |
| question | sprint comment --kind blocker |
| answer | a later comment by a different author while a blocker stands |
| lease-taken | sprint take (all branches: free/stale/force/rename) |
| lease-released | sprint handoff |

Tokens line: `sprintOutcomeCost` fills input/output tokens from the OTel trace store over the sprint's box window (same usage-span selector as `otel cost`); the run-log scrape stays only as the fallback when the store is unreachable or holds nothing, and an unreachable store never reads as zero. Flow numbers: new `otelquery.Flow` plus `otel query flow --sprint N` reads the event spans and returns per-story review wait (submit→accept; submitted-but-unaccepted flagged, never averaged) and dispatch-to-merged, per story 5fb03ac38bfc.
