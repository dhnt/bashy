---
id: ff2e925fe415
kind: task
title: Bring the two held outpost changes into the release candidate
seq: 5185
status: done
priority: p0
reporter: claude-44adbcd5
created: 2026-12-24T07:59:28.985134Z
assignee: codex-gpt6.3-astra
sprint: 973
sprint_id: 39a22065-566c-57f2-982d-14076b4e11e6
sprint_title: 'Release train: bashy v1.0.0-rc.60, outpost and hosted plane, after Sprints 965, 971 and 972 close'
closed: 2026-12-24T23:20:59.81817Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-24T23:20:06.018162Z
---

Prepare the reviewed Outpost candidate with current module pins. Keep the candidate and evidence private until the supervisor gives the freeze signal. Verify the short suite and the same-owner connection regression. Publish only in the authorized release sequence.

Freeze check, 2026-12-24. The short suite passed 62 packages. TestSSHHandlerShellGreets exceeded its two-second limit. On both the previous revision and the candidate, all 20 warm runs alone and all 20 alongside a full build passed. All six cold starts produced valid greetings after 4.82 to 6.83 seconds. A fresh executable with the same home took 5.215 seconds. The test needs a longer first-start allowance. A test-only change to poll for up to 15 seconds on every platform is held for the next candidate.
