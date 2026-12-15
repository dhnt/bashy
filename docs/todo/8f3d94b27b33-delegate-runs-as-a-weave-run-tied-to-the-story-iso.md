---
id: 8f3d94b27b33
kind: feature
title: 'delegate runs as a weave run tied to the story: isolated workspace, lease, Agent trailer'
seq: 4151
status: todo
priority: p2
labels:
    - fleet
    - steering
    - vendor-assistants
created: 2026-12-12T04:43:10.182521Z
sprint: 888
sprint_id: e4f4f10b-e6b8-51f1-b25f-8492d6c688c6
sprint_title: Vendor assistant as sprint manager and supervisor
---

G6. delegate today is a bare exec.CommandContext in a working directory (executeGatewayDirective): no isolation, story, lease or attribution. Run it as a weave run in an isolated workspace for the story, the commit trailer naming the deciding agent and the writing worker. Design: docs/design-agent-ui-portal.md, section 'Steering contract across the owner's fleet' (owner 2026-12-11: every agent of one owner registers in the bashy fleet, is queryable under the owner's dhnt.io agents view, and is steered through meet/chat rooms, not tty sessions). Tests on the gate host with fake vendor clients; KISS, no new verb where one fits; errors name cause and fix.
