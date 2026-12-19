---
id: 89f810e91ee8
kind: story
title: 'S937.1 CrewAI as a bashy fleet tool and agent: examples/crewai-crew and a tool recipe, with bashy tools as the only toolset'
seq: 4898
status: done
priority: p2
labels:
    - examples
reporter: operator
created: 2026-12-19T16:24:39.061508Z
assignee: pool-gxey2fwpayjlaz6w
sprint: 937
sprint_id: e22b5c84-fc78-5eea-b89a-176736b08a69
sprint_title: 'CrewAI as a seat-holding agent: any agent framework usable from bashy in minutes (rod, not fish)'
points: 3
closed: 2026-12-19T20:23:21.760527Z
closed_by: pool-gxey2fwpayjlaz6w
submitted_by: pool-gxey2fwpayjlaz6w
submitted: 2026-12-19T19:25:42.901998Z
parent: 852d9374d065
---

Requirement 852d9374d065 · g1 · first. See docs/sprint-937-master-execution-plan.md for prior art, boundaries and review.

One discoverable examples/crewai-crew command with README, registration, catalog entry and tests. One examples/fleet/tools/crewai.yaml recipe. A registered agent carries a headless prompt and model through bashy chat --agent (route approved by the supervisor 2026-12-19: bashy delegate fails closed for non-subscription tools, 'no subscription login check for crewai'; delegate --dry-run resolution and the actual refusal are findings only; route gap filed as 6a136ad1; no simulated subscription auth, no yoke change) with private binding state. CrewAI 1.15.54 stays optional, inside the Bash# fence of one skill-script, set up by bashy uv (Python 3.13, CrewAI needs 3.10-3.13) in a private venv under the bashy home; no image or container on the product path (owner, 2026-12-19). Proven on plain bashy in a clean bashy home on the claimed gate host. Only bashy MCP tools. No product changes.

Proof from clean state with a fake model behind the model door. Run bashy tool verify crewai and python3 -B examples/test_catalog.py. Twice each, show chat --agent pong and a read-only invocation with the actual MCP exchange and result. Show rejection of a forbidden call including generic execution and shell access at the crew boundary. Option-looking prompt input stays literal at the registered prompt boundary. No real account, ambient keys or external telemetry. --allow grants effects and --tools alone leaves shell tools visible. Setup keeps existing registrations (no forced replacement); the offline check leaves the caller's registry and bashy home unchanged. Keyless endpoints only. Audit holds tool names and outcomes, not arguments. Selftest needs an actual successful result and at least one exposed tool. Submit the diff and redacted evidence for supervisor review.

Delivered: bashy e0c03ac2 (examples/crewai-crew, examples/fleet/tools/crewai.yaml), supervisor codex-048a683b APPROVE 2026-12-19; dag check 28/0 offline on the gate host (unshare -n, uid 10001).
