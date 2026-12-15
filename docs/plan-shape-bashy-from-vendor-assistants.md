# Plan: shaping bashy itself from vendor assistants, desktop apps and the browser

Owner, 2026-12-11: "start transitioning to test/using different vendor
assistants for shaping bashy ... instead of the current tui only." Status:
Sprint 846, after rc.52 ships (Sprint 838); then Sprints 841/842.

This plan covers only shaping **bashy itself** from front ends other than the
terminal. The surfaces and their tools are in `design-agent-ui-portal.md`,
`vendor-chat-gateway-mvp.md` and `client-setup-claude.md`; vendor facts in
`plan-vendor-integration-ranking.md`. How the owner's agents steer each other
(any agent as manager, supervisor or worker, through the fleet and meet rooms)
is the "Steering contract across the owner's fleet" section of
`design-agent-ui-portal.md`.

## The route (unchanged, Sprint 845)

Shape in `$BASHY_HOME/src/<repo>`, prove it with a gated local `src pr`,
propose it with `shape push --to fork`, and let the `sdlc` PR lane evaluate
and merge it. A vendor assistant, desktop app or browser is a front end: it
states the wish, sees previews and diffs, and gives the go; the work runs on
the person's outpost.

1. **Wish.** `shape_wish` names bashy's own src tree.
2. **Work on the outpost.** The shaping agent edits the tree on a topic
   branch and opens a local `src pr --test`.
3. **Review in the chat.** `shape_preview`, `shape_diff`, `shape_verify`.
4. **Go.** `shape_approve` merges the local PR; a second go proposes it
   upstream from the person's fork with a DCO line.
5. **Upstream.** The `sdlc` lane merges; the result shows in `today`.

## Gaps specific to shaping bashy (Sprint 846)

1. bashy's src trees as targets of the `shape_*` tools (they address apps
   today).
2. `shape push --to fork` reachable from the chat, the go recorded through
   `approve`.
3. The fork tier recorded from the chat with one go.
4. The front end recorded per shaped change (run record and PR evidence).
5. Vendor facts re-verified live (connector reuse in scheduled runs, write
   confirmations, tool-call limits).

The steering gaps (fleet identity for non-spawnable agents, the agents
directory, stories addressed to `@agent`, mid-task steering, leases, `delegate`
as a weave run) are G1-G8 of the steering contract, also in Sprint 846.

## Rounds

- **Sprint 846:** close the gaps; on the gate host with fake vendor clients,
  then live where the vendor allows.
- **Sprints 841/842:** each round shapes at least one bashy change end to end
  from each connecting front end; a blocker is filed as a gap with evidence,
  never worked around with the terminal.
- **Then:** the browser extension (shapeware epic, Sprints 828-831) as another
  front end on the same route.

## Acceptance

A bashy change shaped from a vendor assistant is merged upstream through the
`sdlc` lane with that front end recorded; and one sprint runs with every
escalation answered through a vendor assistant.

## Sprint manager from a vendor assistant (owner, 2026-12-13)

Owner: "I start Duet and ask it to be the sprint manager remotely, similar to
a TUI session. It serves as the sprint manager and uses MCP to manage and
deliver the sprint. The user experience is similar except for the
differences of the tools, not the results." And: a TUI calls the bashy CLI,
while Duet or Dots calls MCP over TaaS.

- **One set of verbs, two transports.** A terminal conductor runs
  `bashy sprint|weave|todo|...` on the outpost. An assistant conductor calls
  the same registered verbs as MCP tools over TaaS: the hosted gateway, the
  one inbound gateway check, then the person's outpost. Records, thread,
  evidence and scorecard are the same; nothing is reimplemented for MCP.
- **The outpost does the work, the assistant decides.** Workers, gates and
  merges run on the outpost and outlive any chat turn. The assistant takes
  the seat, makes the decisions, and reads results by reference.
- **Presentation differs, results do not.** A TUI shows each turn step by
  step. In the assistant the person sees "working: <step>" while a call
  runs, then one sprint card per turn (stage, stories, running workers with
  ETA, needs-you, last decision, what changed since the last turn). The same
  card is in today.
- **Consent stays with the person.** Non-delegable atoms (release promote,
  owner go) reach the person through approve in either case.

Stories (Sprint 846, on top of G9 fleet identity 4ca3b34c, G11 verb effects
cf306bca, G13 lease per party 9f68ae6b, G7 supervisor 419eba23, G8 pilot
cf385e20): G17 kick-off 642751cb, G18 long-running verbs d9b06433, G19
working + card 7c474639, G20 continuity between turns f22bedb5, G21 e2e
parity 8ad57e3d. G21 is the acceptance: the same fixture sprint, driven once
through the CLI and once by a fake Duet client over MCP/TaaS, gives equal
results.

## Split and focus (owner, 2026-12-15)

Sprint 846 held twenty stories. On the owner's instruction it was split in
three, and the first two parts are aimed at the two groups the members'
directory serves (Sprint 886): computer science students who shape apps,
and funded startups who look for them. The order of assistants follows
`research-ai-tools-students-startups-2026-12.md`: ChatGPT and Codex first,
then Claude, then Gemini.

**General, not special-cased (owner, 2026-12-15).** Every feature here works
for any member and any team. Nothing is coded, named or gated for one kind
of member: no such role, field, flag or branch.

- **Use cases, all still supported:** CS students; funded startups; small
  business owners; solo creators such as an influencer with followers; a
  small shop for an artisan's work. None is dropped, and the list is not
  the limit of what dhnt bashy supports.
- **Current focus:** CS students and startups. Focus means their workflow
  is the one made to work first and made to work smoothly from start to
  finish: it sets the order of work, who is in the seed and the test
  scenario. It changes no feature and removes no other use case.

| Sprint | Part | Stories | Goal items |
|---|---|---|---|
| 846 | A member shapes a bashy change from the assistant they already use | 6 | G1, G3 to G6, G12 |
| 887 | A request reaches a member's agent: addressed task, claim and answer on the pull route; the agents view | 5 | G9, G10, G13, G15, G16 |
| 888 | A vendor assistant as sprint manager and supervisor | 9 | G7, G8, G11, G14, G17 to G21 |

Sprint 888 is the owner's own way of working, not something either group
needs in order to list or to find. It runs after the other two.

Goal items keep their original ids. Nothing in the sections above changed;
they describe all three parts.
