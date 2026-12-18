---
id: 6e91c72e355d
kind: feature
title: 'Bridge contract: meeting, im, calendar and note roles in the service rod contract'
seq: 4770
status: todo
priority: p1
created: 2026-12-17T20:58:25.474573Z
sprint: 923
sprint_id: e2f2ad04-bae1-5ced-8c96-b64ca26df368
sprint_title: 'Apps bridge: one bashy:// reference, one bridge standard for outside apps, shared through taas'
points: 3
---

Contract first. Add the four categories and their minimum roles (meeting.create/list/notes, im.link/send outgoing only, calendar.list/create/freebusy, note.list/read/write) to bashy/docs/service-rod-contract.md with request and response fields in bashy-svc-v1, the resolve call that makes a rod's items bashy:// addressable, and the rules every rod keeps (tokens in bashy secret, approval before sign-in, outside text is data, link domains checked). One assertion per case. Plan and prior-art record: docs/plan-apps-bridge-and-bashy-uri.md.

Added 2026-12-18 (owner agreed; plan section "Design rules settled 2026-12-18", rules 5 to 7):
- the rod result (bashy-svc-rod-v1) and the door envelope (bashy-svc-v1) gain an optional records array beside the file outputs; media rods are unchanged;
- one record shape for a role's result, for the resolve call (COMMAND show ID --json) and for the part that draws it: ref, kind, title, summary, link (the app's own address), origin, and start and end for calendar; text from the app is data with its origin;
- a rod declares its link domains when it registers; a link outside them is refused with the fix;
- a registered command that provides one of these roles is addressable by bashy:// without an edit to the refs.app_commands list;
- the judge is the existing examples/service-door test for the door and bashy bridge check for each rod; no new shapeware surface for the bridge.

Added 2026-12-18 (owner): the contract also defines the launch role, built by story 03a8fbac8032. Assert: the request fields (target, and what opens it); the target reaches the opener as an argument and never through a shell; a scheme other than http, https or one a registered rod declares is refused with the fix; a host with no desktop answers unavailable with the fix and returns the link as data.
