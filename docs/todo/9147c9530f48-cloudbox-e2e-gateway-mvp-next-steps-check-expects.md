---
id: 9147c9530f48
kind: bug
title: cloudbox e2e gateway-mvp next_steps check expects 'account' first; since 2026-12-08 next_steps leads with a 'today' row and a kb-less today next step
seq: 4642
status: ready
priority: p1
labels:
    - e2e
    - cloudbox
created: 2026-12-16T04:40:25.188828Z
prepared_by: claude-fable5.2
prepared: 2026-12-16T12:31:58.876659Z
prepared_digest: sha256:9413473fb24c8e7311e272eba6a313f25763852cc579532aff72444e08d1c13f
---

Found by Sprint 899 gateway-mvp run 2026-12-16T04:30:58Z-04:39:27Z (harness 0f760fa2 = 6d0afb32 + fixes for 0329dc30 and 3c1881cc; products bashy 735d0ad1, outpost 2ae60520, yoke 7902bfe5). Result: 124 PASS / 2 FAIL / 0 BLOCKED / 0 SKIP. 'gateway host and desktop tools' now PASSES. Failing check: script/e2e_fleet/gateway_mvp.py:339-340 requires steps['have'][0]['step'] == 'account' and (steps['next'] is None or steps['next']['kb']). Observed: have[0] = {step: today, status: ok}, have[1] = account; next = {step: today, why: 'Start with what needs your attention.', how: ['Call today.'], kb: '', url: 'https://dhnt.io/'}; later []. Cause: product change ad783b21 (2026-12-08, 'Serve today from the caller's outpost on the gateway and signed-in roots') made next_steps lead with today (hub/internal/handlers/gateway_mcp_next_steps.go:386 and :409). It is in v0.18.104 and v0.18.106 (live); the candidate does not change next_steps vs v0.18.106. The check was last edited 2026-12-01 (53739f09), and since 12-09 it was masked by 0329dc30 and 3c1881cc. Second FAIL is the harness wrapper (e2e_multisat.py:3168). Classification: test defect (stale expectation). Proposed fix forward, test only: expect have[0].step == 'today' and an 'account' row present, and accept next with a kb OR a url (the today step points at dhnt.io), keeping 'later' in steps. Evidence: gate host /root/s899-e2e/gateway-mvp-fix-20261216T0430Z.tgz (sha256 f7f05c0c...), gateway-mvp-fix.log, gateway-mvp-fix.evidence.json.
