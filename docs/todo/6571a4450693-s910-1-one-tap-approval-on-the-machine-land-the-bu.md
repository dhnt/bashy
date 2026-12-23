---
id: 6571a4450693
kind: story
title: 'S910.1 One-tap approval on the machine: land the built branch, one confirmation, no terminal'
seq: 4605
status: assigned
priority: p1
labels:
    - approval
reporter: claude-fable5.2
created: 2026-12-16T03:16:36.202341Z
assignee: pool-jr5k5npeoow2ozml
depends:
    - 5866b8bac32f
    - fb26e92d4ff3
    - 0a89845a96c7
    - b8e5ddbe8579
---

Backlog since 2026-12-23: waits for the design in Sprint 966 (5866b8bac32f); built in the sprint that follows it.

Triage 2026-12-23: stays in 910, after 652e4cadc516.

## Original text

Owner, 2026-12-16: 'are there better ways to get the approvals from the human owner than copying/running a terminal command?' It followed a deploy go that took two spoken yeses, one refused command and a second terminal (defect dc3991348bc0). Rule already standing: no agent hands a person a command to type.

What exists: a pending request is listed in Today's Needs-you and read by the hosted feed; the owner is notified on the bus; 'approve allow --always' gives a standing allow for a token; the gateway has a per-call confirmation for its own tasks. What is missing: a way for the person to answer a person-only request (deploy, spend, access) with one act, from where they are.

Just enough, three routes on one mechanism:
1. On the machine: the request raises a system prompt (tray or notification) showing what, why, risk and the option; the person confirms with the machine's own presence check (fingerprint, face or account password). No terminal.
2. On a phone or browser: the Needs-you entry in Today and in the vendor assistant has Allow and Deny. The confirmation is signed on the person's device by a key registered from one of their outposts (a passkey), and the outpost verifies that signature itself. The hub only carries it: a forged or replayed allow from the hub does not verify.
3. Standing rules for recurring, low-risk kinds, set once by the person, listed and revocable; never for deploy, spend above a limit, or access.
In every route the request shows the exact plan and its digest, and the answer is bound to that digest, as today.

Not weaker than today: an agent session still cannot answer a person-only request, even on instruction.

Acceptance: sandbox test with a stand-in presence check and a stand-in device key: one confirmation settles a deploy-risk request from each route; a hub-forged allow, a replay and an allow for a changed plan are refused; the refusal of an agent's attempt names these routes. Then the owner settles one real request from the phone and one from the tray.

## Owner confirmation, 2026-12-16

"It is fine for me to get and approve such requests but I want a more human user friendly way, e.g. via the needs you/approval, which should be available from remote phone/vendor assistants too."

So: the Needs-you entry is the place a person answers, on the machine and from a phone or a vendor assistant alike, deploy-risk requests included. Route 2 is confirmed, with the device-signed answer that the outpost verifies. This story is first in Sprint 898.

## Security design

Acceptance now includes every row of the validation table in `docs/design-remote-approval-security.md` (owner question, 2026-12-16), the hold on deploy-risk plans, the notice on every device, the per-risk machine-only setting, and a security review by a different vendor with the hub assumed hostile.

## Owner decisions, 2026-12-16 (second round)

- Default: remote approval on for every kind of request, no hold. The hold and machine-only are settings, off by default.
- Always on, not settings: the device signature checked by the outpost, enrolment at the outpost, bashy's own summary, the notice on every device.
- First use: one plain notice at first enrolment and first remote answer (what it is, what protects it, what it cannot protect against, how to turn it off and back on). Off is one step from anywhere; back on only at an outpost with the person present.
- The outpost's check is specified step by step in `docs/design-remote-approval-security.md`, "How the outpost checks". The acceptance tests there are this story's acceptance.

## Lost or stolen phone

In scope (design section of the same name): emergency off without the phone, key revocation from any outpost, a second-channel notice for every allowed request, the recommendation in the first-use notice, and the optional daily limit. The threat is reduced, not removed, and the first-use notice says so.

## Integration with vendor assistants (owner question, 2026-12-16)

The proof does not go through MCP and does not depend on any vendor's own re-verification. MCP carries the request and a link; the phone's browser and the outpost do the proof.

1. The existing gateway tools list the pending request (bashy's own summary) and return a short-lived confirmation link. No new MCP tool that can allow.
2. The person taps the link. It opens the Needs-you confirmation page in the phone's browser, outside the assistant's session.
3. The page gets the outpost's challenge, the phone's passkey prompt checks the person and signs, the page sends the answer back, the outpost verifies.
4. The assistant reads the result with the existing approve show.

Where a vendor supports the MCP way of sending a person to a page outside the session (URL elicitation), use it; otherwise the link in the tool result. Never inside a view embedded in the assistant: an embedded frame usually cannot use passkeys and is under the vendor's control.

Spike, first task of this story, per vendor and surface (Duet, dots, Muse, and the others in the connect recipes; phone and browser): does a link from a tool result open the system browser; do passkeys work in the vendor's in-app browser if it uses one; is URL elicitation supported. Record the answers in the connect recipes next to the existing push and ui fields. Known from the recipes today: none of the surfaces takes a push; the Muse hosted assistant has no connector by URL (preview only). Nothing is recorded about re-verification in any vendor's session, and the design must not need it.

## Prove the core step first (owner doubt, 2026-12-16)

Before anything else is built: a minimal working proof of the one uncertain step, on a sandbox hub and outpost with a real browser passkey (a software authenticator in the test, then once on a real phone by the owner). A page served from the hub's address asks the phone to sign a challenge that the outpost issued; the outpost, not the hub, verifies: the challenge is its own, the site address is the hub's, the device reports that it checked the person, and the signature matches the public key the outpost stored at enrolment. Show the three failures too: an answer relayed with a changed challenge, an answer signed on another site address, an answer without the person check. If this proof does not work as designed, stop and report before building the rest.

## Conductor note, 2026-12-16 (pool-jr5k5npeoow2ozml)

Based on s562's 40a3614d + d59b4d31 (enrolment fail-closed after a Codex P0), rebased clean on yoke main as s910-onetap-machine. Blocked on a decision: accept same-user trust equal to today's terminal `approve allow` (enrol only from a non-agent process; `approve ID` opens the loopback page), or keep fail-closed until a separate-principal OS consent service (option A). Asked the operator and claude-fable5.2.
