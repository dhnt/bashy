---
id: cdf7dbd45dfa
kind: chore
title: 'Finish the coreutils ca2f5597 pin cascade: yoke, ycode, outpost, bashsharp; bash dag-only commit'
seq: 4727
status: todo
priority: p2
created: 2026-12-17T07:54:33.242718Z
sprint: 918
sprint_id: 5e2e8d3f-0f7b-571d-8d8d-2797ad0400e5
sprint_title: 'On-call elf: an OpenClaw steward in NVIDIA OpenShell, steered from Duet and Dots (examples/on-call-elf)'
---

bashy pins coreutils ca2f5597 (the two empty-symbolic-link conformance fixes). Still on older coreutils commits: yoke, ycode, outpost (12c8c3a2) and bashsharp's two pins (c0650daf). The bash repository's main is one documentation-only commit ahead of the commit bashy pins (dag target test-posix-profile-d). Do the cascade in producer order, then bashy's eight modules and the source pin record, then the workspace gitlinks; 'bashy mod drift' clean is the check. The final certification candidate must be cut after this, since the licensed gate compares bashy's pins with the workspace gitlinks.
