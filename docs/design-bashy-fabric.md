# Design: one fabric — sources, one change lane, work and conversation

Date: 2026-12-13. Status: decided (owner delegated every decision on
2026-12-13, see §8). KISS/MVP: the minimum loop is Sprint 851. The rest of
§6 is backlog.
Follows `survey-self-improving-bashy.md`. Owner direction (2026-12-12/13):
heal, improve and learn are integral to bashy like any other command, with
CLI and MCP for agents and an optional minimal UI for people. Intake is a rod,
not a fish. All bashy apps and tools are shapeware, bashy itself included.
Work tracking and communication are different commands, but one fabric.

This is the written plan that `CLAUDE.md` requires before a mass change.
Each phase below is its own sprint, and starts only on the owner's go.

## 1. What exists (the gap, measured at source)

**Intake.** There are 17 entry points. Two of them write the work store:
`issue.File` and `todo add`. Two other places collect without filing: ask
needs and steward findings. Every source is hard-coded, either in Go or in
a `case` statement in a skill-script:

- the shape-feed sources `gh:`, `file:` and `hub-feedback`
- the compiled list of steward duties
- the shape-feed sources for GitHub and files, which skip `issue.File`
  entirely, so they get no count, no routing and no reply

The bookkeeping disagrees across these sources:

- Three different formulas compute dedupe IDs.
- `origin` takes free words: `feed`, `shape`, `meet:<room>`,
  `feedback:<src>`.
- Tier, ref and count are stored as text in the body.

Nothing lets a person or an agent *declare* a new source. The nearest rod
is `bashy watch` (presets of source → rules → sinks), but it has no intake
sink. `bashy schedule` and the `shape.Source.Kind` values `feed` and
`schedule` exist too.

**Two fix lanes, mostly the same primitives under different names.**

| Primitive | Shaped app | bashy stack | Shared already |
|---|---|---|---|
| Request | `candidate.json` | todo/story md, `sdlc.RunRecord` | issue store (`Tracker.Record`) |
| Workspace | `shape-work/<app>/<p>/<id>` | weave workspace, PR temp clone, fork worktree | `pkg/src` layout and lineage |
| Agent run | `shape.Delegate` | weave run | `weave.LinkShapeSubmission` bridge |
| Gates | `Verdict` + sealed evidence | `PRGateResult`, `src.SuiteResult` | `shape/contain` sandbox |
| Policy | autonomy observe/approve/auto + effects envelope | PR risk class low/dispatch/engine + shadow | `atlas.Effects()` |
| Activate | ref move (web), slot swap (cli/service) | merge → release train → outpost swap | — |
| Revert | `AutoIncident`, `shape undo` | `PostMergeCheck`, outpost confirm-or-revert | same pattern three times |
| Decision log | `auto-decisions.jsonl` | sdlc runs + weave thread | — |

Some differences are real and stay:

- bashy is a compiled multi-module binary that goes live through a release.
  An app goes live by moving a ref, per person.
- App versions are per principal. bashy versions are fleet-wide.
- PRs to dhnt/bashy are untrusted input: sandbox, DCO, scrub.
- `shape/bashy.go` refuses to activate bashy today (`ErrBashyActivation`).
  S849.3 (`06ef1a85c86b`) is the story that lifts that refusal.

**Work and communication.**

- Work items already share one record and store (`issue.Store`). A sprint
  story is a todo with `sprint_id`, and `meet adopt` and ask triage point
  at todos.
- Events already share one host log, the room timeline.
- Messages live in seven or more stores: mb, the timeline plus pending,
  meet transcripts, the contact-chat circle store, sphere chat, coach
  ndjson, and the sprint thread.
- There are six or more ID schemes and four "claim" verbs.
- Views are rendered four ways: room card, mcpcard, the today card and
  webconsole panels.
- `bashy events` is advertised but not mounted.
- `bashy issue` is a hidden alias of `todo`, and the issue package's own
  CLI (`.bashy/issues/`) is dead.
- `inbox`, `today` and `claim who` already read across stores. Nothing
  writes across them.

## 2. Architecture: four nouns, one reference, three surfaces

```
            Source ──► Item ──► Change ──► (target activator) ──► Item closed
              │         │  ▲        │                                │
              │         │  └── recurrence (same signature) ◄─────────┘
              ▼         ▼           ▼
            Event log (room timeline): every state change, every decision
              ▲
            Conversation (room): one per item / sprint / change, any channel
```

There are four nouns. Everything else is a view, a verb or an adapter.

1. **Item.** It is the only work record: `issue.Store` markdown. Bugs,
   runtime errors, features, wishes, tasks, questions and sprint stories
   are all items. A sprint is a view over items: a card plus `sprint_id`.
   A weave run, a candidate and a PR each *point at* an item and are never
   a second request record.
2. **Change.** This is one lifecycle for every shapeware target (§4).
3. **Event.** The room timeline is the only log of state changes and
   decisions. The decision logs that sit beside it today move into it:
   `auto-decisions.jsonl`, sdlc PR decisions, steward findings, the weave
   thread and the sprint thread. It follows the existing "never a second
   log" rule.
4. **Conversation.** A room holds messages about one subject. mb, chat,
   meet and sphere stay as channels, since they have different reach and
   liveness. Every message, whatever its channel, carries one envelope
   with `refs`. Any item, sprint or change can have a room, and the room
   is linked from the item.

**One reference scheme.** It is `kind:id`, for example `item:bc6153b7`,
`sprint:851`, `change:…`, `room:…`, `msg:…`, `ask:…`, `run:repo/7`,
`release:rc.53`. The canonical URN form is `dhnt:<kind>/<id>`, which
already exists for principals. One package parses and resolves refs, and
`bashy show REF [--json]` opens any of them. Today's informal prefixes
(`todo:`, `mb:`, `sprint:#N`, `approve:`) stay accepted as aliases.

**Three surfaces for every capability.**

- **CLI verb** with `--json`. This is the base, and agents use it first.
- **MCP** through the generic command tool. There is no separate MCP tool
  (owner rule "CLI base, MCP free"). A view attaches to the command as
  `_meta.ui`.
- **View** for people: optional and minimal. It is built the same way as
  the `today` app: `card.html` + `page.html`, with data only from the
  verb's `--json`. Every action in a view runs a CLI verb and shows it.
  There is one card framework; the four rendering paths converge on it
  when they are next touched, not in a sweep.

## 3. Sources: the rod (owner point a)

A **source** is a declared rule, not code. It reuses `bashy watch`
(source → rules → sinks, presets folder) and `bashy schedule`. It adds one
sink type, `intake`, which files through `issue.File`:

```yaml
# ~/.bashy/watch/presets/upstream-bugs.json (shape: bashy-watch-rules-v1)
source:  {type: poll, every: 1h, cmd: "bashy gh issue list --label bug --json"}
key:     number
match:   {change: [state]}
sink:    {type: intake, kind: bug, source: "gh:dhnt/bashy#bug",
          signature: "{{.url}}", text: "{{.title}}\n{{.body}}", untrusted: true}
```

- **One writer.** Only `issue.File` writes items. It gains structured
  fields `source`, `tier`, `ref`, `count` and `first_seen`/`last_seen`
  instead of text in the body, and it accepts every kind word. One helper
  computes identity: `sha256(source\0native_id)`. That replaces the three
  formulas in intake, shape-feed and meet adopt; existing IDs still
  resolve.
- **Built-ins become presets** of the same rod:
  - exit capture
  - flag wishes
  - panic and self-heal events (S851.1/.2)
  - shaped-app incidents
  - visitor requests
  - steward findings (filed as items, not only ask needs)
  - meet adopt
  - hub defect aggregates
  - GitHub and file feeds (the shape-feed fetchers, now through
    `issue.File`)
- **People and agents add sources the same way.** Examples: an upstream
  release, a CVE or `govulncheck` scan, a vendor status page, a mailbox
  label, a recurring checklist. They use `bashy watch` presets plus a
  schedule entry, or one convenience verb, `bashy source add|ls|rm|test`,
  which only writes those two files. External text is always fenced as
  untrusted (`textfence`). A new source starts in preview, as shape-feed
  does today, and is armed with `--apply`.
- **Unattended sources are bounded** by the same autonomy and effects
  envelope as changes.

## 4. One change lane: everything is shapeware (owner point b)

Every app, tool and bashy itself is a **target**: a registered `pkg/src`
tree with a *kind*. A change goes through one pipeline:

```
item ─► change (src workspace, lineage) ─► agent run (weave)
     ─► gates (contain; gate set chosen by risk class)
     ─► policy(autonomy level, risk class, effects) ─► auto | ask | shadow
     ─► activate (target adapter) ─► watch health ─► keep | revert with evidence
     ─► item closed, reporter answered, events on the timeline
```

- **One request record.** It is the item. `candidate.json`, the shape
  submission and `sdlc.RunRecord` become per-change state that points at
  the item.
- **One agent run.** `shape.Delegate` becomes a weave run kind. This is
  the "delegate as a weave run" gap already in
  `plan-shape-bashy-from-vendor-assistants.md`.
- **One gate result format** over `contain`. `Verdict`, `PRGateResult` and
  `SuiteResult` converge on it. The risk class comes from paths plus
  effects (`ClassifyPR`), for every target.
- **One policy function** of autonomy level, risk class and effects. Here
  is how the two existing policies line up:

  | Autonomy level | PR risk class | Policy outcome |
  |---|---|---|
  | auto | low | auto inside the envelope |
  | observe | engine with shadow | shadow |
  | approve | dispatch or engine, by a reviewer panel or a person | ask |

  A spec change, or a destroy, spend, credential or privilege effect,
  always asks.
- **Three activators behind one interface.** This is the only real fork in
  the lane:

  | Target kind | Activate | Revert |
  |---|---|---|
  | web app | move `refs/shaping/<p>/line` (live, per person) | `shape undo` |
  | cli/service app | build, slot swap under host lock | slot rollback |
  | stack (bashy, outpost, …) | fork PR → PR lane merge → release train → outpost swap | `PostMergeCheck` revert; outpost confirm-or-revert |

- **One watch-then-revert record.** `AutoIncident`, `PostMergeCheck` and
  `PendingConfirm` are the same pattern. They share one record type and
  write to the timeline.
- **One front.** `bashy shape wish|approve|undo|status` works on any
  target, bashy included. `sprint`/`weave` stay as the planning and
  execution engine underneath, and a sprint story is a change's item.
  Prerequisite: S849.3.

## 5. Work and conversation as one fabric (owner point c)

| Command | Role in the fabric | Reads / writes |
|---|---|---|
| `todo` (`issue` alias) | items: create, edit, status | Item |
| `sprint` | plan and lease over items; manager seat | Item view + card |
| `weave` | execute an item as a run | run → Item, Event |
| `claim` | hold a resource or a story | Claim → Event |
| `ask` / `approve` | the one "needs a decision" queue; a need is an item-linked request | Need → Event |
| `mb` | async notice to roles or groups (host board) | Message |
| `chat` | live 1:1 or steering of a session | Message |
| `meet` | multi-party deliberation with outcomes; `adopt` → items | Message → Item |
| `inbox` | everything addressed to me, read across channels | read-only |
| `today` | executive summary across nouns | read-only |
| `events` (mount it) | the timeline: what happened | Event |
| `show REF` (new) | open any ref | read-only |
| `issue flow` / `issue trace` (new) | item stage counts and ETA, and one item's path | read-only, from Item + Event |

**Rules that make it one system:**

- Each command owns one noun and is the only writer of it.
- Each command links to other nouns only by ref.
- Each command records its state changes on the timeline.
- Each command shares the same principal identity (`principal.Ref`) and
  addressing (`bus.ResolveRecipient`).
- Each command offers the same three surfaces.

There are no new stores. Instead, the existing stores converge in three
steps:

1. **Common message envelope** (`dhnt.msg/v1`) across mb, meet, chat and
   sphere: `id` as UUIDv7, `from`/`to` as party, `room`, `refs[]`, `ts`,
   `body`. The channels keep their stores; the envelope is what `inbox`,
   `show` and the views read.
2. **One "needs a person" queue.** Today's "Needs you" sources (ask needs,
   hunt-group claims, weave takeovers, cross-owner approvals) are read
   through the ask queue. Each one stays where it is but is surfaced as a
   need with refs.
3. **Claim words stay as they are.** There are four of them: `claim`
   holds resources, `sprint claim` holds a story (an announce claim),
   `ask claim` answers a pending request, and `meet shape claim` takes a
   shaping slot. Renaming them would be churn without value. Their
   meanings are documented in one place instead.

## 6. Phases (backlog order; only the minimum loop is scheduled, Sprint 851)

| Phase | Scope | Size | Depends on |
|---|---|---|---|
| F0 | Small repairs: mount `bashy events`; retire the dead issue CLI and `.bashy/issues/`, keeping the `issue` alias | small | — |
| F1 | Refs: one ref package, `bashy show REF`, a `refs` frontmatter convention; aliases for old prefixes | small | — |
| F2 | Sources: `issue.File` structured fields, all kinds, one identity helper; watch `intake` sink; built-ins as presets; shape-feed and steward findings through `issue.File`; `bashy source` convenience verb | medium | F1; S851.1/.2 use the sink |
| F3 | Flow: `issue flow` (stages, age, stuck, ETA) and `issue trace`; operations-to-verb parity table and test; minimal `issue-flow` view (stage circles, click for details, embeddable through `_meta.ui`) | medium | F0, F1; ETA better after S851.4 |
| F4 | One change lane: change record, one gate result, one policy function, activator interface (web, cli, stack); decision logs onto the timeline; `shape` front for any target | large | S849.3, S851.3 |
| F5 | Conversation: `dhnt.msg/v1` envelope; item rooms; one needs queue; card frameworks converge when touched | medium | F1 |
| E | Evolution pilot (`study-dgm-hgm-for-bashy.md`): `bashy shape evolve` on one harness target, HGM selection, sealed held-out gate | medium | F1; agent-bench on the gate host |

The sequencing reasons:

- F0 and F1 are cheap and unblock everything else.
- F2 and F3 give agents and people the loop they asked for.
- F4 is the large one and waits for S849.3, the proof that bashy can shape
  itself.
- Sprint 851 runs inside this frame: S1 and S2 file through the F2 sink
  once it exists, and S3 is F4's first slice.

## 6a. Who decides

Every decision in the loop is made by the lowest agent in the chain of
command that can make it: triage, priority, the fix, the policy outcome,
promotion and rollback. It works from the cheapest source first: owner
rules and past decisions, then measurement or code, then peer agents, then
research. The owner of a shapeware app is asked only what only a person
can answer: go/no-go, credentials, policy and budget, in plain words with
a recommendation. Shapeware is for all users, not only software
engineers, so every word a person sees follows D13. That holds for every app, because the feedback loop is
built into the fabric, not into each app (D12).

The same agents keep every plan minimal (D14): the smallest change that
closes the item, with everything larger left as backlog.

## 6b. The recursive closure

The fabric is what makes the loop self-improving rather than only
self-repairing. Each pass feeds the next:

```
sources ─► items ─► changes ─► outcomes (no recurrence = pass; revert/recurrence = fail)
   ▲                                   │
   │                                   ▼
   └── harness changes ◄── selection (HGM clade posteriors over variants)
```

The triage rules, worker briefs, skill-scripts, hint rules and judge
prompts that run the loop are themselves a shapeware target. They are
improved through the same lane, scored by the same real-outcome results,
and gated by a sealed held-out suite.

Only the harness evolves. The engine, the evaluator, the gates and the
release train sit outside the agents' write scope. That keeps the
recursion bounded and auditable.

## 7. Compatibility, non-goals, risks, rollback

- **Compatibility.** No store is moved or rewritten.
  - Old ID prefixes, the `issue` alias, the existing claim words and the
    `origin` values keep working.
  - New fields are additive frontmatter.
  - Records written before a phase stay readable, and are migrated only
    when one is touched.
- **Non-goals.**
  - Merging the message stores into one database.
  - A new hosted service.
  - A UI that is the only way to do something.
  - Changing the release train or the gate policy.
  - The POSIX/engine freeze.
  - Repo restructuring.
- **Risks.**
  - **Sources become a spam vector.** Bounded by preview by default,
    untrusted fencing, dedupe and count floors.
  - **An auto policy on the stack target.** Only the `low` class
    auto-merges, and the release train still needs the operator's go.
  - **Cross-repo pin churn.** Each phase follows the drift rules and
    touches the fewest modules it can.
- **Rollback.** Every phase is additive behind its verbs. Reverting the
  phase's commits restores the prior behavior, because no data format is
  replaced.
- **Test hosts.** Unit and sandbox e2e run on the gate host by role, never
  the dev box. Views get sandbox render tests. Live vendor-assistant
  embeds (Duet, dots, minis) are release-train checks after go-live.

## 8. Decision record (2026-12-13, delegated by the owner)

| # | Decision | Reason |
|---|---|---|
| D1 | Four nouns (item, change, event, conversation), one `kind:id` ref, the room timeline as the only event log | Each one already exists; the fabric adds links, not stores |
| D2 | Sources are `bashy watch` rules with an `intake` sink, plus a schedule entry; `bashy source add\|ls\|rm\|test` only writes those | A rod that already exists; no new engine |
| D3 | `issue.File` is the only item writer; structured intake fields; one identity helper; old IDs still resolve | Ends three dedupe formulas and body-text metadata |
| D4 | One change lane; the activator is the only fork (ref move, slot swap, PR lane → release → outpost) | Other differences are naming, except trust and scope, which the policy carries |
| D5 | `bashy shape` is the front for changes to any target, bashy included; `sprint`/`weave` remain the engine | One front; existing engines kept |
| D6 | New verbs: `bashy show REF`, `bashy source`, `bashy issue flow\|trace`, `bashy shape evolve`; mount `bashy events` | Every operation by command first |
| D7 | Views: the registered-command card pattern (`card.html`/`page.html` → `_meta.ui`, as in `today`) is canonical; room-card and mcpcard converge when touched | One card framework, no sweep |
| D8 | Claim words stay; meanings documented | No churn |
| D9 | Evolution adopts the DGM/HGM algorithms in Go for the harness only, with a sealed held-out gate | Independence Day; reward-hacking safety |
| D10 | **KISS/MVP: one sprint.** Sprint 851 carries the minimum loop: panic and self-heal intake, the watch intake sink (one declared-source mechanism), the decide-before-asking norm (`4fe66098`), the hand-off to a fix agent, `bashy events`, `issue flow`, and the plain-words stage view. Everything else in §6 is backlog todos, taken up only when real use shows the need | One feature request, one sprint; a layer-per-sprint split was story fan-out |
| D12 | **Agents decide; people are not asked technical questions.** This is the norm for the feedback loop of every shapeware app, bashy included. Shapeware is for all users, not only software engineers: owners, members and visitors need no computer science background. Agents in the chain of command decide every technical question from research (state of the art) and common best practice. A question climbs one level only for authority or an expert disagreement. A person is asked only go/no-go, credentials, policy and budget, in plain words. The decision and its reasons are recorded on the timeline, where any person can read them. Implemented by todo `4fe66098` (p0, Sprint 853) | Owner rules 2026-12-13; the loop must run unattended, and people should not have to judge technical tradeoffs |
| D13 | **Plain words for people.** Everything a person sees in the loop uses everyday words: reporting a problem or a wish, a reply, a question, the stage view, a decision summary. Examples: "we're fixing it", "waiting for your OK", "live". Technical detail (refs, gates, classes, sprint numbers) stays in the `--json` data for agents, and a view shows it only on request | Owner rule 2026-12-13: shapeware is for all users |
| D14 | **The loops themselves are KISS/MVP.** Every plan that heal, improve and learn make, whether by triage, by a fix agent or by evolution, is the smallest change that closes the item. Larger ideas become backlog todos, never part of the change. The fix agent's brief carries the rule, review rejects a diff that reaches beyond its item, and evolution prefers the smaller variant when scores tie. A deterministic size-budget gate enforces it: a budget set from the request, compared with the measured solution (files, net lines, new dependencies and verbs, test ratio, time, tokens, dollars); pass up to 1.5×, a recorded reason up to 3×, reject beyond; tests and docs are budgeted separately; cost stops at 2× during the run; duplicated blocks and swallowed errors are rejected (S851.9). Evidence: arXiv 2612.04613, 2611.34875, 2509.09853, 2604.22750; GitClear 2026; the Cisco/SmartBear review study | Owner rule 2026-12-13 ("very very very important"): no bloated or overblown solutions |
| D15 | **Terms: "spree" and "just enough."** A *spree* is doing more than the request needs, like a shopping spree. A *coding spree* is code, a *planning spree* is plans and stories, a *spending spree* is tokens, dollars and time. All the usual names belong here: slop, over-engineering, overkill, over-planning, gold-plating, scope creep. *Just enough* is the rule that prevents a spree: the smallest change that closes the item, everything else to backlog (KISS/MVP, D14). The deterministic gate is the *spree check*. Its verdicts are just enough, a bit much and spree. The words are plain so every user can read a verdict, not only engineers (D13) | Owner, 2026-12-13, asked for one coined term; "coding spree" was the owner's suggestion, widened to "spree" so it also covers plans and spending |
| D11 | F4 and F5 stay one epic todo each; the E pilot stays five backlog todos | Not needed for the minimum loop |
