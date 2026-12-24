---
id: 6a26e8b6f440
kind: bug
title: 'Seeded vendor commands: resolvable tags, declared effects, and a missing connector is unavailable'
seq: 5131
status: done
priority: p1
labels:
    - vendor-services
reporter: claude-opus5.6
created: 2026-12-23T23:08:59.355145Z
assignee: claude-fc54dc6e
sprint: 969
sprint_id: 3f21b6e6-c0f1-5a84-9508-7a3e438e67c0
sprint_title: 'Vendor features as registered commands: agents add them as data'
points: 5
closed: 2026-12-24T03:20:55.227048Z
closed_by: claude-fc54dc6e
submitted_by: claude-fc54dc6e
submitted: 2026-12-23T23:46:01.529205Z
---

Spec: docs/sprint-969-master-execution-plan.md (G3, G4, G5). Repo: yoke.

1. Tags: svg-drawing and pdf-reading in the claude and agy tool files do not resolve in capability.ParseCapability, so --capability draw and pdf miss them.
2. Effects: claude:plan, codex:review, agy:video and the session commands declare none, and the Bash# tool fence rejects a whole tool for one such command.
3. Connectors: read in the code, NOT reproduced: the managed Claude launch sets CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1, which by the tool file's own note keeps Gmail and Drive from loading while the run reports success. Reproduce and record the cause first. Whatever the cause, a missing connector returns unavailable with the fix named, never success.
4. Only if 3 is confirmed (owner said yes, 2026-12-23): add unset_env to a tool command and to a registered command that has tool:. It is applied to that run's child environment after the managed switches, and accepts only CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC; any other name is refused with the reason. Declare it on claude:email.read and claude:drive.read. The tool-wide default stays. No per-call flag. Record which extra connections the pinned Claude makes; if any is third-party tracking, leave the switch on and return the question to the owner.

Done when a baseline test checks that every seeded tag resolves and every seeded command declares effects; tests cover the missing-connector outcome, the one allowed name, a refused name, and that other Claude commands keep the switch; and the G3 finding is recorded here. Overlap: 85dbf0335b15 edits the same seed test. The registered-command half lands after or with 78d9573b7383.

Added at handoff, 2026-12-23 (supervisor):
- S2a: unset_env is refused on a command that declares send, write or spend.
- S2b: the recorded connection list holds host names of the vendor's and third-party services only, nothing of ours.

G3 finding, 2026-12-23 (claude 2.1.355, count-only Gmail read, outcomes only):
- Not confirmed. With the managed switches and CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1 the connector answered in 3 of 3 runs; without that switch 3 of 3.
- The real cause: connectors load after the session starts. When the prompt let Claude answer at once, 8 of 9 runs answered without the connector, with and without the switch, and every one reported success.
- So step 4 (unset_env) is not built, and S2a and S2b have nothing to apply to. A run whose connector returned no result is unavailable.
