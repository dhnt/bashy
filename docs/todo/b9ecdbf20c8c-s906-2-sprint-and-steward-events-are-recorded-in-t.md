---
id: b9ecdbf20c8c
kind: story
title: S906.2 Sprint and steward events are recorded in the OTel stores with the seats' tool and model; the card's tokens line and the flow numbers read from them
seq: 4654
status: todo
priority: p1
labels:
    - otel
reporter: claude-fable5.2
created: 2026-12-16T06:28:53.250997Z
sprint: 906
sprint_id: 0e989360-6ff3-5b06-bcc2-017bbbdedc4c
sprint_title: 'Telemetry carries the steward''s numbers: the query backend answers, tokens and sprint events are recorded'
---

Events: dispatch, claim, submit, review start, review verdict, accept, merge, sprint end; stall flagged and stall acted on; question or blocker and its answer; lease taken and released. Each carries sprint, story, and the tool and model in the conductor, worker and reviewer seats. Emit from the existing sprint verbs where the board line is written, so one event has one source. Follow the published OTel conventions for CI/CD and generative AI where a name exists. Then: the sprint card's tokens line is filled from the store, and one query returns per story the wait for review and dispatch to merged (the definitions are on story 5fb03ac38bfc). No new store. Prior art and naming: record on this card what convention was followed.
