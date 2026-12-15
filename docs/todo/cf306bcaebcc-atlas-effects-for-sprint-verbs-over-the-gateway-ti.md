---
id: cf306bcaebcc
kind: enhancement
title: 'Atlas effects for sprint verbs over the gateway: tick read-only, assign/submit/accept/reject/checkpoint/comment audited writes'
seq: 4148
status: todo
priority: p2
labels:
    - fleet
    - steering
    - vendor-assistants
created: 2026-12-12T04:43:08.542108Z
sprint: 888
sprint_id: e4f4f10b-e6b8-51f1-b25f-8492d6c688c6
sprint_title: Vendor assistant as sprint manager and supervisor
---

G3. The atlas marks only sprint show|board|status read-only (yoke pkg/atlas/atlas.go), so even sprint tick needs an approval when a remote manager calls it through the gateway. Classify by effect; non-delegable atoms unchanged. Design: docs/design-agent-ui-portal.md, section 'Steering contract across the owner's fleet' (owner 2026-12-11: every agent of one owner registers in the bashy fleet, is queryable under the owner's dhnt.io agents view, and is steered through meet/chat rooms, not tty sessions). Tests on the gate host with fake vendor clients; KISS, no new verb where one fits; errors name cause and fix.
