---
id: 70031ecfa9a7
kind: bug
title: 'bashy <agent-tool>: on an error, ask the agent itself to diagnose and fix it'
seq: 4380
status: done
priority: p1
labels:
    - fleet
created: 2026-12-14T13:29:32.98677Z
assignee: codex-gpt6.2-astra
sprint: 865
sprint_id: fe415028-0903-5fe4-85cf-9460aac4d368
sprint_title: Agents fix agent-tool failures; managed tools upgrade themselves
closed: 2026-12-14T14:50:18.291157Z
closed_by: codex-gpt6.2-sol
---

Owner note (2026-12-14): this is the bug. When a bashy <agent-tool> command (bashy codex, bashy claude, ...) hits an error, bashy asks the agent itself to diagnose and fix it; it does not leave the error on the vendor's screen for a person.

Evidence, seen twice: claude pin 2.1.295 vs claude-fable-5-2 (2026-11-23) and codex pin 0.171.0 vs gpt-6.3-astra (2026-12-14, yoke 5c05aadf). Both times the vendor TUI showed 'model not supported', bashy reported nothing, and an agent called in by the owner repaired it by hand: reproduced with both binaries, read the vendor checksum list, wrote a host-local overlay under the bashy config tools directory (cli.managed.version + platform sha256), ran bashy agent verify --live, then re-pinned the yoke baseline and cascaded pins.

Cause: an interactive launch hands the screen to the vendor CLI, so bashy never classifies the error; the bad-model probe exists only in agent verify --live; no error path hands the failure to an agent.

Smallest fix: bashy notices the failed launch or first turn (exit status, known error lines, the existing bad-model probe) and hands the evidence to an agent (a working binding of another tool when the failing tool is the one that cannot start) with the task: find the cause, apply the fix the stack provides, verify, report. The stale-pin case is the first acceptance test. Changing a vendor binary still goes through the approval chain or a standing owner policy.

Related feature: auto learn, a managed tool upgrades itself (todo filed the same day).

Design (owner 2026-12-14, supersedes the sketch above where they differ): docs/sprint-865-master-execution-plan.md. No per-failure detector and no matching of error text; a session that ends badly is handed to an agent.

Trim (owner go, 2026-12-14): the automatic handoff fires only on a failed launch or a non-zero exit. A session that ended with no completed turn prints the `bashy fix --session` line and starts no fixer, so opening and closing a tool costs nothing.
