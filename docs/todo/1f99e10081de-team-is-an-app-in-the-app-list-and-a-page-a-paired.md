---
id: 1f99e10081de
kind: bug
title: 'Team is an app: in the app list, and a page a paired phone may open'
seq: 1798146077
status: done
priority: p1
created: 2026-12-26T07:00:12.873344Z
assignee: codex-174a20cf
sprint: 986
sprint_id: 06bc3b84-8545-5435-8793-28b26769735f
sprint_title: 'Steer your agents from Today: chat with supervisors and managers, a steady page, and the same chat on the hosted page'
closed: 2026-12-26T12:02:52.317218Z
closed_by: codex-174a20cf
submitted_by: codex-174a20cf
submitted: 2026-12-26T08:32:27.214951Z
---

Owner, 2026-12-25, with the phone paired: "team not showing the app list and be added to the pair-able list. blocked on phone".

Cause: /team/ is a page with its own routes (webconsole/handler.go) but no panel, so it is in neither /api/apps nor the phone's choices.
Today links to it, a phone taps the link and is refused (audit: pair.scope_denied, panel team). A person cannot even choose it.
The read is refused to a phone too: teamGate wants the owner's own sign-in.

1. Team is a built-in panel like Sprint: tile in the app list with label, icon and tip, on this computer; no second registration.
2. It is in "More choices" of the phone panel. Ticked by default for a code made on Today; in Settings offered, not ticked.
3. On a phone Team is read only: members, what they run, state, limits. Not: add, stop, remove; refused by the server, buttons not shown,
   one line "Add or stop members on your computer".
4. A phone sees only links it may open: header, ••• menu and app list leave out pages outside its pass. If a page is refused anyway,
   the page says in plain words: "This phone may not open Team. Make a new code on your computer and tick Team under More choices.",
   with a link back to Today; no command to type.
5. Phones already paired keep what they were given; nothing widens by itself.
Contract first, red first: app list, both choice lists and defaults, read allowed, each write refused, links filtered, refusal page, old pass.
