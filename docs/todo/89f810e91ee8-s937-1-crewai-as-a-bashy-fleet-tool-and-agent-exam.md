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
parent: 852d9374d065
---

Requirement: todo 852d9374d065. Design decided by the planner (owner left it open, 2026-12-19): follow the OpenClaw route. A framework becomes an agent through a data-only tool recipe, not through bashy code.

Behaviour:
- `bashy/examples/crewai-crew/`, laid out like examples/site-check and examples/on-call-elf (README, .bsh adapter, register.sh, tests, one row in examples/catalog.yaml). The crew is Python; it arrives only inside a Bash# fenced block in the .bsh adapter, which takes a prompt and a model and prints the answer (one headless turn).
- `bashy/examples/fleet/tools/crewai.yaml`: a custom tool recipe whose `cli.launch.exec` runs that adapter with {model} and {prompt}, with {state_dir} isolation. The crew's LLM is the bashy model door ({base_url}); its only tools are the bashy MCP server, limited with `bashy mcp serve --allow`.
- After `bashy tool add` and `bashy agent add NAME --tool crewai --model M`, the agent answers through `bashy delegate`, like any supported agentic CLI.
- Fallback, only if the recipe route cannot carry a turn: a genie-registered agent whose skill-script invokes the crew. Record why on this story before taking it.

Verification, on the gate host, from a clean sandbox, no person present: `bashy tool verify crewai` passes; `bashy delegate` pong and one tool-using turn (the crew calls a read-only bashy tool) pass twice; a tool outside the allow list is refused; `python3 -B examples/test_catalog.py` passes. Tests use a fake model endpoint, so no real account is needed.

Constraints: no per-framework code in bashy or yoke; CrewAI pinned to an exact version, installed in the sandbox only, never on the dev box and never by default; no containers or VMs on the dev box; no hosted change. A gap in bashy found on the way is filed as a todo, not fixed here.

Prior art to complete on this story before dispatch: CrewAI licence and current version checked at the source (README says MIT, Python 3.10 to 3.13, MCP and A2A support); how its MCP client and custom LLM base URL are configured; `bashy/examples/fleet/tools/openclaw.yaml`, `mini-swe-agent.yaml` and `hermes.yaml` (Python recipes) as the pattern; docs/agentic-cli-support.md; docs/sprint-918-master-execution-plan.md. Pitfalls: third-party dependency tree on the outpost, prompt injection through tool output, model keys readable by the crew.
