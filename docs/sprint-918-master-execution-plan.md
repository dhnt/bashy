# Sprint 918: On-call elf

An entry for the DEV "OpenClaw Challenge: Round 2" (entries close 2026-12-23,
11:59 PM PST), main track *Workshop Wonders* and the NVIDIA OpenShell award.
All code lives in `bashy/examples/on-call-elf/`, started inside the contest
window. bashy and its existing OpenClaw wiring are pre-existing work and are
disclosed as such in the entry.

## Goal

A person asks their own assistant (Duet or Dots) how their site is doing. An
OpenClaw steward, running inside an NVIDIA OpenShell sandbox on the person's
machine, does the work with bashy tools and answers in a dhnt.io meet room.
Checks run. A restart is previewed and waits for the person. Delete, deploy,
spend, credential reads and any other network destination are blocked. The
OpenShell policy is generated from bashy's effect tags, so one declaration
drives two layers of enforcement. Saying "also watch the shop site" shapes
the app: the watch list changes, the policy is regenerated and takes effect.

## Non-goals

- No change to the hosted plane, and no hosted deploy.
- No Telegram or other messenger channel.
- No new bashy product feature. A gap found on the way is filed as a todo.
- No release is cut for this sprint; the example runs from a checkout.

## Prior art (owner rule 2026-12-16)

Inside bashy:

- `bashy/examples/fleet/tools/openclaw.yaml`: OpenClaw as a fleet tool,
  verified with `bashy delegate`.
- `bashy/examples/fleet/services/openclaw-gateway.yaml`, `bashy/builds/openclaw/`:
  the gateway as a service, and a signed build.
- `bashy/examples/site-check/`: the passive site review the steward runs.
- Effect tags (`yoke/pkg/atlas`), `bashy mcp serve --allow`, `bashy gateway
  plan|run`, `bashy approve`, the audit log, `bashy meet`, `bashy shape`,
  `bashy oci`.
- Nothing for OpenShell.

Outside:

- OpenClaw (MIT): skills (`SKILL.md`), heartbeat and persona files, an MCP
  client, an exec tool with approvals, pluggable sandbox backends.
- NVIDIA OpenShell (Apache-2.0, a CNCF sandbox project): Landlock and seccomp
  inside a container or micro VM; a YAML policy per binary and endpoint with
  REST, MCP and JSON-RPC rules; a propose, approve, hot-reload loop;
  credential placeholders; inference routed outside the sandbox. Needs Linux
  6.2 or later and Docker 28 or Podman 5.
- NVIDIA NemoClaw: the reference stack that runs OpenClaw inside OpenShell.
- Common practice: deny by default, least privilege per tool, approval bound
  to the exact action shown, an append-only audit trail.

Known security pitfalls of this kind of feature:

- A sandbox that isolates the machine but does not govern what the agent does
  inside its allowed space.
- An approval given by the same agent that asked for it.
- Secrets or model keys readable from inside the sandbox.
- A policy kept by hand that drifts from what the tools really do.
- An allowed binary used as a proxy to reach a destination that is not allowed.

Taken: OpenShell and OpenClaw as they ship, through their documented
commands and configuration; the idea of running OpenClaw inside the sandbox.
No third-party code is copied. Deliberately not taken: a messenger channel,
OpenShell's automatic approval mode, the Kubernetes and micro-VM drivers.

## Stories

| # | Story | Closes when |
|---|---|---|
| E1 | Spike on the Linux gate host: OpenShell on the podman that `bashy oci` supplies; OpenClaw and the bashy binary inside the sandbox; a denied `POST` approved and retried; the steward seated in a meet room; the approval path from a vendor assistant; the model route | Each of the five facts is recorded as works, works with a named fallback, or blocked |
| E2 | The example: steward definition, OpenClaw skill, policy generator, runtime recipes, mock site, catalog row | The end-to-end check passes twice from a clean sandbox; the catalog test passes |
| E3 | The person's side: a meet room reached from Duet and Dots; the approval shown to the person | A fake vendor-assistant client completes ask, answer, approval and retry with no person present |
| E4 | Shaping: "also watch SITE" changes the watch list, regenerates the policy and passes the checks | `bashy shape wish` on the example verifies and takes effect in a running sandbox |
| E5 | The entry: README, demo recording, the DEV post draft with every template section | The owner has the draft and the recording to review |
| E6 | One front door: a pinned starter `bashy/examples/dag/openshell/dag.md` builds OpenShell from source; the existing `dag/openclaw/dag.md` builds OpenClaw; `on-call-elf/dag.md` builds both, starts the runtime on `bashy oci` and brings the demo up and down | From a fresh `dhnt/bashy` clone on a clean account, the up target completes and the end-to-end check passes |
| E7 | One prompt, any assistant: a Bash# skill-script that runs the demo, and one short prompt for a person's assistant | The unchanged prompt brings the elf up in codex, claude, agy, muse, opencode and openclaw, with a per-tool result |

"bashy is all you need" holds for the entry: a person checks out
`dhnt/bashy`, points their assistant at it, and the whole system comes up.
No prebuilt third-party binary or image is on the path a judge follows.

Order: E1, then E6 and E2 together, then E7. E3 and E4 follow E2 and are cut
in that order if time runs out; each has a stated fallback (drive the room, or make the change,
from the CLI, and say so in the post).

## Acceptance

The end-to-end check in `bashy/examples/on-call-elf/` passes on the Linux
gate host with no person present:

1. the site check succeeds;
2. a restart is denied with `policy_denied`;
3. after approval the restart succeeds;
4. delete, another host and a secret read stay denied;
5. `bashy inspect audit verify` passes and the OpenShell log shows the denials.

Publishing the post and the survey is the owner's decision and is not sprint
acceptance.

## Hosts and budget

Everything containerised runs on the Linux gate host under a claim. The dev
box edits and conducts only. Time box: 2026-12-17 to 2026-12-22, one day of
buffer.

## Risks

- OpenShell may not accept podman 6. Fallback: the host's own Podman 5 or
  Docker, with `bashy oci` still issuing the commands.
- OpenClaw as a meet-room participant is unproven. Fallback: bashy relays
  room turns to the steward through the fleet tool.
- A vendor assistant sees new posts only on the person's next turn, and a
  tool call is never an approval. The demo shows the path that really works.
