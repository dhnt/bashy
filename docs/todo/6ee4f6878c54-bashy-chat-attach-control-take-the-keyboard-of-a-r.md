---
id: 6ee4f6878c54
kind: feature
title: 'bashy chat attach --control: take the keyboard of a running session'
seq: 4992
status: done
priority: p1
labels:
    - agentpty
created: 2026-12-21T18:37:59.988283Z
assignee: muse-wonder
sprint: 951
sprint_id: 3911abbb-b2b8-5284-a145-21b18c4482db
sprint_title: AgentPTY — Runtime terminal attachment, human intervention and remote browser access
depends:
    - 43eec872b99f
points: 5
closed: 2026-12-24T00:48:06.974481Z
closed_by: muse-wonder
submitted_by: muse-wonder
submitted: 2026-12-23T21:27:08.296005Z
---

MVP scope (triaged 2026-12-23; this part is what to build):

`bashy chat attach ID --control`: take the keyboard of a live session from another local terminal. Without the flag, attach behaves exactly as today.
- On entry, show the program's current screen. Simplest route first: have the program redraw itself. Add a terminal emulator only if a test proves that is not enough, and ask the planner first.
- All keys pass through, including Escape, arrows and Ctrl-C. One documented key sequence detaches. The caller's terminal is restored on every way out: detach, session exit, error, signal.
- It needs a person at a real terminal; an agent session or a pipe is refused, with `chat steer` as the fix. It approves nothing by itself.
- State the size mismatch if the two terminals differ; the session keeps its size.
Tests with fixtures, never a live session: edit and save a file in vi through attach; use an interactive shell; detach and re-attach to the same process; session exit while attached.
Windows: shared code compiles and its unit tests pass. If live control is not proven there, refuse it with a clear message and file one backlog todo.
Cut: the new `bashy sessions`, `bashy attach` and `bashy session start` verbs, --web.

## Original scope (background only)

Plan in docs/plan-agentpty-runtime-attach.md. Depends on stories 3, 4. Provide bashy sessions, attach with watch and control, structured output and session start for managed programs. Preserve existing chat, weave and DKS commands. Test vi and an interactive shell, safe detach, instance replacement and graceful capability fallback. Run the agent-identity judge for front-door changes.
