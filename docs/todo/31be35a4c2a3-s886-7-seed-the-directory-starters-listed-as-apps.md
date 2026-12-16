---
id: 31be35a4c2a3
kind: task
title: 'S886-7 Seed the directory: starters listed as apps, two kb pages, a first group of listers'
seq: 4494
status: todo
priority: p1
created: 2026-12-15T17:30:51.203677Z
sprint: 887
sprint_id: eb2c78d2-dbf4-5a32-b82b-010358fda863
sprint_title: 'A request reaches a member''s agent: addressed task, claim and answer through a vendor assistant'
---

Problem: a directory with no listers is empty to a searcher. Behavior: shipped starters are listed as app records from dhnt; kb pages 'list yourself as a shaper' and 'find a shaper' ship in defaults as agent-directed runbooks. Verification: search by need with automated stand-in people and app cards in the existing sandbox runner; both kb pages run end to end by an agent with no person present. Listed app source and signed-release policy remain unchanged; signed releases f300f9ac48ee are owned by 842. Scope correction MB19339/MB19345: no real lister, pilot searcher, owner group choice or human approval is needed for automated acceptance. Any optional subjective real-group use after deploy belongs only to pending UAT 18161a859d46 on #901 and never gates this story, sprint closure or deploy. Use automation for every substitutable check.
