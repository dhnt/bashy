---
id: f300f9ac48ee
kind: task
title: Signed releases and guarded pulls from a published upstream
seq: 4110
status: done
priority: p0
created: 2026-12-11T19:15:42.680596Z
assignee: codex-shape
sprint: 842
sprint_id: 748b4fe4-c444-5f07-9950-06571759f838
sprint_title: 'Published apps: a developer''s app is the upstream for many owners'
closed: 2026-12-19T15:52:35.30931Z
closed_by: codex-shape
submitted_by: codex-shape
submitted: 2026-12-19T15:42:31.495871Z
---

R10 item 4. Depends on Sprint 840 G4 (pull from upstream). Publisher signs releases with the card key; a copy refuses a release whose signature fails; a pull that widens declared effects waits for the user's go; option to run an unknown publisher's app in the existing sandbox. Acceptance: tests for bad signature refused, effect-widening pull held, same-effect pull applied behind the scenes. Spec: docs/plan-shapeware-facets-surfaces-runtime.md R10.

Amended 2026-12-11 (owner review): the shared data pack is signed and hosted on a third-party service the developer owns (git host, cloud storage or CDN), never on the developer's outpost or the dhnt hub. Copies fetch it from there and check the signature. A copy accepts releases under a rotated key only after the key change appears in the directory (R10 item 7).

Amended 2026-12-15 (owner): the developer is assumed to have the knowledge of a computer science student: a terminal, git and a git host account, one programming language, an assistant they already use. No release engineering, key management, hosting or packaging experience is assumed. The workflow stays general for anyone who wants to be a developer; this sets the knowledge level only, and nothing is coded for students. For this story: bashy creates and keeps the signing key from the card key and signs on publish, with no key handling by the developer; the default host for the signed data pack is the git host the developer already has, with cloud storage and a CDN as options; every refusal names the next command.

Amended 2026-12-15, later (owner): the student and startup use case requires a GitHub account. GitHub is the default host here, not any git host; the host stays a setting so the workflow is general.

Execution order (2026-12-19). Second delivery. Reuse 840 PullUpstream and directory signing. GitHub is the default configurable developer host. Prove two independent copies retain local records on signed updates. Hold wider effects before activation, refuse tampering and unconfirmed rotation, preserve working state on failure.

Integration finding. FetchShapedSnapshot handles the owner MCP route only. Route signed listings through the same directory verifier used at install, including active enrollment checks on each pull. Exercise altered release, substituted key and valid signed update. Preserve the base effect cap in shape/verify.
