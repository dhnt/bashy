# Sprint 937 master execution plan

Reviewed 2026-12-19 against [requirement 852d9374d065](todo/852d9374d065-rod-not-fish-use-any-agent-framework-crewai-first.md).

A fresh assistant follows one page to register a CrewAI crew, hold a short
deputy grant and prove a duty. A second trial with Pydantic AI tests whether
the instructions transfer without a product patch. Bashy coordinates work
between agents. Each framework handles one occupant's turn.

## What inspection changed

Fetched umbrella `437083498`, bashy `2fe63ab8` and yoke `04f623a1`.
The umbrella then pinned bashy `a26b54e0`. The shared yoke checkout lagged
origin by one commit. Recheck pins in isolated clones at dispatch.

1. **Registration exists.** The OpenClaw, Hermes and mini-swe-agent recipes
   in `examples/fleet/tools` cover model routing and private state. See
   [CLI support](agentic-cli-support.md) and [Sprint 918](sprint-918-master-execution-plan.md).
   Reuse the example conventions of site-check and on-call-elf. Leave out
   gateways, persistent services, a new fleet driver and default installation.
   Tool verification is structural. A real registered chat turn proves launch.
2. **Tool exposure needs a negative test.** At bashy head and on the installed
   command, `bashy mcp tools --tools server_info` also lists shell_open,
   shell_exec and shell_close. In `internal/agentos/mcp.go` the tool listing
   appends shell names and stdio registers shell sessions. The catalog adds
   generic execution. `--allow` grants privileged effects. Check what the
   crew can actually invoke, including attempts prompted by tool output.
3. **Deputy authority already exists.** In yoke `pkg/steward/cli_deputy.go`
   the grant names an instance and listed sprints. Epic lookup is unwired.
   In `deputy.go` authority depends on the steward epoch, expiry, revocation,
   holder and target. A dashboard read reveals no scope check. Pair one
   health observation with a scoped journal decision on a disposable sprint.
   Keep the steward live and let the deputy expire. No deputy renewal API
   is assumed. Reports 718b23da and a2ed03dd concern steward startup and
   15cc0c42 concerns assistant takeover. None is a prerequisite for this path.
4. **Reuse the chain contract and default kb ring.** Chain-of-command already
   covers steward duties, HITL covers delegated decisions and agent-identity
   covers callers. Extend only the missing occupancy cases. The defaults
   script reads kb/defaults from the source pin. No installer change.
   [0315eee9df0f](todo/0315eee9df0f-repeat-the-crewai-page-only-seat-trial-with-a-seco.md)
   separates a second assistant vendor from the two required framework trials.

## Prior art and trust boundary

[PyPI metadata](https://pypi.org/pypi/crewai/1.15.54/json) identifies
CrewAI 1.15.54 for Python 3.10 through 3.13. Its [license](https://github.com/crewAIInc/crewAI/blob/main/LICENSE)
is MIT. Use the documented [stdio MCP client](https://docs.crewai.com/en/mcp/stdio)
with local server parameters and the [LLM base_url](https://docs.crewai.com/en/concepts/llms)
for the isolated model door. [Pydantic AI](https://github.com/pydantic/pydantic-ai/blob/main/LICENSE)
is MIT and gives a contrasting typed agent for the transfer trial.
Take the interfaces only. Copy no upstream code. Confirm exact pins at install.

## User path clarified by the owner

One data-only recipe launches one Bash# skill-script containing the fenced
crew. On a plain install, use bashy uv to provision compatible Python and
a private virtual environment under the bashy home. The example, recipe
and kb page must work without mentioning or requiring a container or image.
Leave out a separate installer, remover and launcher. Record the direct
failure and request review before adding any exception.

Measure the page-only trial from task to judge pass, including Python
and dependency setup. Exclude gate infrastructure setup. The registered
turn uses `bashy chat --agent crew --instruction`. In 14 attempts
`delegate` refused the missing subscription check. Keep that check intact
and record the refusal separately from successful turns.

Treat packages and tool output as untrusted. Keep credentials, personal
state, live seats and host sockets outside. Block telemetry and unneeded
egress. Use synthetic data and a fake model endpoint for turns. Never let
a framework decide its own escalation. No deployment, release or paid upgrade.

## Venue ruling, 2026-12-19

For proof only, build and test on a claimed gate lane using the official
`bashy-base:ubuntu24.04` through `bashy oci`. The supervisor approved
direct Podman on that lane for the unstamped launcher failure only.
Use a non-root workload, dropped capabilities, no new privileges,
disposable lane data, no host namespaces or sockets, network only
for setup and offline proof. Record the image digest and cleanup.

The supervisor withdrew the Debian ruling. Existing Debian results
are findings only. First test system or bashy-provisioned Python
reporting glibc on the official base. Record wheel compatibility
and install results against [39989a303898](todo/39989a303898-build-image-opt-python-reports-no-libc-and-pip-ski.md).
If that fails, hold affected proof until the owner decides any stock
image exception. A substitute image cannot establish clean setup
on the official base. The gate lane supplied official bashy-base release
v1.0.0-rc.40 (Ubuntu 24.04.4, glibc 2.39). Bashy-provisioned Python
3.13.16 installed CrewAI from wheels there. No exception was needed.

## Order, evidence and judge

All stories are P2 and serial. Write assertions first. The story cards give
the individual cases. The Codex supervisor reviews every diff against the
spec and raw evidence because package access, authority and instructions
that grant authority all need independent review. No waivers.

| Story | Points | Required result on the claimed gate lane |
| --- | ---: | --- |
| 89f810e91ee8 · g1 | 3 | Discoverable example and tool recipe. Verify registration and catalog, two pongs and two real read-only MCP calls through the registered chat agent, denied calls and isolated state. |
| a048c5675a52 · g2 | 5 | Contract first. Run the chain DAG for a supported CLI and CrewAI. Show grant, live duty, attributed decision, refusal across scope and lifetime boundaries, escalation and independent resolution. Preserve existing caller cases. |
| c80b25f40948 · g3 | 3 | One shipped page. Two clean unattended page-only runs through the same judge. Target ten minutes for CrewAI including setup. Report times, failed commands, guesses and product diff. Keep the second example temporary. |

Run `bashy dag -f shapeware/chain-of-command/dag.md test` from bashy.
If a front door, adapter, bus or principal change is proposed, pause for
scope review. Any approved such change requires agent-identity source,
build and test on the gate lane with every assertion recorded.

## Manager brief and budget

The supervisor is the manager's direct superior. Bring scope, acceptance,
cost, test or judge changes and every human question there first. Record
questions on the thread. Start a four-hour box at dispatch. Hard stop at
eight hours from dispatch. No added spend. The ladder totals 44 minutes.
Allow three times that for serial work, 40 minutes for two contract runs,
28 minutes for trials, claims and pins, and 40 minutes to close. Sprint
931 took 82 minutes for ten points and 38 minutes to close. At the box
return g3 first, then unfinished g2 and dependents. Reserve time to close.

Use private clones or weave workspaces on default branches. Check claims,
fetch and rebase before pushes. No shared edits, broad staging, stash or PR.
Use pathspecs and provenance trailers. Submit commits, candidate pins,
commands, redacted outputs, failures and cleanup on each card. Wait for the
supervisor's recorded verdict before acceptance and integration. Push bashy
before claiming and pushing the umbrella pin. Checkpoint each step.

The end gate runs once from the final bashy checkout on the claimed gate host.

    GOWORK=off go build ./... && GOWORK=off go vet ./internal/agentos && python3 -B examples/test_catalog.py

Use this command for the sprint end gate at that venue. Compare failures
against the starting revision. File unrelated failures separately and
record any unverified result. Stop affected work on new regressions or
unsafe access. Return unfinished work to backlog, release claims, remove
owned scratch state and report elapsed time and evidence on handback.
