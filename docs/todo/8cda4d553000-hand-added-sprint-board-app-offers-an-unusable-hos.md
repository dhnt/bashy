---
id: 8cda4d553000
kind: bug
title: Hand-added sprint board app offers an unusable host-owner link
seq: 5026
status: todo
priority: p1
created: 2026-12-22T10:25:40.935593Z
sprint: 955
sprint_id: b143bdd9-fa57-5553-a8a8-3dcdd43059f4
sprint_title: 'Reach any app or tool across outposts, owners and vendors: one reference, one gate, the view where the person is'
---

A hand-added board app entry that requires an authenticated user and has no trusted identity offers a host-owner link that appears unusable. This is a code-reading hypothesis. Confirm the root cause in a sandbox before changing anything.

Compare the hand-added entry with automatic console registration. Check whether owner verification is keyed only to the automatic entry, whether the link resolves under the app entry’s base path and whether a loopback-bound console issues any session. Verify the outcome from the second owned outpost’s browser without human intervention. The entry should offer a working owner route or explain why it is unavailable.

Coordinate with Sprint 952 Needs-you #5018 (9d277f8f27fb) and board return #5017 (da095f204505) on review/needs-you. Reuse the return-path work and isolate the separate entry-registration issue.
