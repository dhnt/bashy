---
id: 01a2933c-60ec-7a0a-b4d7-7ff7174a8129
seq: 71
form: page
type: decision
title: 'Owner decisions: hub, satellite and outpost roles, data placement and the gateway gate'
description: What the hub may hold and do (coordination, relationship data, ledgers), where data and apps live, the requirement that the hub is an untrusted relay, the single gate for gateway calls into an outpost, and tool-as-a-service metering. WHEN designing a hosted feature, deciding where data is stored, adding a channel from hub to outpost, exposing a tool to outside callers, or working on pairing and ownership; keywords hub, outpost, satellite, relay, gateway, TaaS, ledger, storage, pairing, account isolation.
tags:
    - hub
    - outpost
    - satellite
    - security
    - gateway
    - taas
    - data-placement
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:37Z"
---

# Owner decisions: hub, satellite and outpost roles, data placement and the gateway gate

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

These are design decisions stated through the public wire roles only. The hub is the
hosted coordination plane. An outpost is a person's own machine. A satellite is a host
for services offered to external users.

## The hub is thin

- The hub is a thin coordination hub. It routes requests and holds relationship data.
  It is never the storage or the service (owner, 2026-12-01).
- The hub is coordination, directory and ledgers only. Tools, app source, artifacts and
  data are self-hosted on the user's outpost or satellite, or on services the user owns
  (owner, 2026-12-11).
- The hub provides relationship data only: email, one circle, and owner-defined
  many-to-many teams, as plain strings. It never interprets them or syncs them with
  external systems. Apps map them (owner, 2026-11-12). Why: the master authenticates
  and stores, the nodes and apps enforce and interpret.
  - No third-party integration inside the hub.
  - An app gate matches email, circle or any team.
  - Apps receive the caller's relationship, not just the email.
- The hub is free and thin (owner, 2026-12-04).
- Hosted default pages are an index into the app, not the app.

## Where data lives

- App-specific data is never stored on the hosted plane. It lives on the outpost or the
  satellite. The hub stores only OTel, ledger and coordination data
  (owner, 2026-12-08).
- An app's data format is a contract between apps on their hosts, never a hosted schema.
- Where an app stores data is the user's choice, made by shaping after release through
  bashy tools. Starters stay on plain local files with no storage options
  (owner, 2026-12-08).
- Data moves directly from the person's own services as host-issued, least-access,
  time-boxed references. Why: no routine data transfer through the hub.
- Fallback order: a store link, then the host's own endpoint, then the relay last. The
  relay is size-capped and never stores. Reference: `docs/design-agent-ui-portal.md`.

## Communication storage

- Communication (chat, meet, inbox) never requires a satellite. A satellite is only for
  services offered to external users (owner, 2026-12-04, amended 2026-12-05).
- Cross-outpost conversation requires storage the parties own, kept as a listable
  choice.
- History stays in the party-owned store. A hosted delivery buffer of at most 24 hours
  sits in front of it.
- Do not propose hub-held history, satellite mailboxes, or a repository per group or
  pair.
- Extend meet, chat and inbox. Leave the internal klatch component alone.

## Who needs which machine

- Owners in a use case have a satellite. A team leader has at least an outpost. Only
  members, followers and visitors may be online-only (owner, 2026-12-08).
- One owner or admin per satellite: the owner pays for it. Membership is always mutual
  (owner, 2026-11-07). There are no multi-team satellites.
- To the hub there is only a host owner and their members. A satellite admits members.
  Everyone else gets only what the owner publishes publicly, as anonymous. Authorization
  is always the hub's (owner, 2026-11-24). Design of record: `docs/access-tiers.md`.

## Pairing and ownership

- Account isolation is p0: one account's outposts must be impossible, by code, to appear
  under another (owner, 2026-12-08).
  - A satellite owner sees hosts attached by other accounts only with a mutual
    membership check.
  - No bulk owner rewrite and no owner migration.
  - To change the owner, unpair and re-pair.
  - A moved host's token is invalidated, never re-owned.
  - Prefer removals over new mechanisms.
- No direct messaging between unpaired outposts, the same owner's included. They
  authenticate through the hub (owner, 2026-12-07).
- Auto-connection without confirmation is fine under the same owner, and inside a
  shared circle or group within its scope.
- A restriction that stops an owner's own outposts from chatting is a defect.

## The hub is an untrusted relay

- Security requirement (owner, 2026-12-08): even a fully compromised hub must not put
  any outpost at risk.
- The hub is the "frontend" and the outpost the "backend". Both check. The frontend's
  check grants no access. The backend checks again against something only the machine
  or its owner holds.
- A channel into an outpost that the hub alone can satisfy is a p0 defect.
- Security must not depend on a held key.
- The lists of hosts, satellites and members stay on the hub. Their exposure is
  accepted. Do not propose moving them.

## One gate for gateway calls

- Gateway calls into an outpost run under one gate at the bashy shell
  (owner, 2026-12-04 and 2026-12-09). The gate is a subshell check for all channels:
  hub relay or peer-direct. A tool that calls a tool loops back through it. Bash and
  coreutils are excluded.
- What may be reached:
  1. Only registered tools are reachable from outside. A tool that runs arbitrary
     commands is owner-only and never shareable.
  2. Caller input arrives as arguments, never as shell text. Each argument can be
     verified against the tool's declaration.
  3. The subshell runs under an effect cap taken from the gate's decision.
- Every command is checked, children included (`xargs`, `find -exec`, `timeout`,
  `sh -c`). A child can only narrow the cap.
- Effect classes:
  - reads run;
  - bashy records (todo, sprint, kb, mb) run audited;
  - file changes, outbound calls, spend, remote actions and running code need approval;
  - delete, permissions and secrets are never allowed from a gateway call.
- No `PATH`: only the bashy userland, verbs and registered commands.
- Toolchains and interpreters run only under
  `bashy contain --net deny --dir WORKDIR`. Never the home directory. Windows fails
  closed.
- Dry run first. The approval binds to that plan.
- Any gateway-reachable path that skips the shell gate is a security defect.

## Tool as a service

- Everything callable is a registered tool, a meeting room included. Gating and metering
  are identical for all (owner, 2026-12-04). Why: no special handling for any tool.
- Everything offered to an external agent (a model, an agent, a command, a folder) is a
  typed tool call. One sharing model serves humans (apps) and agents (commands)
  (owner, 2026-11-27).
- Every call is metered on both sides, whether free, shared or paid.
- HOME stays owner-only. Members see only designated folders.
- Use free-word tags, not a category tree.
- Tool as a service is metered only. The hub is only the ledger. Payment details belong
  to the applications.
- Usage ledger scope (owner, 2026-12-03): the hub records hourly per-tool totals that
  the owner queries through MCP or the CLI for payment calculation. No per-call rows,
  no Merkle trees, signatures, prices or credits. Do not re-propose them.
- dhnt holds and moves no money and is never a party to an engagement.

## Boundary model on the host

- Everything on the owner's host is owner-only by default (owner, 2026-11-09 and
  2026-11-12).
- A circle is an attribute the owner gives a member.
- Grants are checked at egress. Secrets never leave.
- The hub holds authentication and plain authorization data. The nodes enforce.

## Telemetry

- OTel data collected by bashy belongs to the owner. There is no default endpoint and
  nothing is sent to dhnt. The only exception is a generic, non-sensitive up/down
  status for monitoring (owner, 2026-11-13).
