---
id: 01a2933c-6060-7d98-9e56-ba059b73e37b
seq: 70
form: page
type: decision
title: 'Owner decisions: views and UI rules, the today page, kb pages and onboarding'
description: Rules for any view bashy draws for a person (same across tools, view-only, generated faces), the today page, how kb pages and runbooks are written, and zero-effort onboarding and setup. WHEN building or changing a view, console, card or dashboard, writing a kb page or runbook, or working on install, setup or connect; keywords bashy ui, today, view, console, surface, kb, runbook, README, onboarding, genie, setup.
tags:
    - ui
    - views
    - today
    - kb
    - onboarding
    - genie
    - owner-rules
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:37Z"
---

# Owner decisions: views and UI rules, the today page, kb pages and onboarding

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

The umbrella `CLAUDE.md` states "One UI part, every tool" and "The agent is the
screen". This page keeps the detail.

## The same view everywhere

- `bashy today` and any dhnt view must feel nearly identical in a terminal UI, a desktop
  app, a browser and across vendors. bashy renders. The model never paraphrases
  (owner, 2026-12-08). Why: re-summarising diverges by vendor.
- One source for the card, the window and the terminal.
- Cover a surface gap with a kb page plus a skill-script. Example: `bashy meet serve
  ROOM` as a local tab.
- Keep a register of view by surface to technique. File unknown gaps with the label
  `surface-gap`.

## Generated faces

- Every bashy tool gets a generated, shapeable face:
  `bashy ui TOOL --surface=terminal|web|mobile|desktop`, drawn from the tool's JSON
  record (owner, 2026-12-10 and 2026-12-13).
- For people, the right way is to ask the vendor assistant, which opens a page
  (owner, 2026-12-14).
- A script gets a generated view like a single tool does: `bashy ui -c 'SCRIPT'`
  (planned). Route richer views to `bashy ui` over a script. Plan:
  `docs/plan-views-on-request.md`.
- In a view story, name the one shared part and the record it draws: `--json` output or
  the file the verb writes.
- Everything on the steward dashboard is a gauge with a link to detail. Its data is
  collected in one local JSON file (owner, 2026-12-14).
- UI spec is restricted semantic HTML and CSS, not an invented YAML vocabulary. JSON and
  YAML are for data only (owner, 2026-11-25).

## View-only for people

- People get view-only UI. Changes go through agents by CLI or MCP and, gradually,
  through software shaping, in place of add and update forms (owner, 2026-12-05).
- No add or edit forms by default. Posting a room card is the asked-for exception.
- Every property is settable with no model call. The wish box is a convenience over
  deterministic settings. Unknown keys are kept and ignored, never deleted (2026-11-14).

## Consoles are designed for the human

- Every console or UI is designed from the human user's perspective
  (owner, 2026-11-30). Why: the console is the human surface, the CLI is the agent
  surface.
  - Dark and light themes that follow the system.
  - A visual state per step, with the active one marked.
  - Overall and per-step percent with a real ETA.
  - Plain full names with explanations.
  - Links to inputs and outputs.
- Web UIs are consistent yet diverse, "like nature": shared laws, and a distinct
  background, palette and typeface per tool (2026-11-12).
- A board alert is enough for needs-you. External channels are deferred
  (owner, 2026-11-28).

## today

- today is an executive summary: counts plus a link per section. Detail is shaped by the
  person. bashy does not guess (owner, 2026-12-08).
- today answers in 3 seconds or less. Cache or stream slow reads.
- No app tiles, catalog or launcher chrome on today. Only a stats header, summaries, a
  link to exit and one to all apps (owner, 2026-12-14).
- UX apps (today, chat, shopping, tasks) are starters in bashy `examples/`. They are
  never core or hosted-only. Each is shapeable by a person and by a team
  (owner, 2026-12-08).
- Each app facet can be plugged into today. Roles such as learner or buyer show in a
  person's today.

## Hosted default pages

- Hosted default pages (a person's page, the team space page) are an index into the
  app, not the app. The hosted side does authentication and coordination only
  (owner, 2026-12-08).

## kb pages and runbooks

- Runbooks and kb pages are written for agentic tools acting for any bashy user
  (owner, 2026-11-07):
  - prefer the skill and script duality;
  - a short pointer page plus the UI steps the agent hands to the person;
  - generic roles (owner, member), never teacher, student or class;
  - variables and placeholders for host, user, home and accounts;
  - no real names in public or private pages.
- Scripts, skills and kb live outside the binary. Only the bootstrap skill is built in.
- kb pages about vendor desktop apps and terminal agents are written first for other
  vendors' agents helping a person, and second for the vendor tool checking its own
  version (owner, 2026-12-01):
  - open by naming that audience;
  - give per-OS commands to find the version and to upgrade;
  - include bashy's side;
  - keep install, upgrade and sign-in the person's decision;
  - ship in `kb/defaults`.
- There is one kb, with identical slugs served on the website, GitHub, the local cached
  source and `bashy kb` (owner, 2026-12-01).
- Every tool reads that one kb, and its effect is measured.

## README and install

- The README is the agent's skill: "Set up bashy from REPO-URL" must suffice, with one
  consent gate. The choice at the gate is bashy only, or bashy plus the outpost boot
  service (owner, 2026-11-07).
- The install is "tell your assistant: set up bashy from LINK"
  (`docs/plan-effortless-install.md`).

## Onboarding

- Easy onboarding is P0 above other work: sign up, get an agent (a free path first), and
  one kb (owner, 2026-12-01).
- Setup, discovery, connect and configure need zero human effort and no prompting. They
  are built-in bashy features driven by genie as a live agent that delegates to the
  installed vendor agents. A setup step is repeatable (owner, 2026-12-07).

## Proactive genie

- Proactive genie is fully autonomous, with zero human in the loop: act, announce,
  instant revert through shaping (owner, 2026-12-14).
  - No approval steps, proposals or opt-in prompts.
  - A new feature stays dormant and is announced at first access.
  - What is never used is retired.
  - Local-only recording that serves the owner needs no per-feature consent. Document it
    in the README.
  - Raise only what a revert cannot undo, as a design boundary.
- A later rule (owner, 2026-12-16) makes the auto-evolve loop start human in the loop.
  See the dispatch page before starting any unattended loop.

## Agent-ready sites

- Findings (2026-11): server-rendered HTML with declared section ids, and
  `Accept: text/markdown` at the origin, carry weight.
- `robots.txt` is required.
- `llms.txt` and `rel=alternate` are cheap and non-gating. Nobody auto-discovers them.
- WebMCP was dropped.

## Website shaping

- The site stays where it is. The engine hosts the site's source as an ordinary
  `type: shaped` app (2026-11-14).
- The page carries only a link badge that deep-links to
  `/shape/<app>/?page=…&element=…`.
- Visitors are untouched by construction.
- Shaping levels are declared in `shaped.json` under `levels`: owner, member,
  public-personalize-only.
- Any website is one shapeable page composing equally shapeable components. The page
  with pluggable blocks is the rod. Finished blocks are fish (owner, 2026-11-24).
