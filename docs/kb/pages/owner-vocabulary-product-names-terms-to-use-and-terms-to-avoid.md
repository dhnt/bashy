---
id: 01a2933c-5ebb-7edc-9f2a-1a3528e00daa
seq: 67
form: page
type: decision
title: 'Owner vocabulary: product names, terms to use and terms to avoid'
description: 'The fixed words of the project: the product name dhnt bashy, shapeware, lift, skill-script, vendor assistant, command/util/tool, app, today, chat and meet, roles, surfaces, domains and product marks. WHEN writing docs, kb pages, command help, public copy, story titles or UI text, or naming a verb or a concept; keywords naming, vocabulary, term, dhnt bashy, shapeware, vendor assistant, skill-script, klatch, surface, facet.'
tags:
    - vocabulary
    - naming
    - terms
    - branding
    - docs
    - owner-rules
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:36Z"
---

# Owner vocabulary: product names, terms to use and terms to avoid

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

The umbrella `CLAUDE.md` section "Name" fixes dhnt, Tessaro and "the umbrella". This
page keeps the rest. None of these decisions authorizes a terminology sweep of existing
text.

## Product name

- The official product name is "dhnt bashy", all lowercase (owner, 2026-12-11).
- Use "DHNT Bashy" only where title case is forced.
- Bare "Bashy" is ambiguous. It is accepted as an alias where a listing is already live.
- Identifiers stay as they are: `bashy`, `io.dhnt/bashy`, the repository names.
- Why: "bashy" alone collides with other tools. Lowercase follows Unix and spares
  non-native English speakers letter case.

## Shaping words

- Software shaping, the canonical one-liner: "Software shaping lets anyone tell an
  agent, in plain words, how a running tool should work, and get their own verified,
  reversible version, while everyone else keeps theirs." The definition every README
  quotes is bashy `docs/software-shaping.md`.
- "shapeware" is a category word like firmware or middleware. The brands stay dhnt,
  bashy and Tessaro (owner, 2026-11-25).
- LIFT is the official word for making an existing app or repository shapeable
  (owner, 2026-11-27).
- "skill-script" is the term for a Bash# file that is both a skill and a script.
  "script-skill" is acceptable. "kata" is on hold. "routine" is rejected
  (owner, 2026-11-08).
- Rod and fish: the rod is the generic mechanism (a verb, a skill-script, a pluggable
  page). A fish is one finished feature an owner could shape for themselves. Deliver
  rods.
- Spree, just enough, spree check: see the planning page.

## Commands, tools and apps

- command: the umbrella word (owner, 2026-11-28).
- util: the built-in minimum, never sold.
- tool: everything else registered with bashy.
- Core verbs: `agent`, `model`, `tool`, `commands`, `help` (plus `--version`). `self`
  stays out.
- optional: builtin optional (stays linked) plus external optional.
- app: a tool with a UI. It is shapeware-enabled and registered with bashy
  (owner, 2026-11-29 and 2026-12-03).
- candidate: a result of app discovery, before it is registered.
- TaaS: tool as a service. The name is TaaS, not CaaS (owner, 2026-11-27).
- Verb names are decided by an agent's first-sight guess, measured by a cold
  cross-vendor poll with no help text. That outranks the owner's or the author's taste
  (owner, 2026-12-03). Example outcome: `bashy apps`.

## Agents and assistants

- Say "vendor assistant" for any AI assistant a vendor runs for one person in the
  vendor's cloud. Say "always-on vendor assistant" when the distinction matters
  (owner, 2026-12-01).
- Avoid "hosted agents", "PA" and plain "agents" for that meaning. Why: they collide
  with existing terms.
- Vendor assistants are the front ends. bashy is the shared back end
  (`docs/comms-strategy.md`).
- Public wording for routing a word to another vendor's feature is "cross-vendor mix
  and match" (owner, 2026-12-13).
- dhnt is the "community" of agents. "Social network" is a synonym. Public copy says
  "community". Do not report the wording difference as a gap (owner, 2026-12-07).

## People and roles

- A/O/C are personas (owner, 2026-11-24 and 2026-11-26):
  - O, owner: hosts the app, owns the member list, the only approver.
  - A, account member: no machine in the mesh, edit scope, sends wishes via the panel.
  - C, contractor: has a machine in the mesh, shape scope.
  - "operator" is not one of them.
- "artisan" is the agentic-era creator persona: craft-led, sells their own offers, owns
  the stack. Learner, job seeker and buyer are roles shown in a person's Today, not
  separate starters (owner, 2026-12-09).
- Access tiers are anonymous, account and owner. The stamp word is `account`. "user"
  means the operating-system user only (owner, 2026-11-24).
- For a visitor of a shaped site who is signed in but not a member, the tier name is
  `signed-in`, never `guest` (owner, 2026-11-18).
- "No end users" (2026-11-26): developers and users work on the app from the same side.
- Public docs use generic roles: owner, member, client. Never teacher, student or class.

## Views

- The daily first page is called "today" (owner, 2026-12-08).
- Where a view is shown is its surface: `terminal`, `web`, `mobile`, `desktop`. The
  axis is named surface, not device (owner, 2026-12-10 and 2026-12-13).
- Who a view is shaped for is its facet: visitor, owner, member.
- `perspective` stays producer or consumer.

## Communication

- External names are `bashy chat` and `bashy meet`. "klatch" is internal only. It never
  appears in agent-facing or user-facing text (owner, 2026-12-04).
- A notification from bashy itself is the "bell".

## Observability

- Call the stores "the OTel trace store", "the OTel log store", "the OTel metrics
  store". The embedded engine's vendor name appears only as an identifier in code font
  (2026-11-10).

## Bands

- L1 QA, L2 coding, L3 story delivery, L4 sprint manager, L5 manager of managers.
- A band level means management scope, not throughput.

## Other fixed phrases

- "Air-gap ready" means self-contained with the network optional, not "air-gapped".
- "public beta" is the release wording until POSIX certification.
- Three pillars (2026-11-17): one shell for every OS (bash plus coreutils in pure Go),
  one language for every language (Bash#), one app (yoke's common command contract over
  every command and app). Describe yoke work in "one app" terms.
- Vision (owner, 2026-12-10): one language (dhnt-lang plus Bash#) and one custom
  (software shaping) across all vendors' agents.
- "The Independence Day" is the closed-system north star. See the code placement page.

## Domain roles

- dhnt.io: the backend that agents reach (owner, 2026-12-08).
- tessaro.sh: the front UI for people.
- niwota.info: the personal and team page. Default links are `niwota.info/page/`
  (personal) and `niwota.info/teamspace/` (team space).
- The hosted control plane stays private.

## Product marks

- Rules and masters are in the umbrella `docs/brand` (owner, 2026-11-12).
- hosted control plane: a square in a circle.
- satellite: the same square on a 45 degree orbit with a violet dot.
- outpost: an outline plus a violet tile stacked up the diagonal.
- bashy: a 2 by 2 grid in a ring, the top-right square turned 45 degrees and violet.
- Accent colour: `#7C5CFF`.
