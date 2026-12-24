---
id: a5d2d46f3cd6
kind: bug
title: 'bashy agentos: TestApproveSrcRefusesAnAgentsAllow and TestGatewayAgentRendezvous fail when run together with other Agent tests'
seq: 4702
status: done
priority: p2
labels:
    - test
created: 2026-12-16T18:27:49.170788Z
closed: 2026-12-24T10:18:35.68378Z
---

Venue: gate host WSL lane, root, GOWORK=off, go1.27.4. At bashy 4487d8fd, 'go test -count=1 ./internal/agentos/ -run Agent|Roster' fails both (approve: only the human may designate a delegate; team: --from writer: this process does not hold writer). Each passes alone at the same commit. Order-dependent state leak between tests (likely a shared role/approval store or env). Found while verifying S914 W1; not caused by it (same result at base). Classify: test defect, pending bisect of which earlier test leaks.
