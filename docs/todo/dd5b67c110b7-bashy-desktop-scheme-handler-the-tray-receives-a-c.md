---
id: dd5b67c110b7
kind: feature
title: 'bashy:// desktop scheme handler: the tray receives a clicked link on macOS, Windows and Linux'
seq: 4799
status: todo
priority: p2
labels:
    - release
created: 2026-12-18T17:44:21.780851Z
sprint: 927
sprint_id: 68038630-a90f-52ea-b8a9-7458faad2d13
sprint_title: 'Apps bridge follow-up: bashy:// links from outside bashy (desktop handler, https twin, one files parser)'
---

Follow-up of Sprint 923 (owner, 2026-12-18). The system hands a clicked bashy:// link to bashy. Receiver: bashy/examples/tray, the optional desktop helper, which already has code for each system and installs its own autostart. Linux: a desktop entry for the scheme. Windows: a per-user registry key. Both written by a launch register verb, no admin rights. macOS: verify at the source first; from background knowledge the system reads schemes only from an app bundle and delivers the link as a system event, not as an argument, so the tray is packaged as a minimal app bundle. A link that arrives this way shows the record and the person confirms before anything starts (plan docs/plan-apps-bridge-and-bashy-uri.md, rule 6). The URI is parsed by ParseLocator only and never placed into a command. Test on real desktop hosts; only the Linux half can run in a sandbox.
