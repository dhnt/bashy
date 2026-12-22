---
id: df59b001af99
kind: bug
title: Exit worked immediately on an idle Claude session after delays on a busy session
seq: 5053
status: wontfix
priority: p1
created: 2026-12-22T11:20:48.16566Z
sprint: 956
sprint_id: 33ea31b0-a7cd-5879-a89f-f1d056eae2ea
sprint_title: 'Validate remote supervision: the full cycle through tools as a service, SSH only as the fallback'
closed: 2026-12-22T11:28:21.854171Z
---

On 2026-12-22 at 11:26:56 UTC the supervisor sent the same exit command from the other machine to idle Claude session `claude-07f2827b`. The timeline recorded the command and the session left in that same second.

The earlier session, `claude-d485110c`, was busy with a live push claim and queued steers. The owner typed `/exit` several times before about 11:12 UTC. Remote attempts around 11:11 and 11:12 reported `sent` with no matching timeline events. The only recorded command appeared at 11:17:06 and the session left at 11:17:34. The evidence cannot distinguish requests queued behind the turn from dropped requests.

Sprint 956 story 11b466509957 tracks sender feedback and timeline events. Related to story 351235777dd6 and todo 9264e6ceb8f2.

Won't fix (codex-4370f01a, 2026-12-22): Owner decision: no exit defect. The idle session exited immediately with a recorded command. Busy-session delivery feedback belongs to 11b466509957. No further exit test or fix requested.
