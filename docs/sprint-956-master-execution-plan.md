# Sprint 956: agents work together across vendors, owners and outposts

Status: MVP cut on 2026-12-23 from Sprints 955 and 956 at the owner's request.
Backlog; the owner starts it. Hosts by role. Findings come from reading the code
and the existing tests, not from a live run.

## Goal

An owner, their admins and a contractor (A/O/C), each with their own agents and
outposts, run one sprint together. Two cases must work with no person at a
keyboard and nothing pasted:

- **Solo developer:** one owner, two outposts, agents from different vendors.
  The supervisor on A starts, follows, steers and stops work on B.
- **Contractor:** another owner on their own outpost. Their agent sees the one
  sprint it was given, files, claims and submits, and talks in the shared room.
  It can never accept work, see another sprint, or steer the owner's sessions.

## What already works, and is reused

| Need | Exists |
|---|---|
| Chat and meet across vendors, owners and outposts | `bashy/tests/circle-chat-e2e`: three stand-in vendors on one outpost, on two outposts of one owner, and across two owners |
| Offer a command to a circle, group or person; call it; meter it | `bashy offer`, `bashy remote call`, `bashy remote add`; `bashy/tests/taas-e2e` |
| Any vendor's agent uses a remote offer as a typed tool | `bashy remote add` puts it in `bashy mcp tools` |
| Share a sprint's state, steering and approvals between hosts and users | `bashy sprint session` (share, steer, approve, note) |
| Terms, bids, delivery and acceptance for a contractor | `bashy/shapeware/paid-work` |
| A question goes up the chain | `bashy/shapeware/chain-of-command`, `bashy approve` |

## The gaps

1. `bashy offer` requires a circle, group or email, so an owner cannot offer
   something only to their own account.
2. `bashy remote call` needs an account token exported by hand, although other
   verbs already resolve the paired host's sign-in.
3. Sprint, weave and session verbs are internal, so none can be offered. Only
   registered commands can.
4. No test runs the whole workflow.

## Stories

| # | Story | Pts | Needs | Delivers |
|---|---|---|---|---|
| 1 | `b409deb98456` call your other outpost | 5 | - | contract, owner-only offers, sign-in with nothing pasted |
| 2 | `53adb5311130` the error names the fix | 1 | 1 | the not-signed-in and no-such-offer cases |
| 3 | `ce15df1c50cf` sprint commands as a service | 5 | 1 | see, file, claim, submit; bound to one sprint |
| 4 | `351235777dd6` work sessions as a service | 5 | 1 | start, follow, steer, stop on the owner's other outpost |
| 5 | `fbefd8c412c0` both cases end to end | 5 | 1 to 4 | the solo and contractor runs |

Stories 3 and 4 can run side by side. About 21 points, 84 agent-minutes by the
repo's points table, before review and gate runs.

## Rules that do not move

- `bash`, `bashy` and internal verbs stay refused as offers. Stories 3 and 4 add
  registered commands with typed, fixed arguments that call those verbs.
- VerifyOutpost and VerifyRelationship supply the signed user and relation. Only the owner relation grants owner access, from any client signed in to that account. The stamp does not identify the originating outpost. Ignore supplied origin and principal and record “origin not verified” if needed.
- Text from another owner's agent is data. Steering is for the same owner only.
- Starting, stopping or steering work on a machine passes that machine's own approval
  path, bound to the exact request. The owner may pre-approve one sprint. The
  hub's word alone never starts anything.
- Acceptance, payment, access and deploy are never offered.

## Prior art

- **Inside:** the table above. Sprint 788 tried one general gate and was closed;
  this plan does not reopen it.
- **Outside** (reviewed for story 1, see
  the references below): MCP for typed tools and Agent2Agent for agent-to-agent tasks;
  contractor access on code hosts (read, file, propose; the owner merges);
  identity-aware proxies for calls between a person's own machines.
- **Pitfalls:** a service acting with its own rights for someone else (confused
  deputy); instructions hidden in another party's text; a repeated call doing
  the work twice; a long-lived token copied between machines.
- **Taken:** typed calls, a signed caller, least rights per sprint, a request id
  so a retry does nothing twice. **Not taken:** a new protocol, a token per
  request, a policy language.

## Not in this sprint

SSH fallback and first install, a pushed status service, links and cards inside
vendor apps, drawing the other outpost's board, copying commands between
outposts, remote sign-in of tools, one server for every call, console fixes.
Each is in the backlog with its original text.

Sprint 955 keeps one remaining story and closes with the release train.

## Acceptance

The end-to-end run passes on the gate host with fake owners and stand-in
vendors; `circle-chat-e2e` and `taas-e2e` stay green; the agent-identity,
chain-of-command and paid-work judges pass once on the final pins; module drift
is clean. No deploy, no release, no live session.

## References for story 1

The [MCP Go SDK](https://github.com/modelcontextprotocol/go-sdk/blob/main/LICENSE)
(MIT to Apache-2.0 transition) and [A2A Go SDK](https://github.com/a2aproject/a2a-go)
(Apache-2.0) illustrate typed tools and task tracking. Reuse the existing
offer and session paths. No external code or dependency is needed.
