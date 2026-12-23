---
id: dee5961b9b00
kind: doc
title: 'bashy account: command doc is stale and the adapter-link test may not test linking'
seq: 5001
status: done
priority: p2
labels:
    - account
    - docs
reporter: claude
created: 2026-12-21T19:04:25.411581Z
assignee: agy-gemini4-carbon
sprint: 953
sprint_id: 7ea804c4-e03b-5c1e-8168-dc98264193b0
sprint_title: 'bashy account: fix the inspection findings, then the registered-command rule for credentials'
points: 1
closed: 2026-12-23T20:46:23.516205Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-23T20:46:03.940746Z
---

MVP scope (triaged 2026-12-23; this part is what to build):

As written. Lowest priority: it leaves first if the budget is short.

## Original scope (background only)

Found by code reading on 2026-12-21.

1. bashy/skills/bashy/commands/account.md (also printed by --help) disagrees with the command: it says remove where the subcommand is rm; it says usage and resources call providers, and they read the cache only since S524.2c; it shows resolve without the required --for; it omits --set and --unset on set. The one-line summary at bashy/internal/agentos/commands.go:648 omits set, rm, restore, resources and schema.

2. Suspected. TestAccountBuiltinAdaptersLinked (bashy/internal/agentos/account_door_test.go:74) checks that schema --json contains cloudbox, llm, digitalocean and aws. Those are reported to be category names that schema prints whether or not the adapters are linked, so the test may pass with none linked. Check by removing the builtin import locally; if it still passes, assert on the registered adapters instead.

Acceptance: the doc matches --help for every subcommand; the link test fails when the builtin adapters are not linked.
