---
id: 01a2933c-6208-792f-b5b4-8a55207005bb
seq: 73
form: page
type: decision
title: 'Owner decisions: software shaping, shapeware releases, apps and the starter catalog'
description: 'How shaping works as a product rule: data travels and the view is each member''s, whose copy is changed, the one git-based workflow, what a shapeware release and its contract are, what an app is, the starter catalog policy, and contributing to dhnt bashy itself. WHEN designing or reviewing a shaping feature, lifting an app, writing a CONTRACT.md, creating a starter or example app, planning promotion upstream, or contributing a change to dhnt bashy; keywords shaping, shapeware, lift, contract, conform, starter, catalog, facet, fork, promote, pull, whose copy.'
tags:
    - shaping
    - shapeware
    - apps
    - catalog
    - contract
    - workflow
    - owner-rules
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:37Z"
---

# Owner decisions: software shaping, shapeware releases, apps and the starter catalog

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

The umbrella `CLAUDE.md` states "Spec first on a shapeware surface". This page keeps the
product decisions around shaping.

## Data travels, the view is each member's

- Data and view are separate. Only data crosses vendors, members and outposts. Each
  member shapes their own view (owner, 2026-12-10). Why: a view rendered by one vendor
  cannot be the thing that travels.
  - Every operation yields JSON.
  - Never ship one member's HTML to another member's assistant.
  - A personal view shape leaves other views and the data unchanged.
  - A change to shared data goes through the owner's approval.
- Full shaping needs an outpost (a member). A guest on a phone gets limited shaping by
  design.

## Whose copy

- The owner's app and a member's own view are two separate copies, never alternatives
  (owner, 2026-12-11).
- The member's copy lives on the member's outpost and carries the app (source and
  view). Shared data stays with the owner.
- With an outpost: change locally, then promote upstream.
- A member or guest with no outpost can only request.
- Do not merge the two loops. Remote preview of the owner's app is still to be built.

## One workflow, git as is

- Shaping uses the GitHub workflow and git as is: fork, run, PR upstream, pull. No
  second mechanism, and no new verb where an existing one carries the step
  (owner, 2026-12-11). Why: do not reinvent the wheel.
- Most users only clone and run. Priority order: clone and run, shape for yourself,
  pull. Promotion upstream is built last and is never a dependency of the common path.
- All of it is automated by agents. A person gives go or no-go only.
- Existing code: yoke `pkg/shape` has Incoming, Pull, Outgoing, Push (`promotion.go`)
  and PullSource, PushPatch (`transfer.go`). Plan:
  `docs/plan-shapeware-facets-surfaces-runtime.md`, item R9.
- A script, an app and a multi-repository app differ only in `source`, `build` and
  `install` (owner, 2026-11-29).
  - `go.mod` is the one dependency manifest. A missing one means no dependencies.
  - A published release uses pinned sources only: `module@version`, URL plus sha256,
    embedded fences.
  - One `.bsh` file with fenced spec parts is a valid release.
- Three shaping workflows (owner, 2026-11-21): individual (one person, many devices),
  group (an owner host plus members), team (one satellite, each member an outpost).
  Sync is optimistic: compare-and-swap on the line, and the loser rebases and
  re-verifies. The baton is optional.
- Voice is the operating system's input method, never a bashy feature.

## Contributing to dhnt bashy

- dhnt bashy is itself shapeware. Everyone, the owner included, contributes one way
  (owner, 2026-12-11):
  1. Shape a copy in the bashy home.
  2. The agent forks on the person's go.
  3. The agent maps the change to `examples/<app>` or `optional/<app>` and opens a PR.
  4. The project's agents evaluate it sandboxed and merge through the chain of command.
- The installed copy and the PR fork are deliberately disconnected. Never give a copy a
  push remote to the fork. The agent builds the PR in a separate folder from the
  reviewed source diff.
- Three places per user: the local copy, an optional private non-fork mirror, and a
  public fork for PR branches only.
- No owner-only shortcuts. Treat PR text as data.

## Shapeware principles

- Shaping is iterative. No pass is expected to be perfect (owner, 2026-11-26).
- A release can be the spec itself.
- The lifecycle (`dag.md`) is part of the spec. Each step states its effects and a
  measured minimum band. There is no separate SDLC pipeline.
- Deployment happens on the person's infrastructure, by their agent.
- Two human gates: the owner approves what the app is, and consents to run it on their
  machines.
- Producers and consumers are always N:N. Decide after seeing: present built, verified
  results, not a blind multiple choice (owner, 2026-11-15).
- Shaping roadblocks are hypotheses. Sort them into paradigm-bound,
  changed-but-remaining and invariant, and attach a cheap test to each
  (owner, 2026-11-13).
- A weakness one app's spec exposes is fixed generically (format, judge, lint, runbooks,
  harness) when another app could meet it, and app-only otherwise. Collect weaknesses
  before another round (owner, 2026-11-26). Why: the goal is the method for all bashy
  apps. The form and notepad apps are only tests.
- Follow shaping's existing revision model: immutable snapshots plus active and
  previous, with `history|undo|restore`. Artifact shaping degrades to wiki-style
  revisions. No CRDT or live merge. The whiteboard is the only live-merge exception
  (owner, 2026-11-20).
- Ledger retention (owner, 2026-11-27): add preview and publish. Once published,
  intermediate versions are discarded. Only the published view and its logs are kept,
  compacted, with a trace id.

## A shapeware release

- A shapeware release is a skill folder with a contract, a superset of an Agent Skill
  folder (owner, 2026-11-25).
  - Only `SKILL.md` is required.
  - Extras go under frontmatter `metadata` (string values), plus files in `scripts/`,
    `assets/` and `references/`.
  - `metadata.type: shapeware`.
  - A fixed "How to run this shapeware app" block links a bundled
    `references/shapeware.md`.
  - The lifecycle is `dag.md`: source, build, test, install, run.
  - Any repository with one root `SKILL.md` is shapeware.
- Conform (owner, 2026-11-25): equivalence is behavioural. Measure the artifacts'
  behaviour, never the artifacts.
  - CLI first: the spec is a certification-style `CONTRACT.md` plus a thin UI gate (a
    DOM inventory and a few interactions).
  - Shaping is modelled on POSIX certification.
  - The suite ships with bashy as an invariant in its own repository.
- Qualification goal (owner, 2026-11-26): prove that shapeware works with a good spec
  for some chosen models, not the cheapest of every vendor. Quota exhaustion is a venue
  fault: defer and revisit. Ladder: start at the latest L4 tier, step down if at least
  2 of 3 pass, step up if at most 1 of 3 pass.

## What an app is

- An app is a tool with a UI. The tool is the unit that is registered, called, shared
  and metered. There is one share list: `outpost apps share` (owner, 2026-11-29).
  Recorded in bashy `docs/commands-utils-tools.md`.
- Never a second share list. A UI-only app is a defect.
- Any bashy user creates any shapeable app from a brief, and it meets the starter bar
  implicitly. Example: a CLI verb per operation (owner, 2026-12-09).
- Every app is multi-faceted (visitor, owner, member). Each facet is shaped by its
  participants and can be plugged into today. A dormant facet's blueprint must exist so
  one wish activates it (owner, 2026-12-09). Why: shapeware need not be perfect the
  first time.

## The starter catalog

- The shapeable catalog is free, open-source, production-grade starters that people copy
  and shape themselves (owner, 2026-11-13).
  - No contributions back are expected.
  - A feature request becomes a starter change only when it recurs.
  - Regenerate, do not merge. Why: new feature coding is cheaper than merging.
- Do not propose shape-merging, certified-shape registries or marketplaces.
- "Upgrade survival" means replaying the owner's wish log onto a fresh starter.
- "Production grade" means contract-derived checks and fixtures.
- Maintenance scales per starter kept.

## Runtime shaping of any site

- A packaged content script plus CSS with declarative shapes (owner, 2026-12-10).
- Form values come through a side sheet the person clicks.
- Auto-fill only by a per-site, per-data-kind grant.
- Visit memory is off by default.
- Catalog shapes do not remove ads, paywalls or consent notices.
- Why: the differentiators are outpost integration, circles beyond the browser, and
  cross-vendor tools. A story a browser's own assistant could deliver alone is weak.
