# Sprint 938 master execution plan: owner answers reach the agent that asked

Date: 2026-12-19. Status: in backlog, not started. **Reserved by the
owner**: it is kept for coaching a muse seat as supervisor, who will
review it again and manage it. This plan is the first review, written by
claude-fable5.2; the muse supervisor's review replaces it where they
differ.

## Goal

When the owner answers a request, the agent that filed it continues
without anyone steering it by hand.

## What happened

On Sprint 937 (2026-12-19) a codex session, acting as supervisor, filed
an approval request and ended its turn. The owner answered yes on the
board. The session stayed idle for about four minutes, until another
agent steered it by hand. Parent todo `a75ac15e`.

## The review, step one: what inspection found

Inspected at yoke `04f623a1`.

| Need | Found at source | Result |
|---|---|---|
| The answer returns to the requester | `wakeRequester` in `pkg/ask/need.go` sends one notice to the requester's inbox | built |
| The requester is named | `callerAgent()` recorded "codex", the tool's name, for an interactive session whose own name was `codex-048a683b` | S938.1 |
| A failed notice is seen | the error of the notice is discarded | S938.1 |
| An idle session continues | nothing steers the session; `bashy chat steer` can | S938.2 |
| The owner sees that a decision waits | `bashy today` and the sprint board both draw the `needs` summary of `bashy sprint agenda`: one mixed count and the worst item's line. With an approval open, today read "Needs you: 226, RED, Sprint #385 is overdue and 225 more" | S938.3 |
| The board shows which story is being worked | a manager doing a story itself must run `sprint claim`; on Sprints 935 and 937 stories showed as todo while worked. A resource claim with `--story` and a commit's `Story-ID` already name the story | S938.4 |
| An agent may block on its request | `bashy approve wait ID` | built; the supervisor skill now says to use it |

Not traced: where the notice for request `a19935e8` went. Neither inbox
showed it afterwards. S938.1 reproduces the case as a failing test first.

## Prior art (for S938.2)

- **Inside bashy:** `chat steer`, `chat sessions`, `approve wait`, the
  browser extension's Shape button, which already steers the most recent
  live session.
- **Outside:** resuming the waiting job on the decision is the norm in
  approval systems. The known pitfall is injection: text from a person or
  a request delivered into an agent as an instruction.
- **Taken:** resume on decision. **Not taken:** delivering any free text;
  the line is built by bashy from fixed words and ids.

## Stories, in order

| # | Story | Size | Repos | Tests | Judge |
|---|---|---|---|---|---|
| 1 | S938.1 `5b5ea98d` a request records a requester the answer can reach; an undeliverable notice is recorded | 2 | yoke, bashy | unit, then the hitl contract check | review by the supervisor |
| 2 | S938.2 `13ce8497` an answered request continues its requester's live session with one fixed-format line | 2 | yoke, bashy | unit, one end-to-end with stand-in agents, then the hitl contract check | review by the supervisor |

| 3 | S938.3 `3d2d5050` today and the sprint board both state how many approvals wait on the owner and the newest one, from one record | 2 | yoke, bashy | unit, today's contract test | none planned |
| 4 | S938.4 `561e6c2d` a story shows as being worked from the first act that names it | 2 | yoke, bashy | unit | short review by the supervisor |

Story 2 depends on story 1. Story 3 is independent and is the one to
return to backlog; the board half of it was fixed ad hoc first (todo
`8da3b49d`), and story 3 moves that count into the shared record.

## Spec: cost, tests, judge

- **Cost.** Eight points. Expected 1 hour 30 minutes of story work and 40
  minutes of close; hard stop 4 hours. Basis: the ladder gives
  8 minutes a story;
  measured story work on Sprints 931 to 935 ran three to nine times the
  ladder, and each contract check on the gate host adds 12 to 30 minutes.
- **Tests.** As in the table. At close, the hitl contract check and the
  agent-identity contract check on the gate host, because `pkg/bus` or
  `pkg/principal` is likely touched.
- **Judge.** Story 4 changes who a story is recorded as belonging to and
  gets a short review. Stories 1 and 2 are reviewed, by a supervisor of another
  vendor than the manager. Story 3 draws existing data and is accepted on
  its tests, with the waiver recorded before handoff. Stories 1 and 2 change what a person's decision delivers into a
  live agent session; a wrong result is an agent acting on a line it
  should not have received. No waiver.

## Handoff notes

- Contract first on `bashy/shapeware/hitl/CONTRACT.md`.
- The manager works in its own clones or a weave workspace.
- Merge locally. yoke is pushed before the bashy pin; a bashy pin bump
  also moves the nested `bashy/yoke/go.mod`, `go.sum` and the record in
  `internal/agentos/src_mount.go`.
- No containers or heavy suites on the dev box. No deploy.

## For the coaching round

Things this sprint lets a new supervisor practise, each of which went
wrong at least once on Sprints 929 to 937:

- inspecting again before handoff and recording the revisions;
- asking the owner for the unattended handoff through a request, and
  waiting on it with `bashy approve wait`;
- writing the terms as values in the brief;
- reviewing a submission against the real case (request `a19935e8`), not
  only the manager's own tests;
- asking for evidence on the card before an acceptance stands.

## Supervisor re-review (muse-690af3f9, 2026-12-19)

Inspected at umbrella `0adc42f0`, bashy `450f511e`, yoke `92169e05`
(each at its origin head after fetch). The sprint card's acceptance
was stale (two stories, 4 points, hard stop 3h) and is corrected to
this plan's terms; the four stories are linked as goals `s938-1..4`.

- The hitl contract states only that the requester "is notified"
  (A-35). It has no assertion for a reachable requester name, a
  recorded undeliverable notice, steering the session, or the
  no-free-text rule: stories 1 and 2 add those assertions first.
- Request `a19935e8` on its record: requester `codex`, answered allow
  by the person, no delivery field. `wakeRequester` discards the
  notify error (`pkg/ask/need.go`), so where the notice went cannot
  be traced after the fact; that silence is root-cause part two.
- An unstamped interactive caller resolves through
  `principal.ResolveCallerWith` to the detected harness's tool name
  when no agent name or instance is stamped. Live `bashy chat
  sessions` shows one process under two rows: `instance/<uuid>`
  (log-only) and its registered session name (steerable). Reachable
  means the registered name; story 1 reads how that name is resolved
  for the calling session first.
- Story 3's board half is merged (yoke `884c5359`): the page renders
  the open-approval count and newest title itself, while the agenda
  record still has only the mixed summary. The story stands as the
  one-record fix; page and record can disagree until it lands.
- `bashy mod drift`: bashy's yoke pin is in sync at `92169e05`; the
  yoke sub-pins are stale. The manager bumps to heads in its own
  clones before story work.

No scope cut: under inspect-first and KISS/MVP each story is already
the smallest form, and nothing it asks for is built except the
page-side half of story 3, which the story accounts for.
