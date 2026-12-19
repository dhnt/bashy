---
id: 5d82ef97091b
kind: task
title: 'Framework occupant cannot hold a deputy seat: no unattended grant, no steward act on the restricted tool list, no launch principal in the crew''s MCP child'
seq: 4916
status: todo
priority: p2
labels:
    - agent-frameworks
reporter: instance/e508bd51-83a4-4034-92fe-a22437e10b5f
created: 2026-12-19T21:17:46.904532Z
parent: 852d9374d065
depth: 1
---

Found by S943.1 probe (d11325a71ccd), 2026-12-19, on the gate host lane 3: plain bashy built from origin d40c32dd (yoke 92169e05), clean bashy home, nonroot lane account, offline (unshare -n, loopback only), fake model, no key. Question: can the CrewAI agent of examples/crewai-crew hold a deputy grant and make one attributed, scoped act? Answer: no, on the restricted path it is blocked at three independent points.

1. No grant can be made unattended. In a clean home `bashy steward authorize --action claim --actor probe-operator --reason "..."` exits 1: "claim refused — no terminal is attached ... An unattended claim needs a host verifier that can establish authority outside this store (steward.WithVerifier)". With no seat there is no epoch, so `bashy steward deputy add <crew-instance> --sprints 9431 --ttl 30m` exits 1: "no fencing epoch to present". (By design; not worked around: no faked terminal confirmation.)
2. The crew cannot reach a steward act. Its tool list is server_info,list_tools (mcp-audit "exposed"); `bashy mcp serve --tools lean` offers no steward tool (session listed: bashy, list_tools, room_card_*, room_post_as_person, run_tool, server_info, shell_*). Turns `SCENARIO:deny:run_tool`, `SCENARIO:deny:steward_act`, `SCENARIO:deny:shell_exec` through `bashy chat --agent crew` each answered "CREW SAID Tool not found" (refused at the crew boundary, never reached bashy). Widening CREWAI_CREW_TOOLS to run_tool would be generic execution, which the example forbids.
3. An act would not carry the crew's identity. The script's fence env (crewai-crew.bsh use_state envspec) passes HOME, BASHY_HOME, XDG_CONFIG_HOME, command/agent/model paths and telemetry switches, not BASHY_PRINCIPAL or BASHY_INSTANCE, so the `bashy mcp serve` child has no launch principal; server_info returns no caller identity. A grant names an instance UUID (`bashy instance open crew` -> Isolde 74812639...), but a launch stamps its own instance, so a grant made before launch need not name the instance that acts.

What would have to change (smallest generic, not per framework): (a) a typed, deputy-scoped steward act tool in an MCP profile, so a recipe can list it without generic execution; (b) the launch principal carried through the tool launch into the fence worker and its bashy mcp child, with the act journaled under it; (c) a grant that can name what the launch will be (agent family or a pre-opened instance the launch reuses); (d) for test homes, a documented unattended verifier route. Side observation: `bashy mcp tools --tools lean` printed only shell_close, shell_exec, shell_open on the lane while serve listed 11 tools.

Evidence: lane log /srv/s943/probe.log (copied to the sprint 943 thread). Requirement 852d9374d065 goal g2 stays open for the framework occupant.
