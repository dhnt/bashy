---
id: 89f810e91ee8
kind: story
title: 'S937.1 CrewAI as a bashy fleet tool and agent: examples/crewai-crew and a tool recipe, with bashy tools as the only toolset'
seq: 4898
status: todo
priority: p2
labels:
    - examples
reporter: operator
created: 2026-12-19T16:24:39.061508Z
sprint: 937
sprint_id: e22b5c84-fc78-5eea-b89a-176736b08a69
sprint_title: 'CrewAI as a seat-holding agent: any agent framework usable from bashy in minutes (rod, not fish)'
points: 3
parent: 852d9374d065
---

Requirement 852d9374d065 · g1 · first. See docs/sprint-937-master-execution-plan.md for prior art, boundaries and review.

One discoverable examples/crewai-crew command with README, registration, catalog entry and tests. One examples/fleet/tools/crewai.yaml recipe. A registered agent carries a headless prompt and model through delegate with private binding state. CrewAI 1.15.54 stays optional, inside a Bash# fence in a gate sandbox. Only bashy MCP tools. No product changes. If launch cannot carry a turn, record the failing case before requesting a change of route.

Proof from clean state with a fake model behind the model door. Run bashy tool verify crewai and python3 -B examples/test_catalog.py. Twice each, show delegate pong and a read-only invocation with the actual MCP exchange and result. Show rejection of a forbidden call including generic execution and shell access at the crew boundary. No real account, ambient keys or external telemetry. --allow grants effects and --tools alone leaves shell tools visible. Submit the diff and redacted evidence for supervisor review.
