---
id: 1266476efda6
kind: feature
title: 'Apps console and Meet: let the operator name further host names'
seq: 5252
status: todo
priority: p2
labels:
    - app
    - meet
created: 2026-12-24T20:47:16.605533Z
---

The console and Meet answer to localhost, IP addresses, the computer's own name and the --bind name. An operator who opens them under an own DNS or VPN name has no setting for it.

Wanted for the next version: a setting that lists further names, as a flag and in the config, shown with --json; the refusal text names it.
Done when: a listed name opens the console and Meet, any other name is still refused, and only the operator can change the list, never a request.
Existing part: Names in yoke pkg/webconsole Options and pkg/meet MountOptions; only the setting is missing.
