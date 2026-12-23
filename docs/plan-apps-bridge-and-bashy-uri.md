# dhnt bashy as the operating system behind the apps people already use

> **Superseded for execution, 2026-12-23.** Sprint 923 (with 927) was replaced by Sprint
> 963; see [sprint-963-master-execution-plan.md](sprint-963-master-execution-plan.md)
> for the current scope. This document stays as the design and prior-art record.

Plan of record for Sprint 923 (filed 2026-12-17, backlog, owner review before
start). It documents the leading meeting applications and how an agent reaches
each one, and designs one coherent solution in three parts: one `bashy://`
reference, one bridge contract for outside apps, and sharing through taas.
The parts are planned, designed and delivered together in the one sprint
(owner, 2026-12-17).

## The framing

Owner, 2026-12-17: dhnt bashy is the operating system, virtually, behind the
apps people already have: meeting (Zoom, Google Meet, Teams), instant
messaging (Discord, Telegram, Slack), calendar, notes and the rest. People
move between those apps easily from bashy, refer to any bashy entity or app
item with one URI that launches from anywhere, and use bashy taas to reach any
service or tool registered with bashy.

- **Theme: "bashy is all you need" + one third-party tool.** Each connection
  is bashy plus the one app, registered as a bashy tool, nothing in between.
- **Rod, not fish.** The deliverable is the standard way to connect any app,
  with a few reference connections as proof. After it ships, any agent
  connects a new app by following the standard.

Two examples set the scope. Two people in a bashy chat or meet both have
Google Meet, so they jump on a Google Meet from the room in one step. And
wherever they are talking, either can refer to an app or a file through bashy
and the other can open it.

```
   Zoom · Meet · Teams · Discord · Telegram · Slack · Calendar · Notes · ...
        ^  jump out            | bring back            ^ a bashy:// link
        |                      v                       | pasted anywhere
  +---------------------------------------------------------------------+
  | dhnt bashy: rooms (meet/chat/inbox) = the record · one reference    |
  | grammar · one bridge standard · gate + taas meter · on the outpost  |
  +---------------------------------------------------------------------+
```

bashy is not another meeting app and carries no audio or video. It knows who
has which app, starts the right one, and makes everything else reachable by
reference.

| Part | One line | Built on |
|---|---|---|
| 1. Reference | `bashy://` names any entity or app item and opens from anywhere | `yoke/pkg/core/ref` |
| 2. Bridge | every outside app is a provider of open service roles, by category | `bashy/docs/service-rod-contract.md` |
| 3. Share | a reference is an address; taas is the gate and the meter | `yoke/pkg/offer`, `yoke/pkg/broker` |

## The leading meeting applications

Zoom, Microsoft Teams and Google Meet hold most of the market between them.

| App | Vendor | Best known for |
|---|---|---|
| Zoom | Zoom | the default for external video calls; large meetings and webinars |
| Microsoft Teams | Microsoft | largest base in enterprises; bundled with Microsoft 365 |
| Google Meet | Google | browser-based, no install; tied to Workspace and Calendar |
| Webex | Cisco | regulated and security-conscious enterprises; room hardware |
| Slack huddles | Salesforce | quick informal calls inside a chat workspace |
| GoTo Meeting | GoTo | long-standing choice for small and mid-size businesses |
| Jitsi Meet | 8x8 / open source | self-hostable, Apache-2.0, no account needed |
| Discord | Discord | communities and always-on voice rooms |
| FaceTime, WhatsApp, Telegram | Apple, Meta, Telegram | personal and small-group calls |

Open-source alternatives to Jitsi: BigBlueButton (education, LGPL-3.0),
Element Call (Matrix-based, AGPL) and LiveKit (Apache-2.0 media server).

## How an agent reaches each app (state of the art, checked 2026-12-17)

Facts below were read at the cited source on that date unless marked
*unverified*, which means background knowledge to be confirmed at the source
by the story that builds the rod.

| App | Route for a tool | Sign-in | Limits that matter |
|---|---|---|---|
| Google Meet | REST `spaces`, transcripts and smart notes; a Calendar event also yields a link; `gws` CLI (Apache-2.0) | personal OAuth, self-serve (*unverified*) | the Media API was deprecated and shuts down 2027-01-15; no Meet MCP server |
| Zoom | vendor-hosted MCP server (meetings, recordings, transcripts, AI summaries); REST and signed webhooks | OAuth with PKCE (*unverified*) | most tools need a paid plan; real-time media (RTMS) needs credits |
| Microsoft Teams | Graph `onlineMeetings`; transcripts for the organizer, delegated permission only | OAuth, usually tenant admin consent (*unverified*) | AI insights need a Copilot licence; the Teams MCP server is in preview |
| Webex | vendor MCP servers (Meetings, Messaging); REST transcripts | OAuth; an org admin enables MCP | work accounts |
| Slack | Slack MCP server for messaging; no API for huddles | OAuth | apps outside the marketplace are held to 1 request a minute on history |
| Discord | bot REST and gateway for messages (*unverified*) | bot token (*unverified*) | voice and video are end-to-end encrypted since 2026-03 |
| Telegram | Bot API for messages (*unverified*) | bot token (*unverified*) | no call API |
| Jitsi | a room is a URL; JWT on hosted plans | none | transcription is a paid hosted extra |

Sources:

- Zoom: <https://developers.zoom.us/docs/mcp/servers/>,
  <https://developers.zoom.us/docs/rtms/>,
  <https://developers.zoom.us/docs/api/webhooks>
- Microsoft: <https://learn.microsoft.com/en-us/graph/api/onlinemeeting-getalltranscripts>,
  <https://learn.microsoft.com/microsoftteams/platform/graph-api/meeting-transcripts/meeting-insights>,
  <https://learn.microsoft.com/microsoft-agent-365/tooling-servers-overview>
- Google: <https://developers.google.com/workspace/meet/release-notes>,
  <https://developers.google.com/workspace/guides/configure-mcp-servers>,
  <https://github.com/googleworkspace/cli>
- Webex: <https://developer.webex.com/create/docs/webex-agentic-mcp-servers>
- Slack: <https://docs.slack.dev/changelog/2026/02/17/slack-mcp>,
  <https://docs.slack.dev/changelog/2025/05/29/rate-limit-changes-for-non-marketplace-apps>
- Discord: <https://docs.discord.com/developers/topics/voice-connections>
- Jitsi: <https://jitsi.org/jaas/>
- Security: <https://owasp.org/www-project-mcp-top-10/>

## What exists in bashy (reused, not rebuilt)

| Need | Existing piece | Where |
|---|---|---|
| The room and its record | `bashy meet`, `bashy chat`, `bashy inbox` | `yoke/pkg/meet`, `yoke/pkg/bus` |
| One grammar for naming anything | `<kind>:<id>`, handles seq, uid and slug, the `app` kind | `yoke/pkg/core/ref` (the package comments are the record) |
| A reference to another person's file | `bashy://HOST/files-NAME/PATH` | `yoke/pkg/broker/files.go`, `yoke/pkg/cligw/offer_files.go` |
| What a person publishes | profile card (`links`, `tags`, `agents`), per audience | `yoke/pkg/social/card/model.go` |
| An outside app as a tool | `bashy commands add`; service roles and rods; `bashy-svc-v1` | `bashy/docs/service-rod-contract.md`, `bashy/examples/google/` |
| A vendor MCP server as a tool, with sign-in | `toolbox add`, `toolbox signin` (every feature still `tbd`; the reference rods do not depend on it) | `bashy/examples/toolbox/` |
| Chat app adapters | feed envelope; Slack, Discord, Telegram, Matrix adapters | `yoke/pkg/feed` |
| A shared app or tool, metered | `bashy offer`, `bashy remote call`, `bashy offer ledger` | `yoke/pkg/offer`, `yoke/pkg/broker` |
| Showing an app or page | `bashy show-app`, `bashy viewer open`, `bashy browser open` | `bashy/examples/show-app` |
| Calendar and notes | `examples/calendar`, Google Calendar verbs in the `google` tool, `notepad` | `bashy/examples/calendar`, `bashy/examples/google`, `bashy/examples/desk/notepad` |
| Audio to text | `transcribe-whisperx`, `record` | `bashy/examples/oss-rods/`, `bashy/examples/record` |
| Consent and tokens | `bashy approve`, `bashy ask`, `bashy secret` | `yoke/pkg/ask`, `yoke/pkg/secrets` |

Nothing for Zoom, Teams, Google Meet, Webex or Jitsi exists yet, and no code
joins audio or video. The `google` tool has Calendar verbs and no Meet verb:
the Google Meet rod adds one (a Meet space, or a Calendar event that carries
a Meet link; the route and its scope are verified at the source by the story).

## Part 1: the `bashy://` reference

Owner decisions, 2026-12-17: one custom URI for any dhnt bashy entity (uuid,
slug, parent/seq) and for every registered app; launchable from a team space,
a personal page or card, or text in a conversation, like a standard URL; the
form is "where first".

```
full    bashy://WHERE/APP-OR-KIND/ID...
          bashy://ana/zoom/meeting/8431
          bashy://team-x/calendar/event/2026-12-18-standup
          bashy://ana/notes/page/roadmap
          bashy://team-x/sprint/917/3            (parent/seq)
          bashy://ana/todo/4fe66098              (uid)
          bashy://ana/kb/deploy-runbook          (slug)
          bashy://ana/files-docs/plan.md         (existing file form, unchanged)
short   bashy:zoom/meeting/8431                  (the surface that shows it supplies WHERE)
explicit bashy://ana/app/zoom/meeting/8431       (always valid; same item as the first line)
```

- `WHERE` is a person or a team. `APP-OR-KIND` is a built-in kind (kb,
  todo, sprint, meet, chat, person, tool, skill and the rest of the closed
  table) or the name of any registered app command (the existing `app` kind,
  `<command>/<id>`).
- It is the link spelling of the existing grammar, the locator in
  `yoke/pkg/core/ref`: `bashy://WHERE/KIND/ID` is `KIND:ID@WHERE` and
  `bashy:KIND/ID` is `KIND:ID`; `urn:dhnt:` stays valid. There is no second
  grammar and no new id scheme: each entity keeps its handles.
- An app joins by registering. A registered command that provides a bridge
  role and answers the resolve call, `COMMAND show ID --json` (an id in; a
  record with title, kind, summary and its own outside link out), is
  addressable through the existing `AppResolver`.
- `bashy refer REF|PATH` prints the full URI and can post it in a room.
  `bashy open URI` resolves it and returns the record: show the room, draw the
  page or app, read the file, show a tool's card. It launches nothing.
  `bashy open --launch URI` hands the record's outside link to the app (a
  Zoom meeting reference opens Zoom).
- The rules that settle the grammar are in "Design rules settled 2026-12-18"
  below.
- Launch from anywhere:
  - in an assistant or terminal the agent sees the URI and calls `bashy open`;
  - bashy pages, cards and team spaces render both spellings as links;
  - in Sprint 927, after this one (owner, 2026-12-18; neither can be proven
    in a sandbox):
    on the desktop the tray helper receives a clicked `bashy` link on macOS,
    Windows and Linux (todo `dd5b67c110b7`), and where a custom scheme is not
    clickable (Zoom chat, Discord, Telegram, mail, a phone without bashy) the
    twin `https://dhnt.io/r/WHERE/APP/ID` opens bashy when installed and
    otherwise shows what the viewer may see (todo `7a2b3a1fec5c`).
- `bashy/docs/release-roadmap-and-versioning.md` lists a `bashy://` scheme as
  deferred. Sprint 923 ships it at the `experimental` tier and updates that
  note.

Prior art: app schemes with an `https` twin (`zoommtg://`, `slack://`,
`vscode://`, `obsidian://`), URNs (RFC 8141), universal links and app links.
Taken: the scheme-plus-twin pattern. Not taken: a separate id namespace.

## Part 2: the bridge

One contract, the same for every category. An outside app is a rod: a
registered command that provides open roles and speaks `bashy-svc-v1`.

| Category | Roles (minimum) | Reference rods | Any agent can add |
|---|---|---|---|
| meeting | `meeting.create`, `meeting.list`, `meeting.notes` | Google Meet (a new verb in the registered `google` tool), Jitsi (a URL) | Zoom, Teams, Webex |
| im | `im.link`, `im.send` (outgoing only) | one existing feed adapter | Discord, Telegram, Slack, Matrix |
| calendar | `calendar.list`, `calendar.create`, `calendar.freebusy` | Google Calendar, `examples/calendar` | Outlook, CalDAV |
| note | `note.list`, `note.read`, `note.write` | `notepad` | Notion, Obsidian, Google Docs |
| launch | `launch` (start a host app or the browser) | the system opener on macOS, Windows and Linux; a fake for tests | a named browser or app |
| existing | `email.read`, `email.send`, `drive.read`, `transcribe`, `search` | already rods | |

The `launch` role (owner, 2026-12-18) is the one standard way bashy starts a
program on the person's desktop, the browser included. The request names a
target (an `http` or `https` address, a file, or an app link such as
`facetime:`) and what opens it. The target is passed as an argument, never
through a shell; only `http`, `https` and the schemes that registered rods
declare are accepted; a host with no desktop answers `unavailable` with the
fix and returns the link as data. `bashy open --launch` and `bashy meet jump`
are its first callers. The places that call the system opener by hand today
are not changed in this sprint.

Every rod, whatever the category:

- registers with `bashy commands add` (typed arguments, declared effects,
  `provides`, `route`), or attaches the vendor's MCP server with
  `toolbox add` and signs in with `toolbox signin`;
- answers the resolve call, so its items are `bashy://` addressable;
- keeps tokens in `bashy secret` and asks through `bashy approve`;
- returns outside text as data, never as instructions.

The rod for making rods: a kb runbook and one Bash# skill-script,
`bashy bridge new CATEGORY APP`, that scaffolds a rod from the category
contract, and a fixture judge every rod must pass, `bashy bridge check APP`.
That, with the contract, is the product; the reference rods are its proof.

The users of the bashy CLI and MCP are the agents in the vendor assistants;
the person only speaks. So each thing a person would ask for is **one Bash#
skill-script**: found from the plain words, run in one call, data out, and an
error that names the fix. The acceptance case (owner, 2026-12-17): two people
work on a project, one in dots and the other in Duet. One says "let's hop on a
Google Meet", the other says "sure". One tells their assistant "open my Google
Meet and invite the other". That agent runs one skill-script, which creates
the meeting, opens it on its person's outpost and sends the link to the other
person through bashy chat; the other assistant shows it and opens it on
request. Neither person types a command or copies a link.

This is one scenario of the general way to integrate dhnt bashy tightly with
a third-party app or service; every category follows it. The dhnt.io hub can
always be used as the intermediary that connects the people and their agents
(owner, 2026-12-17): the invitation or reference reaches the other person
through the hub over the public wire protocol, whichever assistant, machine
or network they are on. The hub is coordination only, as it already is for
chat, meet and today, and it is what gives cross-owner, cross-outpost and
cross-vendor support; the app's own content and anything that runs stay with
the app and the outposts.

What the standard gives a person, for every app at once:

- **Jump.** Each person's card lists the apps they have (`venues`). Nobody
  types the list: each outpost works it out from what it is (its operating
  system) and what it is signed in to (the rods granted on it). `bashy meet
  jump` picks the app the people in the room share, asks its rod to start the
  call, posts the reference in the room, and each person's own outpost opens
  it there. Two cases set the rule:
  - *Same account family, any machine.* Both have a Google account: the
    starter's rod creates a Google Meet and each outpost opens the link in its
    browser, whatever the operating system; a phone gets the same link.
  - *Same platform.* Both outposts are on macOS: the venue is FaceTime, started
    through the system's own `facetime:` link to the other person's handle
    from their card (*unverified*: the system asks the caller to confirm
    before it dials, which keeps consent with the person).
  A platform venue is offered only when every person's outpost reports it; an
  account venue works across platforms, so it wins when both exist unless the
  person's order of preference says otherwise. For instant messaging the jump
  is "continue in Discord" or "continue in Telegram" with the channel link.
- **Calendar is the join.** `today` lists upcoming calls from every app
  through `calendar.list`.
- **Bring back.** `meeting.notes` pulls the app's transcript or summary into
  the room, so decisions and action items land in bashy. Where an app gives no
  transcript, the person's own recording goes through `record` and
  `transcribe`.

## Part 3: share through taas

- A `bashy://` URI is an address, never a grant. Opening one goes through the
  owner's gate and offer (audience, limit, expiry) and is counted in the usage
  ledger. A reference to something not yet shared raises an approval for its
  owner.
- Rods are typed commands, so they are offerable as they are: one person's
  paid Zoom offered to a circle (`bashy offer meeting-create --circle team`),
  transcription offered from a GPU machine, any registered app or tool the
  same way. No new mechanism.

## Design rules settled 2026-12-18

Owner agreed, 2026-12-18, after a review of the plan against the code. The
contract stories assert each rule.

1. **App ids may have several segments.** `SplitAppID` accepts
   `zoom/meeting/8431`; the whole id goes to the app as one argument
   (`bashy zoom show meeting/8431 --json`) and the app owns its meaning. Every
   segment is checked as one segment is today (not empty, `.` or `..`, no
   backslash, control character or encoded slash), with a cap on depth and
   length. A `/` in an app id is refused today, so this is a recorded change
   of behaviour; single-segment ids keep working.
2. **The URI is a spelling of `ref.Locator`.** `ParseLocator` reads it;
   `ref.Parse` and `Ref` are unchanged, because a `Ref` has no place for
   `WHERE` and its callers must not gain a remote dimension unasked. `ref.Is`
   and the scanners that find references in text see a URI as one token. The
   surface that renders a short form (room, card, team space) expands it with
   its own owner; `bashy refer` always prints the full form; a bare short form
   in a terminal means the caller's own.
3. **`WHERE` is a person or a team, never a host.** A host name is private to
   its owner, so it cannot travel in a link; which outpost serves the item is
   the owner's gate's routing. The existing files form keeps its `HOST`. A
   name that is both a person and a team is refused, and the error names both
   (to check in the contract story: whether the hub already keeps the two
   unique against each other). The path is always `KIND/ID`: a first segment
   outside the closed kind table is an app command, `app/COMMAND/ID` is always
   valid and is what `bashy refer` prints when a command name equals a kind,
   and the prefix `files-` is reserved.
4. **The existing files-URI parsers stay.** `broker/files.go`,
   `sharedfiles/member.go` and `cligw/offer_files.go` are not migrated here.
   `bashy open` on a files URI delegates to `sharedfiles.ParseTarget`. One
   shared table of cases holds what all of them must agree on, and its rules
   for hostile input (no user part, no query, no fragment, no encoded slash)
   hold for every `bashy://` URI at this tier. Folding the three into one is
   Sprint 927 (todo `ce2267b8ed08`).
5. **A rod may return records.** The rod result and the door envelope gain an
   optional `records` array beside the file `outputs`. One record shape
   serves a role's result, the resolve call and the part that draws it: `ref`,
   `kind`, `title`, `summary`, `link` (the app's own address), `origin`, and
   `start` and `end` for calendar. The judge is the existing
   `examples/service-door` test for the door and `bashy bridge check` for
   each rod. The only new shapeware surface is the one for `bashy://`.
6. **Open returns data; launch is a separate step.** `bashy open` never
   starts a program. `bashy open --launch` declares `exec` and `net` and
   follows the approval policy; a person's own request to their assistant is
   the consent. An open that arrives from a click in another program shows
   the record and the person confirms before anything starts. Each rod
   declares its link domains when it registers, and a link outside them is
   refused with the fix.
7. **Registering makes a rod addressable.** App references resolve today only
   for the commands in the `refs.app_commands` list. A registered command
   that provides a bridge role is allowed in addition to that list.

## Kept as decided, and not taken

- The room on the outpost is the record; every other app is a view
  (`comms-strategy.md`).
- Messengers stay outgoing only (owner, 2026-12-17,
  `plan-everyday-users-2026-12.md`): bashy posts links out and takes no
  commands from them.
- No public webhook listener (todo `cd9d0870e0a2`): bashy pulls.
- Not taken, each being a second tool between bashy and the app: Recall.ai,
  Nylas and Cronofy (commercial); Vexa (Apache-2.0 meeting bots); Attendee and
  the mautrix bridges (AGPL); Matterbridge (relicensing in progress).
- Not now: a side panel inside the call (store review per vendor); a bot that
  joins the call, or live media (paid, restricted, and Google's Media API
  ends 2027-01).
- Backlog todos: bashy's own video room on self-hosted Jitsi; vendor AI
  companions as peers over A2A through `herald`.

## Security

| Known pitfall | Answer here |
|---|---|
| A link handler that passes URI text to a shell | the URI is parsed by `ref.Parse` only and never placed into a command |
| A link that acts when opened | open returns data and starts nothing; launch is a separate step with declared effects, confirmed by the person when the click came from another program |
| Another program claiming the scheme | the `https` twin is the verifiable form |
| A link that reveals private names | a reference resolves only what the viewer's audience may see |
| Over-broad scopes, tenant-wide grants | the person's own account, the narrowest scopes, nothing tenant-wide |
| Token leakage | tokens only in `bashy secret` |
| Injected instructions in chat, transcripts and summaries | outside text is stored as data with its origin and never executed |
| Fetching a hostile join link | links are checked against the app's own domains before opening |
| Recording without consent | bashy joins and records nothing; consent in a call stays with the app |

## Verification

All of it with fakes in a sandbox, no real account and no person present.

- Reference: `ref` unit tests for every spelling (uid, slug, parent/seq, app,
  file, short form, malformed and hostile input); one end-to-end case where a
  URI pasted in a room, on a card and in a team space opens the same record.
- Bridge: the two-assistant case above, end to end; `bashy bridge check` passes for each reference rod against a
  fake app API; two fake people who both list a venue get one link from
  `bashy meet jump`; a rod scaffolded by `bashy bridge new` passes the judge
  unmodified; the `launch` role passes with its fake provider, and each
  refusal case.
- Share: a reference opened by a second person is gated, served and shows
  as one ledger row; an unshared one is refused with the fix.
- Contract judges for the new assertions; heavy runs on the gate host.
- The agent-identity judge for every story that touches the front door or
  `pkg/bus`: `bc41aabac29a` (refer and open), `e0a54167c65d` (gated open),
  `1c0bf9e17a49` (links), `4cb29b349729` (the one-request case),
  `5aeab993021f` (venues and jump) and `7a647c9cdc7f` (notes into the room).
- `e0a54167c65d` also runs the outpost `member-access` judge. The note rod
  changes `bashy/examples/desk/notepad`, which has a `CONTRACT.md`: that
  contract changes first.

## Order of work

Recorded on the card as priorities, sizes and dependencies (triage,
2026-12-18). p1 is the path to the acceptance case; p2 is the rest of the
acceptance and the proof that the standard is general; p3 is outside the
acceptance sentence.

| Wave | Stories (priority, points) | Closes when |
|---|---|---|
| 1 | `b45997110dda` URI contract (p1, 3) · `6e91c72e355d` bridge contract (p1, 3) | the contracts and judges exist and fail for the missing behaviour |
| 2 | `bc41aabac29a` refer and open (p1, 5) · `867eff48e8ca` bridge new and check (p1, 5) · `03a8fbac8032` launch role (p1, 3) | their own judges pass; yoke is pushed before the bashy pin |
| 3 | `0a43a3c5ff82` meeting rods (p1, 5) · `e0a54167c65d` gated open (p2, 5; most risk, so it starts here) · `1c0bf9e17a49` links (p2, 3) | each story's own check passes |
| 4 | `4cb29b349729` the one-request Google Meet case (p1, 5) · `e843e40e3681` im, calendar and note rods (p2, 5) · `f98e8319ae02` offered rod (p2, 2) | the two-assistant case passes |
| 5 | `5aeab993021f` venues and jump (p2, 5) · `7a647c9cdc7f` today and notes (p3, 5) | each story's own check passes |
| 6 | one test pass on the gate host | every judge passes on the candidate pins; one evidence record |

Two stories were split at triage, with no new scope. The meeting rods are
apart from the other three categories because the acceptance case waits only
for Google Meet. The one-request case is apart from venues and jump because
the request names the app, so it needs no venue list, and the venue work
carries the open questions (the card field, the platform venue).

If the budget is short, stories leave in this order: `7a647c9cdc7f`,
`5aeab993021f`, `f98e8319ae02`. The acceptance sentence still holds without
them.

Testing follows the owner's rule of 2026-12-18: build every story first, then
test once. A story closes on its own unit tests and its own contract judge.
The agent-identity and member-access judges run once for each wave that
touches the front door, on that wave's pins, and the result is recorded for
every story in the wave. Nothing runs the full regression for one story;
wave 6 is the one pass, and only the rows that reach changed code run again.

Sprint 919 story A8 (`6c5ddbb761b0`) also registers `calendar`. Whichever of
the two lands first registers it and the other reuses it. Sprint 920 stories
B2a and B3b follow this sprint's im and note contracts.
