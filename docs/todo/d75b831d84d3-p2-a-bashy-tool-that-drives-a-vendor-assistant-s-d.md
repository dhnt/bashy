---
id: d75b831d84d3
kind: feature
title: P2 A bashy tool that drives a vendor assistant's desktop app, so its rows can be verified with no person typing
seq: 4761
status: todo
priority: p2
labels:
    - assistant
created: 2026-12-17T16:58:23.463624Z
sprint: 922
sprint_id: a94c5e84-642e-5d4a-8dc5-9a95c51f4f41
sprint_title: 'Vendor assistant performance tuning: response time and tokens through the assistant door'
---

Owner 12-17, during the Sprint 916 verification. The vendor's desktop app on the dev box shows the same dots conversation as the browser and the phone, but an agent could not try the rows there: bashy browser live mode reaches a browser through its extension, not a desktop app, and macOS refused UI scripting from the terminal ('osascript is not allowed assistive access'). So the desktop column in docs/sprint-916-remote-steering-record.md is 'waiting for the owner'. Wanted: a bashy verb that sends one request to a named desktop app's conversation and reads the answer back as data, on macOS and Windows, so a verification row needs no person. The consent stays with the person: the operating system's accessibility grant is given once by the person, through an approval that says what it allows, and scoped to the one app where the system permits. Prior art to record before building (owner rule): the accessibility APIs (macOS AX, Windows UI Automation), existing open-source drivers and their licences, vendor desktop apps' own automation or deep-link support, each vendor's terms on automated use (the connect catalog already marks one assistant guide-only for this reason), and the security pitfalls of a terminal holding accessibility access to every app. Smallest first step: read-only, one app, one platform. This is in Sprint 922 as the owner asked; it is a verification tool more than a performance item.
