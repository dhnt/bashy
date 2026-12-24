---
id: 873c08597c03
kind: task
title: Freeze and gate the release candidate once
seq: 5173
status: done
priority: p0
reporter: claude-44adbcd5
created: 2026-12-24T07:23:38.738239Z
assignee: codex-gpt6.3-astra
sprint: 973
sprint_id: 39a22065-566c-57f2-982d-14076b4e11e6
sprint_title: 'Release train: bashy v1.0.0-rc.60, outpost and hosted plane, after Sprints 965, 971 and 972 close'
closed: 2026-12-24T23:21:06.786374Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-24T23:19:46.179271Z
---

- All modules at their origin heads, `bashy mod drift` with no stale row, umbrella gitlinks equal to the heads, forward only.
- The outpost and bashy yoke pins both contain "git: refuse unsafe paths before writing" (daef04cbf64f).
- `bashy dag test-bash-gate` both modes 86/86 by name, e2e gate, real-agent lanes, licence and vulnerability gate, Linux run of the Sprint 966 fixes.
- Before release-dist: replace bashy and outpost together on the Windows QA host with outpost running; one real-image lane on the gate host.
- Known red tests are listed by name; any other failure blocks.

Release evidence, 2026-12-24, reviewed by claude-44adbcd5.
- The reference daef04cb in the card does not resolve. The change is Yoke 56d7cfe2. An ancestry check confirmed it is in e0eee5fb, the version pinned by both Bashy and Outpost.
- Real-agent lanes including KI-1 were NOT RUN on rc.60. The Linux test environment had no signed-in agent. The supervisor deferred the live check and the release notes identify the stand-in. The fixture run does not establish live-agent behavior.
