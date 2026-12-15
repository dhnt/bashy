---
id: ab5c4190072b
kind: bug
title: 'fleet pool: first release in a fresh home times out and leaves a dead session recorded as leased'
seq: 4463
status: done
priority: p2
labels:
    - fleet
reporter: claude-fable5.2
created: 2026-12-15T05:07:48.222516Z
closed: 2026-12-15T05:24:11.82073Z
---

Found 2026-12-14 on the dev box with installed bashy fc709f7 (lease fix yoke 6c4ae162), isolated BASHY_HOME, fake tool:model binding.

Observed twice, both on the first lease in a new home: bashy sprint end fails with 'recycling sprint seat: waiting for pool-ID to exit' after the 8s deadline in poolBackend.Stop (yoke pkg/resources/agent_pool.go). The session does exit shortly after. Later releases in the same home take about 1s, and an interrupt sent by hand exits in about 1s.

Likely cause (inferred, not traced): the adapter cache is cold in a new home and the session's exit path waits on an adapter build; the newest adapter built at that moment was 'resource'. Classified environment-triggered, with a product gap: 8s is too short for a cold first exit.

Consequence: Release returns before removing the session, so state.json keeps a dead session marked leased. Reconcile keeps every leased session without probing it, so the vendor stays at its max and new leases are refused ('no L4 capacity ... holders: pool-ID') until state.json is cleared by hand. Wanted: reconcile drops a leased session whose holder process is gone, and Stop tolerates a slow first exit.
