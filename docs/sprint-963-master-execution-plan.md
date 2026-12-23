# Sprint 963 master execution plan: name it, call it, find it

Date: 2026-12-23. Status: approved by the owner, in backlog, not started.
Starting needs the owner's go and a named manager. Replaces Sprints 923, 927
and 954, which are closed as superseded.

## Context

Sprints 923 (apps bridge, 13 stories), 927 (its follow-up, 3) and 954 (agent
society, 13) are all in backlog, with no manager and no code started: 29
stories. They plan general systems before anything has been used: a bridge
standard for every app category, and a twelve-part agent society. This plan
keeps the smallest set a person or agent can use, sends the rest to the
backlog with nothing lost, and closes the three old sprints as superseded.

**New sprint:** "Name it, call it, find it: bashy:// references, one-request
Google Meet, agents findable by name"

**Goal:** an agent can name any bashy record with one link and open it, start a
Google Meet and invite someone in one request, and find which agent offers a
skill.

## The MVP: 5 stories, 15 points

Existing stories are kept (same ids and history), with their text cut to this scope.

| # | Story | Pri | Pts | Needs | Delivers | Cut from the original |
|---|---|---|---|---|---|---|
| 1 | `b45997110dda` reference contract | p1 | 2 | - | `bashy/shapeware/ref-uri/` (`CONTRACT.md`, `dag.md`), failing for the missing behaviour | gate, launch and multi-segment app id assertions |
| 2 | `bc41aabac29a` refer and open | p1 | 5 | 1 | `bashy refer REF` prints the full link; `bashy open URI` returns the record as data and starts nothing | `--launch`, posting to a room, bridge-role addressing, multi-segment app ids |
| 3 | `0a43a3c5ff82` Google Meet verb | p1 | 2 | - | `google meet-create` returns a Meet link | Jitsi, the bridge contract, `bridge check` |
| 4 | `4cb29b349729` one-request Meet | p1 | 3 | 3 | one Bash# skill-script: create the call, open it here, send the link by `bashy chat send` | launch role, wrapping the invitation in `bashy://` |
| 5 | `1dbb9042f71f` find the agent (AS.04) | p2 | 3 | - | `bashy directory search` names the agent behind each offer | binding history, publishing without an app, price and availability search |

Three independent lanes: **1 → 2**, **3 → 4**, **5**. If the budget is short,
story 5 leaves first.

**Effort:** 60 agent-minutes by the repo's points table, 28 on the longest
lane. Review, the judges and any rework come on top and are not measured.

## What inspection found that shapes the work

1. **`@X` means a host today.** `ParseLocator` (`yoke/pkg/core/ref/locator.go`)
   reads an unkeyed scope as `ScopeKind: "host"`, but the 923 plan maps
   `bashy://ana/todo/x` to `todo:x@ana` and says WHERE is never a host. Story 1
   adds a keyed scope, `todo:x@owner:ana`. Existing `@host` meaning is unchanged.
2. **`open` is also a macOS command.** `bashy open` is a front-door verb only;
   plain `open` inside the shell must still reach the system's. Story 1 asserts it.
3. **Adding an agent name to the signed listing would break older readers.**
   The signature covers the whole record, and `SearchDirectory` fails the entire
   search on one bad signature. The public card already carries
   `AgentEntry.Name`, so story 5 reads the name from there: no wire change and
   no hosted release.
4. **Meet should need no new permission.** The `google` tool already asks for the
   Calendar events scope, and a Calendar event can carry a Meet link. Story 3
   confirms this in Google's documentation before coding.

## Story detail

**1. Contract.** Assert: full and short forms round-trip; closed kind table wins;
`app/COMMAND/ID` always valid; files form unchanged; a hostile-input table (user
part, query, fragment, encoded slash, `..`, control characters); `ref.Parse`
and `Ref` unchanged. Note the experimental tier in
`bashy/docs/release-roadmap-and-versioning.md`.

**2. Refer and open.** Extend `ParseLocator`; resolve through the registry in
`bashy/internal/agentos/refs.go`; files links go to `sharedfiles.ParseTarget`.
Another person's reference is **refused with the fix**, never fetched: gated
cross-owner opening belongs to Sprint 955. Yoke is pushed first, then the bashy
pins, including `optional/go.mod` and `yoke/go.mod`.

**3. Meet verb.** In `bashy/examples/google/google.bsh`, beside
`calendar-create`: insert an event with a conference request, re-read it if the
link is still pending, support `dry_run`, and add no attendees so Google sends
no mail. Test in `test_e2e_loopback.py` with its fake API.

**4. One request.** Found from "open my Google Meet and invite NAME". Checks the
recipient first (`bashy chat recipient`), accepts only
`https://meet.google.com/` links, and passes the link as an argument, never
through a shell. With no desktop it returns the link as data. If sending fails
after the call exists, it reports the link and the retry and creates no second
call. Test: two fake owners in `bashy/tests/circle-chat-e2e` (`native`).

**5. Find the agent.** After verifying each listing, read its public card with
the existing profile client and match offers to agents by skills and terms.
Return `agents: [{name, skills, terms}]` beside today's fields. Identical
offers return every match; an unreadable card or no match returns the listing
with the name marked unresolved. Names come from the unsigned card, so they are
labelled that way. Test: two agents of one sponsor found separately, one
withdrawn, private cards never shown.

## Triage of the other 24 stories

| Destination | Stories | Why |
|---|---|---|
| **Accept as delivered** (1) | `3caee51e` AS.01 survey | `docs/research-agent-society.md` exists and its evidence is on the 954 card |
| **Move to Sprint 955**, p2 (1) | `e0a54167` gated, metered open | 955 owns access across owners and already names this story |
| **Backlog p2** (3) | `1c0bf9e1` links in pages · `b4977924` AS.02 sponsorship and lifecycle · `c9b7b517` AS.08 hiring | the natural next steps once the MVP is used |
| **Backlog p3: bridge** (7) | `6e91c72e` bridge contract · `867eff48` bridge new/check · `03a8fbac` launch role · `e843e40e` other rods · `5aeab993` venues and jump · `7a647c9c` calls in today, notes · `f98e8319` offered rod | a standard is worth writing when a second app needs it |
| **Backlog p3: 927** (3) | `dd5b67c1` desktop handler · `7a2b3a1f` https twin · `ce2267b8` one files parser | needs real desktops or a hosted release; the parser cleanup changes nothing users see |
| **Backlog p3: society** (9) | `6802dc4e` AS.03 · `d6735249` AS.05 · `c3fc3dbe` AS.06 · `d1656ddb` AS.07 · `578d345f` AS.09 · `7fc03f0b` AS.10 · `dcaa07b2` AS.11 · `9ce85748` AS.12 · `45a80ad5` AS.13 | needs hosted enforcement or real users first; AS.05 and AS.09 overlap Sprints 928 and 939 |

## Prior art

Reused, not repeated: the survey of outside apps, link schemes, licences and
link-handler pitfalls in [plan-apps-bridge-and-bashy-uri.md](plan-apps-bridge-and-bashy-uri.md)
(stories 1 to 4), and of agent directories, A2A cards and reputation in
[research-agent-society.md](research-agent-society.md) (story 5).

- **Inside bashy:** the ref grammar and registry, the `google` tool, named chat,
  and the signed directory and public cards. Each story extends one of these.
- **Taken from outside:** the app link scheme pattern, as an idea. No external
  code is imported.
- **Pitfalls covered:** link text reaching a shell, a link that acts when
  opened, a hostile join link, private cards leaking through search.
- **Still to check at the source:** the Meet link on a Calendar event and its
  permission (story 3, before coding).

## Rules for the sprint

- Start every story on current heads and check who else is active.
- The contract (story 1) lands before the code that satisfies it.
- Each story closes on its own tests. The `agent-identity` judge runs once, on
  the final pins, and is recorded for stories 2, 4 and 5.
- A larger idea found on the way becomes a backlog todo.
- Sprint 955's p0 security story (`769054bf640b`) outranks this sprint.

## Acceptance

Automated; fakes only, no real account or person:

- `bashy dag -f shapeware/ref-uri/dag.md test` passes, and a reference printed
  by `refer` opens the same record.
- One request creates one fake Meet, and the second fake owner reads the same link.
- Search tells two agents of one sponsor apart.
- Touched package tests pass, and `agent-identity` (source, build, test) runs
  once on the final pins, covering stories 2, 4 and 5.
- `bashy mod drift` is clean for the touched modules.
