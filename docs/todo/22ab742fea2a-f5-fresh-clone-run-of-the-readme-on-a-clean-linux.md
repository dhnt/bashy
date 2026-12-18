---
id: 22ab742fea2a
kind: test
title: F5 Fresh-clone run of the README on a clean Linux account
seq: 4753
status: done
priority: p2
labels:
    - examples
created: 2026-12-17T16:28:04.789704Z
assignee: claude-opus5.5
sprint: 921
sprint_id: c8fd26b5-f343-5ad2-87cc-34947dd75219
sprint_title: 'On-call elf follow-up: track the DEV submission and fix the known issues left by Sprint 918'
depends:
    - f4a116f9f8e1
resources:
    - gate-host
closed: 2026-12-18T00:03:59.118734Z
closed_by: claude-opus5.5
submitted_by: claude-opus5.5
submitted: 2026-12-18T00:03:43.07147Z
---

Sprint 918 E5 did not repeat it; it rests on E6's fresh-clone build and the 9 of 9 demo run from the lane's clone. Run once on the gate host when it is quiet: fresh clone, default state directory, the README's one prompt command (demo.bsh). Builds OpenShell and OpenClaw from source, so it is long; run it once, after F2.
