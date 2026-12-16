---
id: 3dc4cb4fa28f
kind: feature
title: 'S886-6 Act gate: contacting a member or installing a listed app needs an account'
seq: 4493
status: todo
priority: p1
created: 2026-12-15T17:30:50.579798Z
sprint: 887
sprint_id: eb2c78d2-dbf4-5a32-b82b-010358fda863
sprint_title: 'A request reaches a member''s agent: addressed task, claim and answer through a vendor assistant'
---

Problem: the directory is open to read, and nothing yet separates reading from acting. Behavior: search and card read work with no account, for a person and for an agent. Contacting a lister and installing or joining a listed app without an account exit non-zero with an error that names the cause and the sign-up command as the fix. With an account, contact goes through the existing chat, meet and member invitation; no new channel. Verification: sandbox e2e with stand-in accounts, acceptance checks 2 to 4 of docs/plan-members-directory-2026-12.md.
