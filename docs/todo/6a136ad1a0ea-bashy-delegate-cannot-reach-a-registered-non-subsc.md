---
id: 6a136ad1a0ea
kind: task
title: 'bashy delegate cannot reach a registered non-subscription fleet agent (local or api model): fails closed with ''no subscription login check'''
seq: 575
status: todo
priority: p3
created: 2026-12-19T19:10:27.427673Z
---

Found in Sprint 937 S937.1 (supervisor-approved route A: prove through bashy chat --agent instead). Repro on the gate lane, fresh bashy home: bashy tool add examples/fleet/tools/crewai.yaml; bashy model add crew-fake --provider openai-compat --kind local --base-url http://127.0.0.1:18937/v1 --upstream fake-crew; bashy agent add crew --tool crewai --model crew-fake; bashy delegate crew 'Reply with pong.' -> 'Error: delegate: no subscription login check for crewai'. bashy delegate crew --dry-run resolves correctly (crewai-crew --model fake-crew -- PROMPT) and bashy chat --agent crew --instruction carries the same turn. Cause: yoke pkg/chat/delegate_guard.go delegateAuth requires a declared cli.launch.auth subscription probe for every non-first-party tool (delegate is subscription-only by design). Gap: a person's own framework agent bound to a local model is reachable by chat but not delegate; the error does not name chat --agent as the route. Decide: either delegate admits kind=local/api bindings under an explicit policy, or the error names 'bashy chat --agent NAME --instruction' as the fix. Do not satisfy it with a stand-in auth probe.
