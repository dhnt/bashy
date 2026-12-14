# Plan: the proactive genie

Plan, 2026-12-14, written on the owner's instruction. Filed on the owner's
go as Sprint 871, in backlog, with seven stories (S871.1 to S871.7 for G1 to
G7). Nothing is built and the sprint is not started.

## The direction (owner, 2026-12-14)

- dhnt/bashy is eventually fully autonomous in building and maintaining
  tools and apps for their human owners.
- genie does not wait for orders. It plans, builds, provisions and maintains
  the right set of tools and apps for a person from what they do and prefer,
  as well as from what they say.
- This is not another go/no-go for the person. A question to the person adds
  work and defeats the purpose. **Zero people in the loop.**
- The one qualifier: the person can revert easily, through software shaping.
- The flow: agents research, design, build, test, and shape the existing app
  or add a new one. The person is told with a banner or similar reminder. If
  they do not like it, a button or a spoken command puts the previous version
  back at once.
- A new feature or app stays dormant until the person reaches it. It is
  announced at first access, not when it ships.
- What is never used is retired.
- Software shaping now serves agents too: genie is a shaper.

In three words: **act, announce, revert.**

## First use cases (owner, 2026-12-14)

- **Preferences reshape an app.** Detect what a person prefers, record it,
  and redesign the app around it. Example: on today, what the person checks
  and the questions they ask while using it are fed back as new features of
  the today app.
- **Interests become an app.** From what a person asks about and reads,
  research and build the app for it. Examples: a person who reads arxiv.org
  gets a small app that extracts the papers that match their interests; a
  person who follows a topic in the news, or certain people, gets a tool for
  that.
- **Every agent benefits.** Because every operation must be a CLI command
  with MCP, whatever genie builds is at once usable by every agent that
  serves the person, in any vendor's assistant.

Two consequences for the design:

- The gate for a genie-built feature or app includes the existing starter
  bar: a CLI verb with data output for every operation, MCP through the
  generic command tool, the page as one view of that data. A candidate with
  an operation that only a page can reach is not shipped.
- What genie can learn from is what passes through bashy. It sees the
  commands and tool calls an assistant makes for the person (which parts of
  today are opened, what is fetched, searched or read through bashy tools,
  the wishes made). It does not see the person's conversation inside a
  vendor assistant, or reading done in a browser outside bashy. Each use
  case is as good as that signal: the today case is well covered now; the
  reading case is covered for content read through bashy, and for the rest
  it depends on a record of visits, which is story G7.

## What the qualifier decides

"The person can revert" is the whole safety rule, so it also draws the
boundary. genie ships unasked only what a revert fully undoes. Three things
a revert cannot undo, and so genie never does them unasked:

- an effect outside the app: spending money, sending a message or data to
  someone, using a credential, changing a permission, deleting data. The
  existing effect declaration already names these (destroy, spend, cred,
  priv);
- a change to the app's own checks, since the checks are what prove a
  version works;
- a change to stored data that the previous version cannot read.

A candidate that needs one of these is dropped and the reason recorded. It
is not turned into a question. The person can still ask for it in words, as
today; that path is unchanged.

Cost is not a question either. genie's work runs at the lowest priority on
subscription quota that would be lost at the next reset
(`design-fleet-dispatch.md`, Sprint 870), and never on a metered key.

## What exists (inspected 2026-12-14)

From a code map with paths checked; not every call path was traced.

| Piece | Where | State |
|---|---|---|
| A version per change, on the person's own version line; a state document per app with the active version, the last known good one, notices and the data schema | `yoke/pkg/src/history.go`, `yoke/pkg/shape/state/store.go` | shipped |
| Undo and restore: verb, web API, MCP tool | `bashy shape undo`, `restore`; `yoke/pkg/webconsole/shaped_history.go`; `shape_undo` in `bashy/internal/agentos/mcp_site.go` | shipped; every undo re-runs the app's checks and may rebuild, so it is not instant; no timing is recorded |
| Unattended activation: an app at level `auto` activates a candidate that passes the trusted verifier, changes no check and declares no outside effect; otherwise it raises an approval | `autoDecide` in `yoke/pkg/shape/autonomy.go` | shipped |
| Undo on an incident after an unattended activation | `AutoIncident`, same file | shipped |
| A host switch and a decision log | `bashy shape auto on\|off\|status\|log` | shipped |
| Wishes from a feed or a schedule | `shape wish --source feed\|schedule`, `bashy/examples/shape-feed` | shipped |
| A restore is refused when the target version cannot read the current data | `checkReadable` in `yoke/pkg/src/history.go` | shipped; data is never migrated or snapshotted |
| Checks: the trusted verifier, `bashy shape-lint`, `bashy conform run` | `yoke/pkg/shape/verify`, `bashy/examples/shape-lint`, `conform/` | shipped; only the verifier gates an unattended activation |
| A new app from a wish or a starter | `fleet.NewBlankShapedApp`, `bashy app add --type shaped` | shipped |
| What the person does, recorded on their machine: the command log, flags asked for and refused, issues with repeat counts, three failures in five minutes, shaping history | `yoke/pkg/execlog`, `yoke/pkg/flagwish`, `yoke/pkg/issue`, the shape ledger | shipped, local |
| Duties that run on the steward's tick | `steward_duties.go` in `bashy/internal/agentos` | shipped: wakeup, health, temp-prune, tool-upgrade, resource-alarm |
| The heal, learn and improve pipeline | `sprint-851-master-execution-plan.md` | planned and partly built |

Missing:

1. No step turns activity into a wish.
2. No banner. `State.Notices` exists and only feature offers use it.
3. Undo is not instant.
4. An unattended activation that fails a rule asks a person.
5. Nothing retires an unused change.
6. A reverted idea teaches nothing.

So this is not a new system. It is six links on the shaping lane.

## Design

```
signals ─► idea ─► wish ─► build and test ─► ship dormant ─► first access: banner
(local)   (duty)  (genie)   (shaping lane)    (auto)          │
   ▲                                                          ├─ keep ──► lesson: more like this
   │                                                          ├─ put it back (instant) ──► lesson: not this
   └──────────────────────────────────────────────────────────┴─ never reached ──► retired, unannounced
```

1. **Signals.** Only what bashy already records on the person's machine.
   Nothing leaves the machine and nothing is asked. An idea needs a repeated
   signal (the three-strikes rule: seen three times), never one sighting.
2. **Idea to wish.** A steward duty reads the signals and writes at most one
   wish per app per tick, with its evidence ("you ran these four commands in
   this order six times this week"). The wish has the source `genie`.
   Research and design happen inside the worker's brief, as in Sprint 851:
   precedent first, the code, then cited outside sources; a small change over
   a redesign.
3. **Build and test.** The existing shaping lane: a candidate, the trusted
   verifier, plus `shape-lint` and, where the app has a contract, `conform`.
   The spree check applies when it ships (S851.9).
4. **Ship dormant.** A passing candidate is activated with no approval. A
   candidate that breaks a rule above is dropped with a recorded reason.
   **One unseen genie change per app at a time**: genie ships nothing more to
   an app until the person has met the last change. That bounds surprise and
   keeps revert and retire to a single step.
5. **Announce at first access.** The first time the person opens the app (or
   the new app) after the change, a banner says what is new and why, in one
   line taken from the evidence, with two controls: **Keep** and **Put it
   back**. Nothing appears on today or in a digest before that. Through a
   vendor assistant the same notice rides on the app's tool result, so the
   assistant says it, and "put it back" in words reaches the existing
   `shape_undo` tool.
6. **Revert at once.** The previous version was verified while it was active
   and, by the data rule, can read today's data. So the fast path switches
   the active version to the last known good one, reusing its retained build,
   with no re-verification. The time is recorded; "instant" becomes a
   measured number. Any other undo keeps today's verified path.
7. **Learn.** *Put it back* writes a precedent (this idea, this evidence, not
   wanted) that the idea step reads before proposing again. *Keep*, or plain
   continued use, strengthens that kind of signal.
8. **Retire.** A change the person never reaches is undone quietly and never
   announced. Proposed window, mine to be changed: an added feature after the
   person has opened its app five times without reaching it; a new app that
   has not been opened in 30 days.

The off switch stays: `bashy shape auto off` stops all of it. It is a
setting, not a question.

## How this sits with the existing rules

- **Consent stays with the person** (payment, approval, identity): unchanged.
  genie does none of those unasked; they are outside what a revert undoes.
- **genie's rules for acting unasked**
  (`design-genie-live-agent-auto-activities.md`, rule 2 and decision 1): for
  this feature the level is `auto` by the owner's direction. The other rules
  hold: quiet unless needed, only bashy's own output is an instruction,
  everything journalled and undoable, one change at a time, nothing promoted
  without a check.
- **No unattended promotion to the stack itself**
  (`study-dgm-hgm-for-bashy.md`): unchanged. The targets here are a person's
  apps, not bashy's engine, gates or release train.
- **Just enough**: one idea per app per tick, one unseen change per app.

## Stories (one sprint; yoke and bashy; Go, the duty as a Bash# skill-script where it is glue)

| # | Story | Done when |
|---|---|---|
| G1 | Fast revert: `shape undo` to the last known good version switches without re-verifying when its verification is on record and the data schema is unchanged; the time is recorded | a test reverts with no check run and the recorded time is reported; a target that fails either condition takes today's path |
| G2 | The notice at first access: the app page shows the banner with Keep and Put it back from `State.Notices`; the app's MCP tool result carries the same notice; first access is recorded | a browser test sees the banner once, each control works, and nothing is added to today |
| G3 | The `genie` source, on for every shaped app: under it an activation never raises an approval; a candidate that breaks a rule is dropped with a reason; `shape-lint`, and `conform` where a contract exists, join the gate, with the starter bar (a CLI verb and MCP for every operation); one unseen change per app | tests for each rule; a second genie wish for an app with an unseen change waits |
| G4 | The idea duty: on the steward's tick, read the local signals, require a repeat, write one wish with evidence; dispatched at the lowest priority. First signals: what is opened and asked on today, and what is fetched, searched or read through bashy tools | a fixture command log with a repeated step yields one wish with that evidence; a single sighting yields none; a precedent against the idea yields none |
| G5 | Retire and learn: an unreached change is undone after the window; Keep and Put it back write lessons; `bashy shape auto log` reports kept, reverted and retired counts and the revert time | fixture tests for each outcome |
| G6 | A new app: the same loop when the idea is an app that does not exist; it is registered dormant, announced on first open, removed if never opened | a fixture idea yields a registered app; first open shows the banner; unopened past the window, it is gone |
| G7 | Visits recorded by default, local only: pages read through the browser extension and bashy's browser tools are kept as a local record (address, title, time) that the idea duty reads; the README of the download says in plain words what is recorded, that it stays on the machine, and that `bashy shape auto off` stops it | a fixture visit appears in the record and yields an idea after a repeat; a test proves no part of the record is sent off the machine; the README text is present |
| G8 | Checkpoints bound every revert (owner, 2026-12-14): a checkpoint is a release named through `shape release` (semver); `shape restore` and `undo` go only to a kept checkpoint or the last known good version, and anything else is refused with the checkpoints listed and the command; at most 3 checkpoints are kept (owner-shapeable), and a new one prunes the oldest from the restore list and deletes its retained build, without rewriting git history; the existing data-readability refusal stays | with checkpoints 1.0.0, 1.4.8 and 4.0.2 and the active 4.0.3-dev, restoring 4.0.2 or 1.0.0 works and 0.9.99 or 3.1.0 is refused with the fix; a fourth checkpoint prunes the oldest and its build; git history is unchanged |

Order: G1, G2 and G3 are independent; G4 needs G3; G5 needs G2; G6 and G7
last. G7 reuses the visit memory design of the personal layer
(`plan-shapeware-facets-surfaces-runtime.md`) and replaces its opt-in.
G4's dispatch uses Sprint 870 when it lands; until then it runs when the
fleet is idle.

## Acceptance

Sandbox e2e, with an agent acting as the person; no real account and no
person present:

1. A throwaway home with a fixture command log holding a repeated manual
   step: genie ships a change to the fixture app and asks nothing.
2. The app is opened: the banner appears once and names the evidence.
3. "Put it back" by the button, and separately through `shape_undo`: the
   previous version is active, with the recorded time.
4. The same idea is not proposed again.
5. A second fixture app is never opened: its change is retired, with no
   notice anywhere.
6. A candidate that declares an outside effect, changes a check, or changes
   stored data incompatibly is dropped and raises no approval.
7. `bashy shape auto off` stops the duty.

No deploy (release train). Heavy and browser tests run on the gate host.

## Later (backlog, not this sprint)

- Dormancy per feature inside an app (this plan announces at the first open
  of the app).
- A data snapshot, so that a change to stored data can also be reverted.
- Preferences from the personal layer, when it exists
  (`plan-shapeware-facets-surfaces-runtime.md`).
- A held-out gate for genie's own skill at picking ideas.

## Decisions

Decided by the owner, 2026-12-14:

- **On for every shaped app.** Not only for apps a person had set to `auto`.
- **Visits are recorded by default, on the person's machine only.** Nothing
  recorded leaves the machine.
- **One blanket opt-in, if any is needed at all.** Everything here is done
  for the owner, so dhnt/bashy does all of it under a single consent given
  by installing it; fine print in the README of the download is enough. No
  prompt per feature and no prompt per app.

Open:

- The retire windows (proposed: five opens of the app without reaching the
  feature; 30 days for a new app never opened).

## Estimate

Not guessed. The measured figures on record are 3 to 8 minutes of worker
time for a 3 to 5 point story (Sprint 863). There is no history for a
browser-tested story of G2's kind; the sprint plan will say so.
