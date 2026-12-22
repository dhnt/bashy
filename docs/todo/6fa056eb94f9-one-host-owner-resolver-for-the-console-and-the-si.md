---
id: 6fa056eb94f9
kind: bug
title: One host-owner resolver for the console and the site MCP
seq: 3978
status: todo
priority: p2
labels:
    - security
    - console
created: 2026-12-10T15:17:26.614194Z
sprint: 955
sprint_id: b143bdd9-fa57-5553-a8a8-3dcdd43059f4
sprint_title: 'Reach any app or tool across outposts, owners and vendors: one reference, one gate, the view where the person is'
---

Review of Sprint 824 S11 (5ec8b72f/follow-up): the console decides the host owner from admin_users, else oauth2_email (yoke pkg/webconsole/host_auth.go loadOutpostTrust), and ignores cloudbox.owner_email; the site MCP uses admin_users, else the paired owner (cloudbox.owner_email, else oauth2_email; bashy internal/agentos/mcp_outpost.go). On a re-paired host with a stale oauth2_email the console's cloud-owner bridge and the site MCP name different owners. Put one resolver in yoke (coopauth or webconsole) and use it from both; tests for admin_users, an empty owner_email with oauth2_email set, and a foreign signing key.
