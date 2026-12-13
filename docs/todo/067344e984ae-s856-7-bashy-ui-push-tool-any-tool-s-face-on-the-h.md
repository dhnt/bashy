---
id: 067344e984ae
kind: feature
title: 'S856-7 bashy ui push TOOL: any tool''s face on the hub; sprint, meet and shape pushed next to today'
seq: 4326
status: done
priority: p1
created: 2026-12-13T19:03:20.571023Z
assignee: claude-fable5.2-s856
sprint: 856
sprint_id: 08e0a2cc-fccd-5ead-9a11-12ba3721a4b1
sprint_title: 'A face for every bashy tool: generated view per surface, shapeable'
closed: 2026-12-13T19:51:57.739583Z
closed_by: claude-fable5.2-s856
---

Owner 2026-12-13: a minimum UI for people on the hub (dhnt.io, niwota.info, tessaro.sh) besides today: the sprint board, who is in a room, the active shaping stage. They are views to keep open, so the person does not ask the assistant again and again. Build the rod: one mechanism for every tool, the three are its first uses.

bashy ui push TOOL [ARGS] renders the tool's face for the web surface (S856-3) on the outpost and sends it over the existing public route PUT {hub}/api/v1/content/{kind}/{key} (contract: todo e78a4e636b18). Generalize pushToday (bashy/examples/today/runner/engine.bsh): pairing read, digest skip, 429 retry after Retry-After, 403 insufficient_scope explained. Rendered HTML is pushed, so the hub only frames it and a shaped view (S856-5) reaches the hub with no hub change. Default pushed set on the today schedule: today, sprint, meet, shape; any other tool is added the same way. Every tool result's text ends with one link to its hub page, because inline cards are unproven (todo a6bf3dddfb40) and several assistants have none. today links its sprint, meet and shape sections to the three pages. Pages are view-only.

Sprint page: doing and backlog sprints with story titles and brief, done sprints one line each; measure against the 256 KiB body cap and split done sprints into a second key if needed.

Test: against a fake hub, path per tool, digest skip, 429 retry, 403 message; a text client gets text plus the link. Errors name the cause and the next command. Depends on S856-3 and S856-8. Spec: docs/plan-faces-and-promotion-2026-12.md.
