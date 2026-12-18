---
id: ce2267b8ed08
kind: refactor
title: Fold the three bashy:// files-URI parsers into one
seq: 4797
status: todo
priority: p3
created: 2026-12-18T17:41:11.726515Z
sprint: 927
sprint_id: 68038630-a90f-52ea-b8a9-7458faad2d13
sprint_title: 'Apps bridge follow-up: bashy:// links from outside bashy (desktop handler, https twin, one files parser)'
---

broker/files.go, sharedfiles/member.go and cligw/offer_files.go each parse bashy://HOST/files-NAME/PATH by hand. Sprint 923 leaves them as they are and pins them with one shared table of cases (plan docs/plan-apps-bridge-and-bashy-uri.md, rule 4). After 923: one parser, sharedfiles.ParseTarget being the strictest, with the shared table as the regression test.
