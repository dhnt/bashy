# Sprint 972: Shopify Shell and the Pi agent, connected in examples

Status: filed in the backlog on 2026-12-23 at the owner's request. Not started;
filing does not authorize starting it. No manager is appointed.

## Goal

A person can use bashy with the Pi agent and with a Shopify store from
`bashy/examples/`, and the two open proof gaps of software shaping are closed.
Added by the owner on 2026-12-23: the data-loss fix in story 7.

## Why now

Shopify Labs launched Shell on 2026-12-21: AI agents that build custom software
for a merchant. Its pitch ("takes the shape of each business built on it") is
close to software shaping. Side by side:
`bashy/docs/shopify-shell-comparison.md` (in the `bashy` repository).

## Survey: software shaping in dhnt bashy

Read from the documents and command help on 2026-12-23; nothing was run.

- **Definition** (`bashy/docs/software-shaping.md`): anyone tells an agent, in
  plain words, how a running tool should work and gets their own verified,
  reversible version, while everyone else keeps theirs.
- **Loop:** wish, isolated candidate, verify, preview, approve, undo or restore;
  then promote from local to team to upstream.
- **Gate:** declared commands decide, not a model's opinion. Approval runs them
  again, and a failed check cannot be approved.
- **Scope:** per person for web apps, per host for command-line tools and
  services. Owners grant `edit`, `shape` and `approve` to circles, groups or
  emails. Autonomy per app: `observe`, `approve` or `auto`.
- **Front ends:** command line, web console, and assistants over MCP.
- **Format:** shapeware, a superset of an Agent Skill folder with a contract,
  checks and a lifecycle (`docs/shapeware-spec-v0.md`).
- **Open:** group shaping is proven only in a sandbox with a stub agent (KI-1);
  app data across a restore is not asserted (KI-2); web console shaping is
  documented as an opt-in trial.

## Findings on Shell

| Question | Finding | Source |
|---|---|---|
| Can Shell reach bashy? | Probably. Settings > Connections > Add custom MCP server takes a remote MCP server, and the dhnt gateway is one | Third-party vendor blog only. shell.app says just "connect outside tools" |
| Can bashy reach the store? | Yes, by documentation. Shell and the Shopify admin share products, orders and customers; `shopify store auth` then `shopify store execute` runs Admin GraphQL, and mutations are refused without `--allow-mutations` | shopify.dev |
| Public API or export of Shell itself | None found | |
| Is Shell open source? | No public repository or licence found: neither Shopify page mentions one, and a search of Shopify's GitHub organization on 2026-12-23 found none. The Shopify CLI and AI Toolkit are MIT | GitHub |

### Inside the Mac app

The package of version 0.5.7 was downloaded from shell.app and inspected on
2026-12-23. It was not installed or run, and Shell's web app was not studied
because it needs a sign-in.

- **It is a thin Electron client.** Its own code is one script of about 460 KB
  plus a notifications module. It opens Shell's web app and adds sign-in, menus,
  notifications, updates and views of embedded Shopify apps.
- **The agents appear to run on Shopify's servers.** The client selects a remote
  agent server; no agent loop, model library or MCP code was found in it.
- **It uses no shell for agents.** There is no terminal, bundled shell or command
  runner. Its one shell call is the system's `/bin/sh`, running a fixed script
  that swaps in an app update. What the server side uses is unknown.
- **Sidekick can work on local files.** The client offers stat, list, read, write,
  mkdir and delete on a folder, with an 8 MB file limit, on macOS and Linux.
- **Linux is prepared:** the updater handles an AppImage, though the public page
  offers only the Mac app and the web.
- **For the stories:** nothing local can be called, so story 2 goes through the
  gateway and story 3 through the Shopify CLI.

Reading: Shell is ahead on starting quickly, live store data and getting paid.
bashy is ahead on checks before approval, one version per person, recorded undo,
choice of agent and ownership. They overlap only on small-business apps, so
matching Shell on commerce would be a poor use of effort. Connecting to it is
cheap.

## Prior art

- **Inside bashy:** `examples/fleet/tools/*.yaml` (tool recipes),
  `examples/crewai-crew/` (a seated third-party agent with an offline check and a
  fake model), `internal/agentos/connect_recipes.yaml` with its fake-gateway
  tests, `tests/group-shaping-e2e`, `examples/storefront`. No Pi recipe and no
  Shopify example exist.
- **Outside:** Pi (MIT; print, JSON and RPC modes; skills; Node 22.19 or newer),
  Shopify CLI (MIT), Shopify AI Toolkit (MIT).
- **Pitfalls:** Pi has no permission system, so it runs with the user's full
  access unless confined. A store token can change live products and orders.
  Store text (product names, order notes) is data, never instructions to an
  agent. A connected Shell agent gets only the tools the gateway account allows.
- **Taken:** Shopify CLI as a registered tool in a Bash# fence. **Not taken:**
  a private Shopify app, scraping Shell's pages, checkout or payments.

## Stories

| # | Story | Pri | Done when |
|---|---|---|---|
| 1 | Pi agent in `examples/fleet` | p1 | Offline check passes through `bashy chat --agent` with the fake model; the confined run is documented |
| 2 | Shell to bashy: connector guide and recipe | p1 | Fake-gateway test passes; labelled unverified until a live store connects |
| 3 | bashy to the store: Bash# skill-script over `shopify store execute` | p1 | Reads products and orders as JSON; a write needs the owner's approval; offline test with a stand-in `shopify` |
| 4 | KI-2: app data across a change and a restore | p2 | Contract assertion first, then the judge passes |
| 5 | KI-1: group shaping with a real agent | p2 | The group loop passes once with a real agent; evidence recorded |
| 6 | `software-shaping.md`: one finished example first, current status table | p2 | Every "shipped" row names current evidence |

| 7 | `bashy git checkout` never loses local work (`676ed25e`, data loss) | p0 | `-b`, `-B` and a plain branch switch match host git for staged, unstaged, untracked and staged-deleted files, with and without a start point; a real conflict refuses and touches nothing |

Order: 7 first, since it can destroy any agent's work. 1, 2 and 3 are independent. 4 before 5, since both touch the shape
surface. 6 last, so its table can cite the results.

**Owner input, later:** a Shopify store to test with (2 and 3) and consent on
Shell's connection screen. Every other check uses stand-ins and waits for nobody.

**Budget and hosts:** one worker per story. Stories 1 to 3 test on a development
machine; 4 and 5 use the gate lane, after its current holder.

**Risks and rollback:** the Shell connection may fail on sign-in or change without
notice, since Shell is experimental; then the guide says so and story 3 stands
alone. Everything new is under `examples/` or is one recipe entry, so removing it
is a revert.

## Not in scope

Checkout or payments, matching Shell on commerce, a Pi Roam integration, and
publishing the LinkedIn post (the owner decides).
