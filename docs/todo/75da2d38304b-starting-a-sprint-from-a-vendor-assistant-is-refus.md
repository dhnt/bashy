---
id: 75da2d38304b
kind: bug
title: Starting a sprint from a vendor assistant is refused by the gateway cap (foreman needs exec, spend)
seq: 4754
status: done
priority: p1
labels:
    - workflow
reporter: claude-fable5.2
created: 2026-12-17T16:48:58.161194Z
assignee: codex-gpt6-sol
sprint: 916
closed: 2026-12-17T21:45:31.162133Z
closed_by: claude-fable5.2-s917
submitted_by: codex-gpt6-sol
submitted: 2026-12-17T20:21:15.198073Z
---

Found by Sprint 916 R1, 2026-12-17, from dots in the browser, row SM5. 'bashy sprint start 916 --owner NAME --instruction TEXT' through the gateway's run_tool on the dev box answered: 'sprint start: sprint #916 manager instruction was not delivered: start managed session sprint-916-manager: exit status 126: bashy: foreman: refused by the gateway cap (allowed: net,pure,read,write): foreman (exec,net,spend) needs exec,spend, which this cap does not allow. To run it, call run_tool with name "foreman" and the same arguments from the gateway, where it goes through the gate and the owner can approve it, or ask the caller to widen the cap.' The fix named is not one the person can run from the assistant: the nested call is made by sprint start, not by the caller. Wanted: sprint start from the assistant raises one approval for the person and then starts, or the refusal names a command that works from the assistant. 'sprint take' and 'sprint move' worked. Record: docs/sprint-916-remote-steering-record.md.
