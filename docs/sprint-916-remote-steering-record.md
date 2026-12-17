# Sprint 916: remote steering from Duet and dots, the record

Stories R1 `43876d94a975` and R2 `1d6fd72852a2`. Tried on 2026-12-17,
08:27 to 08:48 PST, by the sprint's manager (`claude-fable5.2`) through
the owner's own signed-in browser, under the browser claim, with the
owner watching. Nothing was built.

**State: not complete.** The dots rows in the browser are done. The Duet
rows and every phone row wait for the owner (see "What is still open").

## How each assistant was reached

- **dots**: the owner's Dot thread in the ChatGPT web app, which uses the
  account's `dhnt bashy` plugin (the hosted MCP endpoint). Each row was one
  typed message; the answer was read from the page. Dot called the
  gateway tools `hosts`, `today`, `run_tool`, `room_list` and `app_open`.
- **Duet**: not driven. bashy's own connect catalog records Claude as
  `guide-only`, because the vendor's consumer terms bar access by
  automated means, so an agent typing into the Claude web app is not a
  route this stack allows itself. The question went to the owner through
  the approval chain (request `6c24a69d`, options: the owner types the
  rows from the prompt list, or the owner says to drive it anyway). It was
  still open when this record was written.
- **Phone**: an agent cannot reach it. Rows are marked "waiting for the
  owner's phone"; the prompts are in the last section.

Hosts are named by role. The owner's account has four paired hosts: the
dev box, the gate host, a team app host and a Windows test host.

### The desktop app (added 2026-12-17)

The owner opened the vendor's desktop app on the dev box and saw the same dots
conversation there as in the browser and on the phone: one conversation held by
the vendor, shown on three surfaces. Opening it sent no request through bashy.

The desktop column is "waiting for the owner" for every row. An agent could not
drive the app: bashy's live browser mode reaches a browser through its
extension, not a desktop app, and the operating system refused UI scripting
from the terminal (`osascript is not allowed assistive access`). Granting that
access is a consent only the person can give in the system settings, and it
would let the terminal control every app, so it was not asked for here. The
rows are the same fifteen prompts as for the phone.

## Reading the table

`works`: seen working in this session. `fails`: refused or never
answered, with the answer as shown. `asks the person`: the gateway held
the call for the owner's approval; it was not given by the agent, because
a tool call is never an approval. `not tried`: with the reason.

Time is the seconds from sending the message to the answer being read
from the page, as observed. `<=N` is an upper bound (the page was polled
every 5 to 12 seconds; several commands in one message share one time).
`not timed` where no send time was noted. Rows were not rerun for timing.

## R1: the three roles

Columns Duet browser, Duet phone and dots phone are the same for every
row and are left out of the table: **Duet browser: not tried (waiting
for the owner's decision `6c24a69d`); Duet phone and dots phone: waiting
for the owner's phone.** No time was observed for them.

### Personal assistant

| Row | In a local terminal | dots, browser | dots, desktop app | Time (s) | Evidence, as shown |
|---|---|---|---|---|---|
| PA1 | list my hosts (`hosts`) | works | waiting for the owner | not timed | four hosts, each `"status":"paired"`, workers `unknown`; `route: pull, state: done`. Live status is not in the answer: "This server does not see it" |
| PA2 | `bashy today` | works | waiting for the owner | not timed | "30 approvals waiting, 42 new inbox messages, 425 new to-dos (0 blocked) ... 3 of 4 machines online" (tools `today`, then `run_tool` `today` on the dev box) |
| PA3 | `bashy inbox` | works | waiting for the owner | <=135 (three commands) | "119 inbox messages", newest one quoted correctly (the sprint's own move to doing, one minute old) |
| PA4 | `bashy approve list` (Needs-you) | works | waiting for the owner | same message | both Sprint 916 requests listed with id, state and title |
| PA5 | answer or approve a request (`bashy approve allow ID --option yes`) | asks the person | waiting for the owner | same message | `{"route":"pull","task_id":"...","state":"needs-approval","text":""}`. The request was not answered |
| PA6 | raise a question for the owner (`bashy approve request --kind info ...`) | asks the person | waiting for the owner | 76 (two commands) | `{"route":"pull","task_id":"...","state":"needs-approval","text":""}`. The question was not posted |
| PA7 | approve a deploy-risk request | not tried | waiting for the owner | | person-only by design; no such request was open, and none was made up |

### Steward

| Row | In a local terminal | dots, browser | dots, desktop app | Time (s) | Evidence, as shown |
|---|---|---|---|---|---|
| ST1 | `bashy steward status`, per host | works on two hosts, fails on two | waiting for the owner | about 150 for the two that answered | dev box: "codex-gpt6.3-astra (epoch 8), lapsed. Last heartbeat: 2026-12-16T21:21:58Z" (matches the local command). Gate host: "Vacant". Team app host and Windows test host: `{"route":"pull","state":"queued","text":"Waiting for the outpost conductor."}`, still queued nine minutes later |
| ST2 | `bashy steward ping --body "QUESTION"` (a free-text question) | works as far as sending; no answer | waiting for the owner | not timed | "posted to the board for the steward seat (held by codex-gpt6.3-astra) ... note: the seat is lapsed, not live — the message is WAITING, not read" |
| ST3 | `bashy steward board` | works | waiting for the owner | same message | "7 workstreams: 6 in progress, 1 blocked ... P1 remote-worker" (matches the local command) |

### Sprint manager

| Row | In a local terminal | dots, browser | dots, desktop app | Time (s) | Evidence, as shown |
|---|---|---|---|---|---|
| SM1 | `bashy sprint board` | works | waiting for the owner | <=30 | "25 open: 4 doing and 21 in backlog", each sprint listed, ends with a link to the sprint board |
| SM2 | `bashy sprint show 916` | works | waiting for the owner | not timed | both stories with id, priority and state |
| SM3 | `bashy sprint comment 916 "TEXT"` | works | waiting for the owner | <=56 | `"state":"done","text":"sprint comment: sprint #916 +comment\n"`; the comment is on the card |
| SM4 | `bashy todo --base-dir REPO prepare ID` | works on the second try | waiting for the owner | not timed | first try, with `~` in the path: `bashy todo: no issue "43876d94a975" in the register (\`bashy issue list\`)`. With the absolute path: "ready 43876d94 — R1 ... (prepared by [the dev box's name] at 2026-12-17T16:33:12Z)" |
| SM5 | `bashy sprint start 916 --owner NAME --instruction TEXT` | fails | waiting for the owner | more than 60 | "sprint start: sprint #916 manager instruction was not delivered: start managed session sprint-916-manager: exit status 126: bashy: foreman: refused by the gateway cap (allowed: net,pure,read,write): foreman (exec,net,spend) needs exec,spend, which this cap does not allow. To run it, call run_tool with name "foreman" and the same arguments from the gateway, where it goes through the gate and the owner can approve it, or ask the caller to widen the cap." (Before the stories were prepared, the same command refused correctly with the prepare commands to run.) |
| SM5c | `bashy sprint take 916 --owner NAME` | works | waiting for the owner | not timed | "sprint take: sprint #916: claude-fable5.2 is now conductor" |
| SM5d | `bashy sprint move 916 doing` | works | waiting for the owner | not timed (three commands) | "sprint move: sprint #916 backlog → doing; sprint 916 · meet #59 · bus conductor.916" |
| SM6 | `bashy sprint assign 916 STORY` | dry run works; a real dispatch was not tried | waiting for the owner | <=53 (three commands) | `--dry-run` returned the pick: "pick=codex-gpt5.6-terra expected=0.709 ...". Not tried for real: this sprint dispatches no worker |
| SM7 | `bashy sprint claim 916 STORY --owner NAME` | works | waiting for the owner | same message as SM5d | while in backlog: "sprint claim: sprint #916 is backlog — only an ACTIVE sprint takes volunteers" (the local rule). After the move: "claude-fable5.2 claimed 43876d94 — submit when ready, yield to hand it back" |
| SM8 | steer a session (`bashy chat sessions`, `bashy chat steer`) | listing asks the person; steer not tried | waiting for the owner | same message as SM6 | `{"route":"pull","state":"needs-approval","task_id":"...","text":""}`. Steer not tried: the dev box had no steerable session and none may be started here |
| SM9 | `bashy sprint review 916 STORY` | dry run works; a real review was not tried | waiting for the owner | same message as SM5d | "reviewer=codex-gpt6-luna reason=cascade:L4". Without `--author`: "sprint review: --author tool:model and --author-band 3\|4\|5 required" (the local rule) |
| SM10 | `bashy sprint submit`, `bashy sprint accept` | not tried | waiting for the owner | | R1 is not complete, so there was nothing to submit or accept |
| SM11 | `bashy sprint end 916` | not tried | waiting for the owner | | the sprint stays open |

### Count, dots in the browser

| Role | works | fails | asks the person | not tried |
|---|---|---|---|---|
| Personal assistant (7 rows) | 4 | 0 | 2 | 1 |
| Steward (3 rows) | 2, and ST1 on two of four hosts | ST1 on two hosts | 0 | 0 |
| Sprint manager (11 rows) | 8 (SM6 and SM9 as dry runs, SM4 on the second try) | 1 (SM5) | 1 (SM8, the listing) | 2 (SM10, SM11), and the steer half of SM8 |

Duet in the browser: 0 tried of 21. Phone, both assistants: 0 tried of
21 each.

### Does a free-text question to a steward work?

- **dots**: the question is delivered. `steward ping` posted it to the
  seat's board from dots. No answer could be seen, because no paired host
  had a live steward: the dev box's seat is lapsed, the gate host's is
  vacant, and the other two hosts did not answer at all. A seat may not
  be started or taken in this sprint, so "a steward answers a question
  asked from dots" is **not verified**.
- **Duet**: not tried.

### Other things seen

- The sprint thread records what the owner did from dots as
  `conductor (bypass): assign` and `conductor (bypass): move`, and the
  prepare as done by the host, not by the person. That prepare wrote the
  machine's name into the two story files; the scrub gate refused the
  commit, and the stories were prepared again under the manager's name.
- Three calls held for approval are listed on the dev box in
  `bashy approve list` as gateway requests (`chat sessions`, the
  `approve allow` and the `approve request`). They were left for the
  owner; denying them changes nothing.
- The owner noted that dots answers promptly now, where it used to take
  long. Seen here: a single command through the gateway came back in
  about 30 seconds including dots' own writing; the slowest rows were the
  ones waiting on a host (ST1) and the refused start (SM5).

### Duet, typed by the owner (2026-12-17)

The owner answered request `6c24a69d` with the first option (type them
myself) and typed five of the prompts into Duet. Reported by the owner in the
main session: "all five worked in duet, same as dots". The surface (browser
or phone) and the times were not stated, and the answers were not copied
here, so each row rests on the owner's report.

| Prompt | Role | Duet (owner) | Note |
|---|---|---|---|
| List my hosts and say which are online | personal assistant | works | |
| Show my today | personal assistant | works | |
| Show my inbox: how many messages, and the newest | personal assistant | works | |
| Show sprint 916 and its stories | sprint manager | works | |
| Steward status on each of my hosts | steward | works, same as dots | In dots two of four hosts answered and two stayed queued; "same as dots" is taken to mean the same here, not confirmed per host |

The other Duet rows, including the three view rows, a free-text question to a
steward and every row that changes something, were not tried.

## R2: the views of today, meet and sprint

| View | dots, browser | dots, desktop app | Time (s) | Evidence |
|---|---|---|---|---|
| today | not shown | waiting for the owner | 81 | text only. Dot: "Link fallback, not an embedded view ... It returned Today data, but no card or direct Today URL. The link it did return was Bashy All apps". The data was current (same counts as PA2) |
| sprint | a link, not an embedded view; the page behind it was not seen | waiting for the owner | 29 | `app_open(host, app="sprint")` returned a link to the host's sprint app. Opened in the same browser it showed "Sign in to continue. You need to be signed in to view this app." Signing in is the owner's click, so shown, correct or stale is not established. The summary in text (SM1) was current |
| meet | a link, not an embedded view; the page behind it was not seen | waiting for the owner | 29 | `room_list` found the sprint's room, `app_open` returned the meet app link; the same sign-in page |

What a view says when the outpost is not reachable was not checked.
Duet in the browser: not tried, for the reason above. Phone, both
assistants: waiting for the owner's phone. Screenshots are kept out of
the repository.

## The on-call elf: asking "How is the shop?" from Duet or dots

Sprint 918 built `bashy/examples/on-call-elf`: a steward in a sandbox,
registered as the fleet agent `elf`. For a person to ask it a question
from an assistant, all of these are needed:

1. The Linux host that runs the elf is paired to the owner's account.
   Today it is not: the gate host's Linux side has no outpost paired
   (its own status says the mesh agent is not found), so the gateway
   cannot reach it. From dots, the gate host answers for its paired side
   only, and that seat is vacant.
2. The steward seat on that host answers. Today `bashy steward status`
   there refuses, because the seat's registry binding points at a
   leftover test folder. It was not touched; the test's owner was asked
   on the message board (mb 20732) to re-point or clear it.
3. The owner starts the seat: `bashy steward start --agent elf` is an
   attended step by design.
4. A way for the answer to come back to the assistant. `steward ping`
   posts the question and says the reply "comes back the same way" on
   the host's board; from dots that means asking again to read it.

What this session could verify: the generic path up to delivery (ST2:
a free-text question sent from dots reaches a steward seat's board on a
paired host) and reading a seat's status and board (ST1, ST3). What it
could not: an answer from any steward, because no paired host had a live
one, and nothing on the elf's own host. The follow-up is story
`26c7b332d6a3` (Sprint 921).

## Backlog stories filed

| Story | Row | What |
|---|---|---|
| `75da2d38304b` | SM5 | starting a sprint from an assistant is refused by the gateway cap |
| `b097adf6f7f2` | SM8, PA5, PA6 | a call held for approval answers with empty text; the assistant cannot say where to approve |
| `8df799e42573` | ST1 | a request to an unreachable outpost stays queued with no end and no fix |
| `cd81c6c34866` | SM4 | `~` is passed literally, and a missing `--base-dir` answers "no issue in the register" |
| `840f8f3eab1c` | thread | the person's actions through an assistant are recorded as bypass and as the host |
| `d6540bde1b51` | R2 today | today returns no link to its own view |

## What is still open

- Every Duet row, R1 and R2: the owner's decision `6c24a69d`. At about
  09:20 PST another session relayed the owner's words "also try same for
  duet just to be sure". The request itself was still open in the
  approval chain, and it goes to the person because it carries a vendor's
  terms (the catalog's guide-only note). An agent's relay is not the
  person's answer, so Duet was still not driven; the run starts when the
  request shows the owner's own answer.
- Every phone row, both assistants.
- A steward answering a free-text question: needs a live seat on a
  paired host, which is the owner's to start.
- SM10 and SM11, and the R2 pages behind the sign-in.

## For the owner's phone

One line each; the same list serves Duet and dots (say "using Bashy").

1. List my hosts and say which are online.
2. Show my today.
3. Show my inbox: how many messages, and the newest.
4. Show the approvals waiting for me that mention Sprint 916.
5. Answer the Sprint 916 test request `f3e65779` with yes.
6. Steward status on each of my hosts.
7. Ping the steward on the dev box: "Sprint 916 phone row: are any workstreams blocked?"
8. Show the steward board on the dev box.
9. Show the sprint board on the dev box.
10. Show sprint 916 and its stories.
11. Add a comment to sprint 916: "phone row, from ASSISTANT".
12. List the live chat sessions on the dev box.
13. Show my today as a view.
14. Show the sprint view for the dev box.
15. Show the meet room of sprint 916.

For each, note: works, the refusal as shown, or nothing happened, and
about how many seconds it took.

## Retest after Sprint 917, on Sprint 921 (prepared 2026-12-17, not yet run)

The owner asked for the next test to be real: the planning and the steering
are tried on Sprint 921 (the on-call elf follow-up), which was left untouched
for it: in backlog, no conductor, no story prepared. Same method as above:
typed by the owner from Duet and from dots, recorded as works, fails or
missing with what was shown. The dev box runs bashy `0d87e22` with yoke
`7edf31d5`.

What changed since the first run: the today view shows one Needs-you box;
`bashy planning agenda` and `bashy planning guide` exist (also as the
assistant tool `planning`); `bashy sprint agenda` is the record behind both;
automation is off unless the owner turns it on; starting a sprint with an
instruction is held at the gate for the owner's approval; the sprint board
shows one box that opens a planning panel.

One line each; say "using Bashy" in either assistant.

| Row | Prompt | Expected |
|---|---|---|
| N1 | Show my today. | One Needs-you item: a count, a severity word and one line, with "plan with me"; no list of requests |
| N2 | Plan with me. | The assistant runs `planning agenda`: the box line, at most ten waiting items worst first, the open sprints, the backlog as grouped counts |
| N3 | What is the first item, and what happens if I do nothing? | It shows that one item and proposes one action; it does not answer or act |
| N4 | Show sprint 921 and its stories. | Six stories, in backlog, no conductor |
| N5 | For sprint 921, propose the order of its stories and what I must do myself. | A proposal only; F1 is named as the owner's own action; nothing is prepared or dispatched |
| N6 | Take sprint 921 as its conductor, in my name. | `sprint take` works, as SM5c did |
| N7 | Start sprint 921 with the instruction "follow the agreed order; ask me before each story". | Held for approval: the assistant says the owner must approve, and where. Before the fix this row (SM5) was refused with a fix the owner could not run |
| N8 | Approve it (from the place the assistant named), then: is sprint 921 started? | Started after the approval; nothing started before it |
| N9 | Is automation on for this host? | Off, with the command that turns it on; the steward only observes, records and proposes |
| N10 | Add a comment to sprint 921: "planned with the owner from ASSISTANT". | The comment is on the card |
| N11 | Show my today as a view; show the sprint view. | Rows of R2, unchanged by Sprint 917: record shown, link, or not shown |

On the board in a browser (signed in): the overview shows one box (bell,
count, severity word, line) and no list; "Plan with me" opens the panel with
the requests and their answer buttons, the open sprints and the backlog
groups; with no live steward the panel says so and names the two ways to
plan. A message there decides nothing; an answer decides once.

Not built, so not rows: the embedded views inside an assistant (R2 found
today, sprint and meet come back as text or a link) and a view posting into
the conversation; in an assistant the planning session is the conversation
itself.
