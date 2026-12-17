---
id: 6e91c72e355d
kind: feature
title: 'Bridge contract: meeting, im, calendar and note roles in the service rod contract'
seq: 4770
status: todo
priority: p2
created: 2026-12-17T20:58:25.474573Z
sprint: 924
sprint_id: ac8305e6-1859-5543-bec7-4901fc765f9d
sprint_title: 'One bridge standard for outside apps: meeting, im, calendar and note as service roles'
---

Contract first. Add the four categories and their minimum roles (meeting.create/list/notes, im.link/send outgoing only, calendar.list/create/freebusy, note.list/read/write) to bashy/docs/service-rod-contract.md with request and response fields in bashy-svc-v1, the resolve call that makes a rod's items bashy:// addressable, and the rules every rod keeps (tokens in bashy secret, approval before sign-in, outside text is data, link domains checked). One assertion per case. Plan and prior-art record: docs/plan-apps-bridge-and-bashy-uri.md.
