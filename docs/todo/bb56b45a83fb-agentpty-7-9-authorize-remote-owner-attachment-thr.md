---
id: bb56b45a83fb
kind: feature
title: AgentPTY 7/9 — Authorize remote owner attachment through Outpost
seq: 4994
status: todo
labels:
    - agentpty
created: 2026-12-21T18:38:00.499467Z
sprint: 951
sprint_id: 3911abbb-b2b8-5284-a145-21b18c4482db
sprint_title: AgentPTY — Runtime terminal attachment, human intervention and remote browser access
---

Plan in docs/plan-agentpty-runtime-attach.md. Depends on stories 6. Add opt-in remote attachment and --web --remote via the authenticated application relay using HTTPS and WSS. Require signed owner identity and scoped, expiring, revocable authorization per running instance. Keep existing dashboard restrictions. Test wrong origin, forged identity, paired non-owner, stale grants, logout and live revocation. Check no sensitive content is logged. Include the front-door identity judge.
