---
id: 0d54d0051ea6
kind: feature
title: AgentPTY 6/9 — Reuse xterm.js for browser watch, steering and takeover
seq: 4993
status: done
priority: p1
labels:
    - agentpty
created: 2026-12-21T18:38:00.244116Z
assignee: codex-174a20cf
sprint: 986
sprint_id: 06bc3b84-8545-5435-8793-28b26769735f
sprint_title: 'Steer your agents from Today: chat with supervisors and managers, a steady page, and the same chat on the hosted page'
closed: 2026-12-26T11:30:37.965081Z
closed_by: codex-174a20cf
submitted_by: codex-174a20cf
submitted: 2026-12-26T11:26:33.809891Z
---

Owner, 2026-12-26, in the closing test of Today: "also add the term.js/term attachment so human would using the tui to steer and watch the output real time."

Rules
1. Today: next to a running agent a "Terminal" button. It shows that session's real screen, live, in xterm.js, in the chat pane with a switch Chat | Terminal; the divider and the show-only-one-side buttons work as before. Same process: opening, reloading or closing never starts, stops, restarts or resizes the session.
2. It opens as watching: keys do nothing. "Take the keyboard" makes every key go to the session (Esc, Ctrl-C, arrows, full-screen programs); a clear line says you hold it; "Give it back" or closing the tab returns it. One holder at a time; if another terminal has it, say who, no silent theft.
3. Messages from the chat while the keyboard is held follow the rule agentpty has already; none is lost or typed into the middle of what the person writes.
4. The picture uses the session's own columns and rows and fits by font size or scrolling. First view replays the recent capture, then follows. A finished session says so and leaves its last screen.
5. Agents with no capture or no keyboard control: the button is off with the reason in plain words. Windows: watching works, keyboard says not yet available, as `chat attach --control` does.

Security
6. Only the owner, signed in on this computer. Phones, other machines and the hosted page: no button, and the server refuses both the stream and the keys. Same origin and host checks and sign-in as /term/ws, checked before the upgrade and before any capture byte is read. Signing out or losing the grant closes open sockets.
7. The session is chosen by its session key and start time; the browser never sends a path, socket name or pid. A replaced session never gets the keys of the old one.
8. Screen output is untrusted: no clipboard writes (OSC 52), no title change, no automatic opening of links, nothing put in the page as HTML.
9. Audit who took and gave back the keyboard and when; never the keys or the screen.
10. Bounds: a slow or hidden tab never slows the session; limits on viewers and buffered bytes.

Prior art, all in the tree, to be reused and not copied: pkg/webconsole/artifact/term.js and vendor/xterm.js (one component for the Terminal page and this), pkg/webterm wire format, agentpty.DialKeyboard and AttachControlTo in pkg/chat/cmd_interact.go (capture replay, follow, keyboard lease). Split the shared part out of AttachControlTo; no second follow loop.
Contract first, red first: stream equals the capture, full-screen program, keys reach the same process, watch sends nothing, two viewers and one keyboard, reload, session end, replaced session, signed out, phone, wrong origin, OSC 52, agent-identity judge.

## Original scope (background only)
Backlog from Sprint 951 on 2026-12-23. Plan in docs/plan-agentpty-runtime-attach.md. Build one terminal component for desktop and mobile, connect it to the existing instance, and add local attach --web. Keep existing console routes compatible. Verify full-screen vi, keyboard input, interrupt, geometry, two viewers, refresh and reconnect in watch mode without spawning a second process. Mobile keyboard and `attach --web` are NOT part of this story now.
