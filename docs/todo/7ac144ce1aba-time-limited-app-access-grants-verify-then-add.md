---
id: 7ac144ce1aba
kind: task
title: Time-limited app access grants (verify, then add)
seq: 4111
status: done
priority: p1
created: 2026-12-11T19:15:43.863495Z
assignee: codex-shape
sprint: 842
sprint_id: 748b4fe4-c444-5f07-9950-06571759f838
sprint_title: 'Published apps: a developer''s app is the upstream for many owners'
closed: 2026-12-19T15:52:46.052562Z
closed_by: codex-shape
submitted_by: codex-shape
submitted: 2026-12-19T15:46:28.098906Z
---

R10 item 5. Profile write grants carry an expiry; app audience grants show none at source. Verify on current heads; if missing, add an expiry to app access grants matched by alias or email so a developer can sell time-based access off-platform. Acceptance: expired grant denies, renewal restores, no payment code. Close as verification if it already holds. Spec: docs/plan-shapeware-facets-surfaces-runtime.md R10.

Amended 2026-12-15 (owner): the developer is assumed to have the knowledge of a computer science student: a terminal, git and a git host account, one programming language, an assistant they already use. No release engineering, key management, hosting or packaging experience is assumed. The workflow stays general for anyone who wants to be a developer; this sets the knowledge level only, and nothing is coded for students. For this story: one verb grants and renews access by alias with a plain duration (for example 30d); its help carries one worked example.

Execution order (2026-12-19). Third delivery. Verify access separately from edit, shape and approval. Reuse existing grants and consent. Exercise alias, consented email, expiry boundary and renewal. Preserve existing permanent grants and local records. Public downloads cannot enforce paid access.

Access boundary. Extend the existing share add HOST/APP and host-share authorization path. The appserver shaping scopes govern edit, shape and approve separately. Use the owner-scoped alias contract from 887 story 985817fd3f26 with a stand-in for the hosted service. Ensure old servers cannot silently create permanent access from a timed request.
