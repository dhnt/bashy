---
id: 01a2933c-65e3-7124-acb7-8bb379226812
seq: 80
form: page
type: fact
title: 'Sharing, satellite admission, share rules, tokens, tools as a service and chat storage: reference'
description: 'Lists the sharing verbs, the rule grammar for satellite admission and host grants, which token scopes each task needs, the tools-as-a-service surface (offers, remote calls, usage ledger) and where cross-outpost chat is stored. WHEN sharing an app, model, command or folder with members, a member is refused or seen as anonymous, a token answers "lacks tasks:read" or 403 insufficient_scope, or a chat message cannot be delivered (keywords: share add, member add, satellite admit, circles, groups, emails, bashy token, CLOUDBOX_TOKEN, remote call, offer ledger, profile storage, sphere chat)'
tags:
    - sharing
    - satellite
    - tokens
    - taas
    - chat
    - members
    - circles
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:38Z"
---

# Sharing, admission, tokens and tools as a service

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

## Sharing verbs

- `bashy suite set NAME APP...`
- `bashy member add EMAIL --circle C`, `bashy member set EMAIL --name NAME`
- `bashy share add|ls|rm`, `bashy share who HOST/APP`, `bashy share qr URL`
- `bashy satellite admit add|rm|ls`, and `admit set --json-rules -` to set rules from
  stdin
- `outpost apps share --circle`
- Generic app references have the form `app:<command>/<id>`.

## Two separate authorizations, one rule shape

- Satellite admission and the host grant are separate. Both are a list of rules of the
  form `{circles[], groups[], emails[]}`. Any matching rule admits. An empty list means
  owner only.
- Admission is checked against the satellite owner's circles. The grant is checked against
  the host owner's circles.
- An app with no mapping admits every admitted user.
- After a satellite upgrade that introduces admission, the satellite is owner-only until
  its owner adds admit rules.

## Share rule grammar

- Within one rule: circles AND (group OR email).
- `--circle '*'` spells "every member" explicitly. It is sent as the empty list; `*` is
  not a valid slug.
- A rule that names no circle is refused as ambiguous.
- An app behind outpost receives only the email and `admin|user`, never the circle or
  groups. App-level rules need the outpost stamp (`X-Outpost-Circle`, `X-Outpost-Groups`,
  `X-Outpost-Owner`) or `outpost grants lookup`.
- The chat and buffer circle segment is `<profile id>/<circle>`. A bare circle name
  answers 403.

## Token scopes

- An identity-only pairing token has only the `host` scope. `bashy sprint session` and
  inbox seat sync then fail with "lacks tasks:read". Session sync needs `tasks:*` and
  `sprints:*`.
- Fix: mint a session token with those scopes, store it in the vault, and bind
  `CLOUDBOX_TOKEN=@<secret>` in the bashy `secrets.map`. The session client reads
  `CLOUDBOX_TOKEN` from the environment, else the binding. On older binaries use
  `bashy secret exec <secret>=CLOUDBOX_TOKEN -- <cmd>`.
- `bashy token` commands authenticate with a minter token, looked up in this order:
  `--token`, `--token-secret`, `$CLOUDBOX_MINTER_TOKEN`, its `secrets.map` binding. One
  minter mints all others. `bashy token edit` edits a bearer token.
- Profile and storage writes take `--owner-secret NAME`, never `--token` on argv.
- A pairing token reads the profile, but `bashy profile visibility public` gets 403
  `insufficient_scope`. Pairing tokens carry no `profile:write`. Write scope comes from an
  agent scope request plus one owner approval (`bashy approve`).
- A satellite-proxied app accepts only a JWT signed by that satellite. A member needs an
  account token with `satellites:delegate` and one browser sign-in to that satellite.

## Member shaping from the member's own machine

- `bashy mcp connect` exchanges the member's account token on the satellite for a
  host-proxy identity and sends only a per-session attenuated child token.
- Site MCP tools: `shape_pull`, `shape_push`.
- The owner sets the scope per app with `bashy shape scope`: view (share), edit, shape.
  Approve is owner-only. The hub only proves identity; permission is the owner's.

## Tools as a service (TaaS)

To an external agent a model, an agent, a command and a folder are all typed tool calls
on the existing app-sharing audience gate.

- One door route per offer: `POST /offers/NAME` (and `?definition`).
- Consumer verbs: `bashy remote call|add|remove|list|usage`.
- One-shot calls: `bashy llm call`, `bashy agent call`.
- An agent's token cap: `bashy delegate --max-tokens`.
- One JSON record per share at `shared/NAME.json` under the bashy home.
- A folder is the offer `files-NAME` (ls, stat, read, link; metered in bytes).
- Internal verbs are refused for all offers.
- `bashy src offer` is unrelated; it belongs to source management.
- Share a model with `bashy llm share --via cloudbox --satellite NAME`.

## Usage ledger

- Wire `dhnt-usage-v1`: `POST /api/v1/usage/reports`, `GET /api/v1/usage/ledger`, with
  scopes `usage:write` and `usage:read`.
- Totals are hourly per tool; rows are per tool, offer class and unit.
- The owner queries with `bashy offer ledger` or the `offer_ledger` MCP tool.
- Peer-direct calls never pass the hub, so both hosts report.

## Pool, circle and supervise need owner setup

- Pool bindings live in `$BASHY_HOME/fleet/pool/settings.json`. Empty means the pool is
  idle.
- Circle work needs dedicated `BASHY_CIRCLE_*` credentials and a host approval rule.
- Supervise needs an owner allow:
  `bashy approve request --kind approval --key supervise:sprint:UUID`.

## Where cross-outpost chat and meet are stored

- Cross-outpost `bashy chat send/read/list` and meet rooms sync through storage the
  parties own: one Git repository per circle, readable by the whole circle. The hub holds
  no message history.
- Until per-group encryption ships (todo effe9f2063c2), every circle member has full read
  access to the circle's messages. Say so plainly to the person.
- Set up and check with `bashy profile storage set|verify` and `bashy fix-hub-storage`.
  The runbook is the shipped page `chat-and-meet-across-outposts`.
- Private one-to-one chat uses peer-direct `bashy sphere chat`.
- An undeliverable chat message fails loudly (non-zero exit). It names the cause
  (recipient not a valid member, or hub storage not configured) and carries the fix
  command or skill-script.

## Shaped apps: whose version is served

- The served site follows only the owner's line. A member's change becomes a verified
  candidate that the owner approves. A member's per-person version never becomes the
  public site.
- Members with an outpost use site MCP `shape_pull` and `shape_push`. The scope is stored
  in `shaped.json` and set with `bashy shape scope`.
