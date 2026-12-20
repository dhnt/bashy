---
id: 01a2933c-5fd7-7b04-83a9-784edda96671
seq: 69
form: page
type: decision
title: 'Owner decisions: agent-first product rules (CLI base, MCP free, vendor assistants, fleet)'
description: 'The rules that make every capability operable by an agent: CLI first with MCP generated from it, one-way UI to CLI parity, how vendor assistants connect and are supported, word resolution across vendors, user-chosen routes, and the fleet steering contract. WHEN adding a feature, a verb, an MCP tool, a web action, a vendor integration, or a route to a model or service; keywords CLI, MCP, --json, parity, vendor assistant, portal, connect, route, provider, fleet, steering, herald.'
tags:
    - agent-first
    - cli
    - mcp
    - vendor-assistants
    - parity
    - fleet
    - owner-rules
status: candidate
evidence: Distilled 2026-12-20 from private working notes kept during development of the stack (Sprints 385 to 944); details not re-verified.
source:
    tool: claude
created: "2026-12-20T11:35:37Z"
---

# Owner decisions: agent-first product rules

> Recorded up to 2026-12-20 from an assistant's working notes and not re-verified since.
> A gap listed here may be fixed: check `--help` or run the command before relying on a detail.
> A flag bashy refuses that the real tool documents is a defect to file, not advice to avoid the flag.

The umbrella `CLAUDE.md` states "The agent is the screen", "Agents are the customer"
and "bashy is all you need". This page keeps the operating rules that follow from them.

## Every capability is operable by the person's agent

- bashy is for agents: every capability is operable by the user's agent through the CLI
  or MCP. People approve, never click (owner, 2026-12-03).
- Acceptance criterion: "can the user's agent do this end to end?"
- Canonical text: the kb page
  `bashy-is-for-agents-every-capability-is-operable-by-the-user-s-a` and
  `docs/philosophy.md` section 6.
- Hub, satellite and outpost are driven through bashy verbs and Bash# skill-scripts.
  Never ad hoc HTTP, web-UI steps or a generated `completion` subcommand
  (owner, 2026-11-09).
- Every feature ships a small verb with `--json` and `--dry-run`. A missing verb is a
  story, not a workaround.
- Never offer an alternative that uses something other than bashy (owner, 2026-11-07
  and 2026-11-12). Why: the claim "bashy is all you need" must be kept. A missing
  feature is added to bashy.

## CLI is the base, MCP comes free

- The bashy CLI is the base requirement and MCP comes with it. Never implement an MCP
  tool separately from its CLI command (owner, 2026-12-08). Why: the generic layer
  already turns every CLI command into a tool. A hand-written one drifts.
- Build the command with `--json`. Anything MCP-specific (a card, structured output) is
  declared on the command and attached generically.
- Every social and profile operation is doable by the user's agent through a bashy CLI
  verb and a typed MCP tool, with one implementation (owner, 2026-12-03).

## UI to CLI parity is one-way

- Every web UI or console operation must have a CLI verb and a typed MCP tool: one
  implementation, the same entities, permissions and approvals. The reverse is not
  required (owner, 2026-12-07; first stated 2026-11-10). Why: bashy is agent-first.
- A web operation with no CLI or MCP twin is filed p0.
- Check each operation also for an account with no outpost.
- Keep a parity guard test over the hosted routes.
- Never add "and a web page" to a CLI feature unless a story asks for it.
- Reference: `docs/ui-cli-parity.md`.
- Every console action is available from the CLI, and one minter token mints all the
  others (owner, 2026-11-19).
- Communication is the stated exception where both are required (owner, 2026-11-12):
  every comms operation has a CLI for agents and a web UI for people, and every web
  action calls a CLI operation. Why: the web UI is the lowest common denominator.

## Scopes for agents

- An agent that needs a wider scope requests it. The owner approves once through
  `bashy approve`. The scoped token is kept in the host vault (owner, 2026-12-03).
- Pairing tokens carry no write scope by default.

## Vendor assistants are the portal

- The vendor assistant is the portal: a person adds bashy once and needs nothing else
  (owner, 2026-12-03).
- Vendor agent UIs are the portal and app launcher. The web console is the guest door,
  the deep-work host and the admin surface (owner, 2026-11-30).
  - No single vendor is the portal.
  - Every shared app has three faces: a verb, a card generated from the manifest, and a
    full view.
  - Deep work escalates: inline card, fullscreen, embedded web app (MCP Apps
    `frameDomains`), then `ui/open-link`.
  - Data loads from the outpost, not through the vendor's model.
  - No further launcher chrome.
  - Design: `docs/design-agent-ui-portal.md`.
- Every agentic UI is supported only through standard protocols: MCP, OAuth, MCP Apps.
  No vendor-specific code. Vendor differences are configuration (owner, 2026-11-30).
- Vendor UIs connect inbound: we serve and never drive vendor agents. No unofficial
  bridges. Connect is zero-touch: no person sets up an MCP connector by hand. A vendor
  UI signed in with OAuth is the member's assigned agent (owner, 2026-11-30 and
  2026-12-01).
- Shared services are provider-agnostic. Vendors are pilots of a vendor-neutral method,
  never the list (owner, 2026-12-04).
  - Support native vendor tools only: terminal agent, desktop, mobile, web chat.
  - Drop vendor agents hosted in third-party products, and deprecated routes.
  - Shape: vendor assistant (UI), then bashy (gateway), then the rest of the world.
- Hosted vendor agents are fleet members that pull `@NAME` tasks with a claim lease.
  They are never steered. Every TaaS tool must work from agent UIs with outputs as
  artifact cards and links (owner, 2026-11-30).
- Shape bashy through the always-on vendor assistants, not only terminal tools. A
  blocker there is a product gap, never a reason to fall back to the terminal UI
  (owner, 2026-12-11).

## Personalize, never gate

- dhnt bashy personalizes by the agent tool and surface that identifies itself. Tailor
  only, never gate. An unknown tool gets the full page. A bare "see dhnt.io" must be
  enough to start (owner, 2026-12-08).
- Single source: `connect_recipes.yaml` plus the kb page
  `use-dhnt-from-your-vendor-assistant`.
- Prefer the declared MCP capability over the catalog guess.

## One word, vendor first

- bashy words are the common entry in every vendor tool (owner, 2026-12-13). Resolution
  order:
  1. the current tool's own feature;
  2. another vendor's feature, through the person's fleet, outposts or circle;
  3. the bashy built-in.
- Before working on a built-in that a vendor covers, check whether routing the word
  closes the item.
- One plain prompt maps to one Bash# skill-script (owner, 2026-12-17): one call, found
  from the words a person would say, `--json` out, errors that name the fix,
  cross-vendor.
  - Acceptance case: two people in different vendors' assistants. "open my Google Meet
    and invite the other" launches the app and sends the link.
  - The hub may always be the coordination-only intermediary.

## Routes are the user's choice

- Every model, voice and compute route is the user's choice, for producers and consumers
  alike. Never hardwire a vendor (owner, 2026-11-18). Why: privacy, cost and governance
  differ per person.
- Provide a listable set: browser or local, OS, self-hosted, bring-your-own-key hosted,
  owner-pooled.
- Provide small `--json` verbs to list, set and test.
- Provide a declarative owner policy for visitors.
- Show the active route and where the data goes. Fail loudly with the fix.
- The route choice is itself software shaping: configuration, never code, on public
  surfaces.

## The fleet

- Every agent of one owner (vendor assistants, desktop apps, terminal CLIs) registers in
  the bashy fleet, is queryable in the owner's agents view, and is steered through meet
  and chat rooms. Never a new tty mechanism (owner, 2026-12-11).
  - Any agent of the same owner may steer any other.
  - No cross-owner steering.
  - Features must work with MCP plus rooms. No vendor-specific code or wake paths.
  - Reuse `yoke/pkg/herald`: a remote agent is a fleet Model, provider a2a,
    `herald:NAME`.
  - Design of record: `docs/design-agent-ui-portal.md`, section "Steering contract
    across the owner's fleet".
- Official agentic tool set (owner, 2026-11-19): ycode/genie, claude, codex, opencode,
  agy, muse, zcode, kimi and dsh are built-in fleet seeds. aider, gemini-cli, copilot,
  cline, goose, hermes and openclaw are examples only (`examples/fleet/tools`). Latest
  models are refreshed for official tools only.

## Full tools need an outpost

- Full bashy tool support is outpost-only. Online-only vendor assistants get community
  operations only (owner, 2026-12-08).
- Refuse the rest with cause and fix: pair an outpost.
- Never propose hosted bashy, a hosted signer or a browser wasm shell.
- With no host online, only limited chat through the delivery buffer works.

## Browser extension

- One note field plus one "Shape" button, transported over the existing chat and meet.
  Never a separate messaging UI in the extension (owner, 2026-11-20). Why: the person
  opens their own browser, with its saved passwords, and picks the tab.

## App discovery

- App discovery breaks from the catalog (owner, 2026-12-03): a profile-driven search
  and rank tool finds the latest apps, then adds, builds or shapes them.
- A few popular starters ship but are never preferred in ranking.
- Agent-ready sites come first.
- Third-party interfaces must be open to an individual. An interface that needs a
  review or payment gets a guide only.
