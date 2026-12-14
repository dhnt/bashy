---
id: f3372a2d8603
kind: feature
title: 'Car gauges and warning lights for the rest: flat tire for a stalled session, odometer, check engine, housekeeping'
seq: 4454
status: todo
priority: p2
created: 2026-12-14T23:16:23.595996Z
sprint: 875
sprint_id: 88412382-c031-5940-b7a6-6012816c2117
sprint_title: 'Steward UI: decide in one click, lease a manager, see a stalled session'
---

Order: last. Repos: yoke (pkg/board, Steward app). Owner 2026-12-14: after the decisions list and the ready-for-test state, the rest is shown as gauges and lights like a car dashboard (fuel, speed, odometer, flat tire), not as more lists. Sprint 874 already gives fuel (quota), speed (agent utilization), revs, temperature, disk and the lights for needs-you, waiting for review, blocked runs and resource alarms. This story adds, each reading a panel and each opening to its detail and its command:
- Flat tire: a session assigned to a sprint with no progress past a threshold (default 10 minutes, one setting) has state stalled, with the age. Progress is the newest of a thread event, a commit in its workspace, or output on its console capture. An unsent steer (text in the input box, no turn started) is its own reason. This one is more than a light: the reserved reviewer of that sprint is woken once per stall with the session id and bashy chat attach ID, and sprint wait --for accepts stalled. Found on Sprint 874, where a stopped manager went unseen for 40 minutes.
- Odometer and trip: stories and sprints closed today and in total, model cost today; per sprint in flight, time spent against the estimate recorded on the card, shown as a needle past the mark when over.
- Check engine: the per-merge gate verdict from its ledger (red, green, last run age), since status posting is off.
- Housekeeping (service due): stale pins from bashy mod drift, unpushed commits, leftover weave workspaces and held or lapsed claims, as one count that opens to the list.
- Trip log: the one report per closed item, kept as a list behind the odometer.
Check first what exists for each (last_progress on the sessions panel, bashy agents health, the merge gate ledger, bashy mod drift --json, weave list, claim list); reuse, no new store.
Acceptance: pkg/board tests with a fake clock and fixture sources: stalled after the threshold, cleared on progress, one wake per stall; a wait test for stalled; a panel test for each of odometer, gate, housekeeping. No real-agent run needed.
Not included (no todo filed; raise again if wanted): drafts opened as documents beside the chat, instruction shortcut buttons, a phone notice.

OWNER RULE 2026-12-14 (portable to the dhnt.io hub later): everything on the dashboard is a gauge. This item is one too: a compact cue (an image or symbol, a value or count, a level) that links to its detail. The detail described above is what the link opens; it is not laid out on the dashboard itself. The gauge is data from the gauge record (story "One gauge record"); the Steward app only draws it.
