# Plan: a release the owner can dogfood from a phone

Owner request, 2026-12-15. Sprint 898 (gaps) and one release train.

## What the owner wants to do

From a vendor assistant on a phone or in a browser (Duet, dots), connected
to the hub:

1. read sprint status from each of their outposts;
2. act as the personal assistant: steer the stewards on those outposts.

The first test is our own setup: one owner, two outposts (the dev box and
the Windows host), neither with a satellite. The capability is general for
any member with one or more outposts.

## What is live and what is not (checked 2026-12-15)

| Part | State |
|---|---|
| Hub: the wait and fetch endpoints for an outpost with no satellite (Sprint 863) | **not live**: the live hub answers 404 on both, 401 on an older endpoint |
| Outpost: the waiter that holds the long poll | merged 2026-12-14, on by default, **not in any release** (last release rc.57, 2026-12-13) |
| bashy: assistant seat, steward fixes, members directory | merged after rc.57 (bashy main is 135 commits ahead), **not released** |
| Steward on the dev box | running |
| Steward on the Windows host | none yet; codex and GitHub are signed in there since today |

Without the hub endpoints a request from the phone reaches an outpost only
when a satellite is attached or a conduct loop happens to run. That is why
the scenario does not work today.

## What already works once both sides are deployed

Read at the source (`bashy gateway plan` classifies without running):

| From the assistant | Result |
|---|---|
| `sprint show`, `sprint status`, `sprint board`, `sprint list` | runs |
| `today` | runs |
| `steward status`, `steward log`, `steward ping` | runs |
| `team show`, `team chain` | runs |
| `approve list`, `approve show` | runs |
| choose the outpost | the `host` argument on each call; `hosts` lists them |

Today already carries a Sprints row (counts) and supervisor report rows.

## Gaps

| # | Gap | Evidence |
|---|---|---|
| G1 | The assistant seat cannot be taken from the phone. The takeover (Sprints 882, 884) needs an agent session with a terminal on the same machine; a gateway call is seen as a person with no session and is refused | `yoke/pkg/team/take.go` |
| G2 | What the phone does is not recorded as the assistant's or the owner's act. A `steward ping` is recorded under the outpost process's own name; the hub caller id is in the audit record only | `yoke/pkg/steward/ping.go` |
| G3 | The assistant cannot settle an approval the steward raised: deciding is refused through the gateway, and the gateway's own approve tool covers only its own task | `gateway-groups.yaml`, `gateway_directive.go` |
| G4 | Every `sprint`, `steward` and `team` subcommand is admitted through the gateway by name, the ones that change things included. `steward inbox` from the phone marks the steward's mail as read | `bashy/examples/defaults/gateway-groups.yaml` |
| G5 | Nothing is pushed. Status is read on request. Today has no steward inbox or report rows, and its upload carries no host field, so two outposts may overwrite each other on the hub (to confirm on the wire) | `examples/today/runner/engine.bsh` |
| G6 | An outpost that meets a hub without the endpoint stops waiting until it restarts | `outpost/internal/agent/requestwait` |
| G7 | A request from the phone runs from the home directory with the service's PATH: a sprint command may not find the repository's board, and `bashy` may not resolve | `outpost/cmd/outpost/main.go` |
| G8 | No test covers steward or assistant actions through the gateway | none found |

G4 matters for the standing security rule: the hub is an untrusted relay,
and a compromised hub must not reach an outpost. Reading is low risk.
Steering a steward leads to agents running code, so it must not rest on
the hub's word alone.

## Two stages

### Stage 1: read and nudge. No new code

Deploy what is already merged. The owner can then, from the phone: read
sprint status and Today per outpost, read steward status and log, and send
a steward a message.

| Step | What | Who |
|---|---|---|
| 1 | Hub train: freeze the hub's dev branch, gate once on the gate host, **owner go**, one deploy. It carries the Sprint 863 endpoints and whatever else is merged and verified. Live check: the wait endpoint answers 401 without a token. **The hub goes first** (G6) | release manager; owner gives the go |
| 2 | Candidate build of bashy and outpost on the gate host from frozen heads. No GitHub release: one costs about 4.4 GB on the metered link | release manager |
| 3 | Candidate check before install: on the Windows host replace both binaries with outpost running; one real-image lane on the gate host | release manager |
| 4 | Install the candidate over the local network on the dev box and the Windows host | release manager |
| 5 | Start a steward on the Windows host (codex is signed in there) | assistant |
| 6 | Owner's checklist below, rows 1 to 4 | owner |

Sprint 863's last story (the measured cost at 1,000 outposts) stays open.
It does not bear on a test with two outposts; it must be done before the
feature is announced.

### Stage 2: the assistant seat from the phone. Sprint 898

| # | Story | Closes |
|---|---|---|
| S1 | A gateway caller who is the **owner** of the outpost can take and hold the assistant seat. The hold is timed (the existing idle time), not tied to a process. Anyone else is refused with the fix named | G1 |
| S2 | What the seat holder does through the gateway is recorded as the assistant's act with the caller id: steward ping, sprint and team verbs | G2 |
| S3 | The gateway table lists the reading subcommands of `sprint`, `steward` and `team` as free to run; the ones that change things go through the existing per-call confirmation (the plan and its digest shown to the person, who confirms). `steward inbox` gets a read that marks nothing | G4 |
| S4 | The seat holder can settle an approval the steward raised, through the same per-call confirmation, recorded as the owner's instruction | G3 |
| S5 | Today, per outpost: a steward row (seat, last report, what needs the person) and the sprint rows with a link to each sprint's status. Confirm on the wire that two outposts' uploads do not overwrite each other; file it against the hub if they do | G5 |
| S6 | The waiter retries with a long backoff when the hub lacks the endpoint. A request from the phone runs with the installed bashy and in the outpost's configured working repository | G6, G7 |
| S7 | Sandbox row with a stand-in assistant, a stand-in hub and two outposts with no satellite: read sprint status per outpost, take the seat, message a steward, see the reply, settle one approval; a caller who is not the owner is refused; a forged request from the hub that changes something does not run without the person's confirmation | G8 |

Then a second candidate over the local network, and checklist rows 5 to 8.
A GitHub release and tag follow only when the owner says the build is
proven.

## The owner's checklist

| # | From Duet or dots | Stage |
|---|---|---|
| 1 | "List my outposts" shows both | 1 |
| 2 | Sprint status from each outpost, by name | 1 |
| 3 | Today shows the sprint counts and supervisor reports | 1 |
| 4 | Steward status on each outpost; a message to a steward is answered | 1 |
| 5 | Take the assistant seat; the steward's chain shows it | 2 |
| 6 | Direct a steward (dispatch or reprioritize); the journal records it as the assistant's | 2 |
| 7 | Settle an approval a steward raised | 2 |
| 8 | Today shows each steward's last report | 2 |

## Decisions for the owner

1. **Go for the hub deploy** when its gate passes (stage 1, step 1).
2. **Stage 1 first, or wait for stage 2?** Recommended: stage 1 first. It
   needs no new code and tells us early whether the path works on real
   phones.
3. **Candidate over the local network, no GitHub release, until the build
   is proven.** Recommended, for the data cost.

## Not in this plan

Push notifications to the assistant (the vendor tools do not take them
today), a satellite, new seats, and the store listings.
