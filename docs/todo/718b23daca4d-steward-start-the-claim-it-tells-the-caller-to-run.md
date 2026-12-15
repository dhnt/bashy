---
id: 718b23daca4d
kind: bug
title: 'steward start: the claim it tells the caller to run seats the CALLER, then the supervisor for --agent fails its inbox pass forever and burns about two cores'
seq: 4490
status: todo
priority: p0
labels:
    - steward
reporter: claude-fable5.2
created: 2026-12-15T17:01:59.003591Z
---

Seen 2026-12-15 on the dev box, build a82f945. steward start --agent codex-gpt6.3-astra on a vacant seat prints two commands (authorize, claim). Run as printed from another agent's session, the grant's grantee and the seat holder become that session's agent. start then says 'reusing the seat you already hold' and runs the codex supervisor. Every loop logs: 'director inbox pass failed: steward session names codex-gpt6.3-astra, but epoch 7 is held by claude-fable5.2'. The supervisor process used 160 to 214 percent CPU for 19 minutes and wrote 45,000 log lines; with a 12-core host the pool reported 'limited by available CPU' and refused a lease. The same message with other names is in the log from epoch 6, so it has happened before. Workaround used: steward stop --force --release, then authorize and claim with BASHY_AGENT set to the steward's agent, then start; the failure is gone. Not root-caused further. Expected: start refuses a holder that is not --agent before launching, or the printed commands name the grantee; and a failing pass backs off. Separate observation after the fix: the supervisor still peaks near 160 percent in bursts (a 3 second sample shows JSON decoding and directory reads), settling near 45 percent; worth a measurement. Also the session log gets one llmbudget warning about every 2.5 seconds.
