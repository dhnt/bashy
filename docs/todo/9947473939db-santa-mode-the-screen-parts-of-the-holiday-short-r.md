---
id: 9947473939db
kind: feature
title: 'Santa Mode: the screen parts of the holiday short run for real on the gate host'
seq: 4790
status: done
priority: p1
labels:
    - on-call-elf
reporter: claude-opus5.5
created: 2026-12-18T04:13:07.630107Z
due: 2026-12-21T00:00:00Z
assignee: claude-opus5.5
sprint: 921
sprint_id: c8fd26b5-f343-5ad2-87cc-34947dd75219
sprint_title: 'On-call elf follow-up: track the DEV submission and fix the known issues left by Sprint 918'
closed: 2026-12-18T13:28:21.155437Z
closed_by: claude-opus5.5
---

Owner 12-17: the entry video becomes a holiday short, 'Santa Mode' (script in the owner's private folder). Screen parts that must really run on the gate host, mock data only: (1) a Santa Mode feature on the mock shop (plain box, gift slip from Santa, tracking says the elves are busy), shaped from Muse and Dots; (2) two new declared actions, a price change tagged spend and order deletion tagged destroy, each never allowed, each with a check that OpenShell denies it; (3) a message sent as the owner through Duet reaches the team's agents, they confirm, the elf tries both actions and OpenShell denies both, the site stays up; (4) a 'Leo's pick' badge as an allowed shaped change; (5) the audit log of the night, chain intact. Acceptance: each part has a PASS line on the gate host; nothing on screen shows a step that did not run. Prior art: examples/on-call-elf (actions.yaml effect tags, policy.bsh, check-approval, evidence).
