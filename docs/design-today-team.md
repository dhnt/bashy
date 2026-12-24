# Design: Today and Team, one page for a person to work with their agents

Design of 2026-12-24 for Sprints 975 (Team) and 976 (Today). Backlog: nothing
here is released yet.

## Need

A person has no single place to talk to their agents, see what needs them, and
set up or steer the team. Agent request and dispatch exists
([design-fleet-dispatch.md](design-fleet-dispatch.md)), but no local command
requests a worker by name. Most parts exist and are not connected.

## Owner decisions (2026-12-24)

1. The word is **member**. `genie` stays the name of the agent tool.
2. The page is **Today**. The present landing page stays as **Apps**.
3. Chat on Today is a deliberate exception to the rule of 2026-12-14 that
   nothing else is added to Today.
4. The assistant is a member, shown as "Assistant" until the person names it.
5. Only the steward is always warm. The assistant starts when the chat is used
   and stops when idle.
6. Today becomes the default page only after the owner has tried it.
7. Every operation of Today and Team has a command with `--json`, and MCP with
   it. The page is one view of that data.

## Model

| Term | Meaning | Exists as |
|---|---|---|
| Agent | fixed tool:model pair | fleet catalog |
| Member | stable id, nick, inbox; its tool:model may change | `bashy agent` |
| Seat | place in the chain of command | `yoke/pkg/team` |
| Session | one running terminal of a member | agent pool, room card |

- Team is who, and lasts. A sprint is the work; it borrows members and returns
  them.
- Each lease starts a fresh session. Id and inbox carry over. One lease per
  member. A changed model applies from the next session.
- The assistant talks to the person; the steward runs the host. Neither can
  give an approval reserved to the person.

## Team (Sprint 975)

- **A1** lease a member by name or band, as manager or worker, and release it.
- **A2** `bashy team init` proposes a default team from the signed-in tools and
  writes it after one approval. A rerun keeps the person's changes. It never
  turns on unattended approvals.
- **A3** one team record, `bashy team show --json`, read by the CLI, MCP and
  both pages.
- **A4** steering follows the chain: a person steers any member, an agent only
  members below its seat. A refusal names the command to use instead.

## Today (Sprint 976)

- **B1** chat with the assistant by role in the existing Meet direct room, so
  the history survives a model change.
- **B2** the frame: header, status line and chat are core console code. The
  feed stays the person's own shaped `examples/today`, isolated so that it can
  neither read the chat nor send as the person. Chat is never in the
  `dhnt.today/v1` record and is absent from the hosted copy.
- **B3** the Team page: tree, bench, add, edit, retire, and open to watch and
  steer. It reuses the existing agents part; writes run the same code as the
  commands.
- **B4** the default page setting: `apps` (shipped) or `today`.

On a narrow screen the feed comes first, Needs you on top, then the chat.

## Contract and checks

Rules and one assertion per case come first, in the chain-of-command surface
and a new Today chat surface in bashy `shapeware/`. The cases that must keep
working are included: an attended session, a dispatched worker, steward duties,
a handoff to a band and the outpost's own services. The end-to-end check uses
a sandbox home and fake agents and needs no person.

The pages take the owner's session and a same-origin request, socket upgrades
included. The Team page and the chat are outside the default scope of a paired
device.

## Prior art

Searched 2026-12-24 from search summaries; check a licence at its source before
taking code. Inside bashy: Today, the Steward window, Meet direct rooms, the
roster, the chain, the agent pool and the dashboard console, all reused.
Outside: Paperclip (agents with title and manager; the tree idea is taken),
Agent Dashboard and Crewly (click a session for its terminal), Gas Town
(lasting identity, disposable session). Known pitfall: other web pages reaching
a local agent server; loopback alone is no protection. No outside code and no
new dependency is taken.

## Not included

Typing into the terminal from the browser, remote chat or attach, changing a
running session's model, member memory, teams across outposts, a hosted deploy.
