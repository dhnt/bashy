---
id: e0a54167c65d
kind: feature
title: Opening a bashy:// reference goes through the owner's gate and offer and is metered
seq: 4775
status: todo
priority: p2
created: 2026-12-17T20:58:28.230198Z
depends:
    - bc41aabac29a
points: 5
---

Backlog from Sprints 955 and 956 on 2026-12-23. Opening another owner's link; the workflow uses offers instead.

## Original scope (background only)

A reference is an address, never a grant. An open by another person passes the owner's gate and offer (audience, limit, expiry) and is counted in the usage ledger; an unshared reference is refused with the fix and raises an approval for its owner. Contract assertions first. Verify: a second fake person opens a reference; one ledger row; the unshared case is refused. Plan and prior-art record: docs/plan-apps-bridge-and-bashy-uri.md.

Added 2026-12-18 (plan corrections): the contract assertions for this story are written by story b45997110dda into bashy/shapeware/ref-uri. Touches the front door: include the agent-identity judge, and the outpost member-access judge (outpost/shapeware/member-access).

Triage 2026-12-18: the story with the most risk (the gate, the offer, the ledger, two judges). Start it as soon as bc41aabac29a lands; do not leave it for the end.
