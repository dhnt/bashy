---
id: 852d9374d065
kind: feature
title: 'Rod, not fish: use any agent framework (CrewAI first) from bashy in minutes, via a seat contract, a kb page and an example'
seq: 4897
status: todo
priority: p2
labels:
    - examples
    - kb
    - steward
reporter: operator
created: 2026-12-19T15:53:52.045101Z
---

Goal (owner, 2026-12-19): a bashy user can bring any agent framework (CrewAI, LangGraph, AG2, Google ADK, Pydantic AI and the like) into bashy without friction. Their favourite AI tool finds a kb page or an example, needs little probing, and has the framework working inside bashy within minutes. bashy provides the mechanism; it does not ship or maintain an adapter per framework.

Deliverables, smallest first:
1. Seat contract. A CONTRACT.md with a judge that states what an occupant of a steward or deputy seat must do, whatever it is built with: acquire the seat under an authorization, keep it alive, run its duties through bashy verbs (CLI or the bashy MCP server), record decisions, escalate through the approval chain. One assertion per case. Anything that passes the judge is supported.
2. CrewAI example in examples/. A crew wrapped in a Bash# fenced block, with the bashy MCP server as its only toolset, holding a deputy seat scoped to one duty (resource health is the candidate). Registered as a command so it is discoverable.
3. kb page. "Use an agent framework from bashy": how to wrap one, register it, give it bashy's tools over MCP and seat it; written so another vendor's agent can follow it as is. The CrewAI example is its worked case.

Acceptance: from a clean bashy install, an agent given only the kb page gets the CrewAI example seated and passing the seat judge in minutes, with no person typing a command. A second framework is then added by following the kb page alone, with no change to bashy code.

Constraints agreed in discussion:
- A contract, not adapters: no per-framework code in bashy.
- The framework is an optional registered tool, never a default dependency; third-party packages arrive only inside a Bash# fenced block.
- The occupant starts as a deputy with a narrow scope and runs in the sandbox tier, because its dependency tree is a supply-chain surface on the outpost.
- bashy owns the workflow between agents (dag, loom, sprint); the framework owns the loop inside one occupant.
- A Go framework (Google ADK for Go, Eino) is the better fit if a default occupant is ever wanted; not part of this item.

Prior art recorded so far:
- Inside bashy: `bashy commands add` (tool registry), the bashy MCP server, `bashy steward authorize|claim|deputy` (the seat), shapeware CONTRACT.md judges, bashy/docs/why-bashy.md (the CrewAI / LangGraph row).
- Outside: CrewAI (MIT, Python 3.10 to 3.13; README lists MCP and A2A support; isolation and multi-machine execution not stated). Alternatives named above; licences to be checked at the source when each is added.
- Pitfalls: a privileged seat held by third-party code; prompt injection through tool output; framework release churn.
- Still owed before dispatch: read the existing seat and fleet-steering contracts for what the seat contract can reuse, and the open seat defects (for example todo 718b23da, a2ed03dd) that an example would hit.
