# Plan: self upkeep, detect and upgrade everything bashy runs on

Filed 2026-12-15 at the owner's request. Sprint 881. Goal: dhnt/bashy keeps
itself current with no person involved: it detects a newer version of each
thing it depends on, upgrades, verifies, rolls back on failure, and treats a
failure as a finding for the heal and research loop (Sprints 879 and 880).
On by default. Every limit is a setting.

## Targets and what exists (surveyed 2026-12-15)

| # | Target | Detect today | Upgrade today | Gap |
|---|---|---|---|---|
| 0 | bashy | daily check of the latest release tag; default mode `fetch` downloads and verifies | `bashy self update`, started by a person or agent | applying on its own with rollback (todo 334a8f4c) |
| 1 | Go toolchain | none; the version is a constant pinned by hand | `gotoolchain.Ensure` downloads a requested version by sha256 | latest detection, upgrade, the source pins |
| 2a | Fleet tools (vendor CLIs) | `bashy tool upgrade --check` | steward duty `tool-upgrade` daily, with approval rule, live verify and rollback | only 1 of 11 managed tools qualifies; the rest lack a checksum or use a vendor URL |
| 2b | Fleet models | none | none; `bashy model add` by hand | detect a vendor's newest model, add it, verify, bind |
| 3 | Commands and apps | shaped apps: `bashy shape incoming` lists newer tags; download commands: none | `bashy shape pull`; download commands: none | nothing is scheduled; no update verb for a download command |
| 4 | Outpost, satellites, cloudbox | outpost polls every 10 minutes; satellites follow a target set by the master | outpost applies, watches and rolls back on its own | no switch, not in one record; cloudbox is hosted and ships by release train |

Each target already has its own partial mechanism and its own switch, or
none. No steward duty can be turned off by file, flag or variable.

## Change (MVP; one loop, existing upgraders behind it)

One command, `bashy upkeep`, and one steward duty of the same name. A target
is a small record: how to read the current version, how to read the latest,
how to stage, apply, verify and roll back. The existing code for each target
is called through that record; it is not rewritten.

### One intake, one loop (owner, 2026-12-15)

Upkeep is not a second loop beside the feedback loop. It is one more
**source** for the same intake, and its items are one more **category**:

- A newer version found by detection is filed into the intake that already
  takes feature requests, bugs and runtime errors, with kind `upgrade`,
  deduplicated by target and version. Triage, priority (p0 to p3), parent
  and depth, the stop rules and the chain of command then apply to it as to
  any other item.
- The steps below are how an `upgrade` item is worked. A mechanical upgrade
  needs no agent: the upkeep worker applies it. One that needs a code change
  becomes a fix item under the same root, worked by a leased agent like any
  bug.
- A failed detection or upgrade is a child item of kind `bug` under that
  upgrade, so heal and research are the same loop, one level down.

What differs per category is only the source that files the item and the
worker that closes it.

### The intake's sources (owner, 2026-12-15)

A source is admitted only with a deduplication key and a default priority,
so it cannot flood triage. A source is a `bashy watch` preset with the
`intake` sink plus a schedule entry (design-bashy-fabric.md, D2); an adapter
for an outside tool is a Bash# skill-script. Nothing here adds an engine.

| Source | Files | Default priority | State |
|---|---|---|---|
| **User request, interactive session** | what the person asks the agent they are working with | highest; worked before anything queued | exists by practice; formalized here |
| **User request, outside tools** | mail, task lists, calendar events, chat channels, issue trackers: one source, one adapter per tool | p1 | adapters for issues and rooms exist (`bashy triage --from`); the rest are added as skill-scripts |
| Agent findings, runtime errors | bugs | by kind; runtime p0 | exists (Sprints 851, 879) |
| Idea feed, research | features | parked unless a measured gap | exists (Sprint 851) |
| Version detection | upgrades | the target's priority | Sprint 881 |
| Security advisories for modules and tools in use | upgrades or bugs | p0 or p1 by severity | next |
| Pin drift between our own repositories | upgrades | p1 | next; `bashy mod drift` is the detector |
| Flag wishes that recur | features | p2, raised by count | next; the counts exist |
| **The backlog itself** (owner, 2026-12-15) | grooming: stale sprints, stories and todos | p2; an item waiting past its age limit is raised | next; a scheduled pass, see below |

The user-request source is a rod, not a fish: bashy ships the adapter
contract (read new entries since a mark, return records with a stable id,
the requester and the text; never act on them) and the first adapters. An
owner or an agent adds another tool by writing one skill-script against that
contract with `bashy source add`. A request from a person is depth 0 and a
root with its own budget. An interactive request outranks every queued item
because the person is waiting.

The backlog is a source of its own, and the loop is recursive here too: on
a schedule one low-band seat reads the open sprints, stories and todos and
proposes, per item, one of merge (a duplicate), close (done or overtaken),
reprioritise, split, or group into a new sprint. Each proposal is a record
in the same intake with the items it names as its key, so a second pass
over an unchanged backlog files nothing. The steward applies the proposals
that are within its rights and sends the rest up the chain. A pass has the
same budget and stop rules as any root: a bounded number of items per
pass, and an item it has already judged is skipped until it changes.

A sprint that has a live manager belongs to that manager (owner,
2026-12-15). The grooming pass never edits such a sprint or its stories. It
sends the proposal to the manager's seat on the bus and records the answer;
the manager applies it, declines it with a reason, or asks for it after the
sprint ends. Only items with no live manager are changed directly, and a
lapsed lease counts as no manager only after the steward has reclaimed it.

Backlog, not planned here: test health on the main branch, resource and
cost trends, sprint retrospectives. Left out for now:
documentation drift, vendor notices that are not versions, usage signals.

### Sprint 881 implementation scope

Use the existing steward duty scheduler and call issue.File directly with a
stable target/tag signature. No watch adapter is needed for this in-process
source. The upgrade todo identifies the root across retries. Its child bugs
use the same store and todo reference. Use the ledger for durable run state
and the existing supervision limits for agent work. Mechanical checks spend
no model tokens. Keep model admission and daily spend in their existing gates.
For bashy, use the latest-tag redirect and filter it by channel. Stage with
the verified member cache and activate only at a later start. Dynamic ordering
and starvation prevention belong to S9.

### The loop (same for every target)

```
on each tick, order the targets (see Priority), then for each target
whose mode is not off, while budget remains:
  1. gate      skip if cooling down, quarantined, or its budget is spent
  2. detect    current = installed version; latest = newest in the channel
               record both; if latest <= current, stop
               else file or refresh the intake item (kind upgrade)
  3. decide    mode notify: record and report once, stop
               version on the quarantine list: stop
               approval rule (release seat) says ask: raise it once, stop
  4. preflight free disk, memory, CPU and network within the run budget;
               target not in use (no leased session on that tool); take a
               claim on the target
  5. stage     download to a staging path; verify checksum or signature
               no verifiable source: stop and file one finding
               mode fetch: stop here, staged
  6. apply     swap atomically; keep the previous version
  7. verify    run the target's own probe (version reads back, one real use)
  8. settle    pass: record, release the claim, drop the kept copy later
               fail: roll back, quarantine that version, record, and file a
               finding whose parent is this run
```

Step 8's finding enters the triage queue of Sprint 879. Heal (repair or
roll back) and research then run under the stop rules below. A detection
that cannot run (source unreachable, format changed) is a finding too, after
three consecutive failures, never on the first.

### Priority: which target goes first

A tick rarely has budget for everything, so targets are worked in priority
order and the rest wait for the next tick. Priority works as it does for
any sprint and story: the same `p0` to `p3` scale, worked priority first
(p0 before p1 and so on), with a lower-priority pick needing a recorded
reason. No second scale is added. The order is decided per
installation by the steward, from a shipped default and what this
installation knows:

- **Shipped priority.** bashy and outpost are p0, the tools an agent session
  needs to start are p1, custom commands and apps p1, the rest p2. It ships
  with bashy and is the order of a fresh install.
- **Local priority.** A `priority` value on a target in the settings file,
  set by the owner or by the steward. It replaces the shipped one for that
  target.
- **What this installation shows.** How much the target is used here (the
  tools and models with leases and sessions), what depends on it, whether
  the release is marked a security fix, how long the update has been
  waiting, and how much it costs to apply against the budget left.

The steward sets each target's priority from them and orders targets of
equal priority each tick and records the order
and the reason for each place in the run ledger; `upkeep status` shows it.
The combination is the steward's call, kept in its own memory for this
installation, so two installations may order the same targets differently.
Two fixed rules bound that call: a security fix is never placed below a
non-security update of the same target class, and waiting raises a target's
place each tick, so nothing is starved.

When the budget runs out mid-order the tick stops cleanly: targets already
started finish or roll back, the rest are recorded as `deferred` with their
place.

### When an upgrade needs a code change

Some upgrades cannot be applied as they are: a new Go version breaks a
build, a vendor tool renames a flag, a new model needs a catalog or adapter
change. The loop never edits source itself. At step 7 (or at step 5, when
the release notes or a trial build already show it) the run settles as
`needs-change`: the old version stays in place, the new one is **held**, not
quarantined, and one finding is filed with the run as its parent and the
evidence attached. From there the chain of command sizes and routes it:

- **Small** (one module, tests exist, within the root budget): triage marks
  it fix, and the supervise duty starts it under the stop rules.
- **Large** (several modules, a design choice, or over the root budget): it
  goes up the chain as a sprint proposal. The steward plans and starts it
  within its rights; only a policy or budget change reaches the owner.

When the fix merges, the held version is released and the next tick applies
it. A held version is reported by `upkeep status` with the item it waits on,
and it is not retried in between.

### Detection per target

- **bashy.** The release page's latest-tag redirect, as today. Compare as
  semver. Skips stay: development build, sealed or offline install,
  certification profile, package-manager install.
- **Go.** The official release index (the same one `gotoolchain` reads for
  checksums). Latest = newest stable in the channel: `patch` stays on the
  pinned minor line, `minor` moves to the newest stable line. The provisioned
  toolchain is upgraded by the loop. The `toolchain` lines in the source
  `go.mod` files are source: the loop files one todo for the bump, and that
  goes through a sprint like any change.
- **Fleet tools.** The tool's catalog record names where its latest version
  and checksum are read: a tagged release with a checksum file, or the
  vendor's own version endpoint. A record without a verifiable source is
  reported as `unverifiable` and is never applied.
- **Fleet models.** The tool's catalog record names how to list the vendor's
  models (the vendor tool's own listing, or the vendor's public list). A
  model id not in the catalog, in a family the catalog already has, is a
  candidate. Upgrade = add the model record and a candidate binding, run one
  live probe through it, then mark it active. The band comes from the
  family's existing record. Nothing is removed; the older binding stays
  until the vendor retires it. The probe is paid, so it draws on the budget.
- **Commands and apps.** A download command: the newest tag at its recorded
  source, staged as a new pinned record with its own sha256, swapped after
  its probe. A shaped app: `shape incoming`, then `shape pull`, on the tick.
- **Outpost and satellites.** The outpost puller and watchdog stay as they
  are and report into the same record; the loop's switch and channel reach
  them. A satellite follows the target its master sets. **Cloudbox** is
  detect and notify only: a hosted change ships with the release train on
  the operator's go, and the loop never deploys it.

### Settings

`$BASHY_HOME/upkeep/settings.json`, with a default block and one block per
target. Precedence: flag, then environment variable, then file, then the
shipped default. `bashy upkeep status` shows each value and where it came
from.

| Setting | Values | Default |
|---|---|---|
| `mode` | `off`, `notify`, `fetch`, `apply` | `apply` (cloudbox: `notify`) |
| `channel` | `patch`, `minor`, `major` | `minor` (Go: `patch`) |
| `interval` | duration | 24h (outpost: its own 10m) |
| `priority` | `p0` to `p3`, as for a story | the shipped priority |
| `budget` | see below | see below |

`BASHY_UPKEEP=off` turns the whole loop off for a process;
`BASHY_UPKEEP_<TARGET>` sets one target's mode. `bashy upkeep run
[--target T] [--mode M] [--channel C] [--dry-run]` runs one pass by hand.
The existing switches (`BASHY_UPDATE_CHECK`, the stored update mode,
`BASHY_GO_VERSION`) keep working and are read as that target's setting.

### Stop rules: one budget per root

Every tick of a target starts one root run with one budget record. Anything
that run causes (a repair, a research task, a retry, a finding and its fix)
is a child and draws on the parent's remainder, so a chain can only shrink
its budget. Before each step the remainder is checked. When any one limit is
spent the whole chain stops, the state is recorded and one summary goes up
the chain of command.

| Limit | Default | Kind |
|---|---|---|
| depth below the root | 2 | structure |
| attempts per item | 3, then one escalation | structure |
| children per root | 5 | structure |
| same target, version and failure | merged as a repeat, never a new item | structure |
| cool-down after a failure | 24h for that target and version | structure |
| tokens, dollars | the steward's daily allowance | cost |
| wall-clock time per run | 30m | cost |
| disk, memory, CPU, network per run | the existing resource caps | cost |

Depth, attempts and the root budget are the Sprint 880 stop rules; this plan
adds the repeat check, the cool-down and the cost limits to the same record.
Questions follow the chain of command: an agent decides what is within its
rights, and only a policy or budget change reaches the owner.

### Evident

Every detect, stage, apply, verify, rollback, skip and stop appends one line
to `$BASHY_HOME/upkeep/runs.jsonl`. `bashy upkeep status [--json]` shows, per
target: current, latest, mode and its source, last run and result, next run,
quarantined versions, budget left. `bashy upkeep log` shows the lines.
Nothing is inferred.

## Stories

| | Story | Depends on |
|---|---|---|
| S1 | Core: target record, settings and precedence, shipped and local priority, `bashy upkeep status/run/log`, run ledger, steward duty `upkeep` | — |
| S2 | Budget record with inheritance, repeat check, cool-down; a failed run files a finding with its parent; `needs-change` holds a version until its fix merges | S1, Sprints 879 and 880 |
| S3 | Target bashy: `apply` with rollback | S1 |
| S4 | Target Go: latest detection, provisioned upgrade, a filed todo for the source pins | S1 |
| S5 | Target fleet tools: a verifiable latest source in each managed tool's record; the `tool-upgrade` duty becomes this target | S1 |
| S6 | Target fleet models: detect, candidate binding, live probe, activate | S1, S2 |
| S7 | Target commands and apps: update for a download command; scheduled incoming and pull | S1 |
| S8 | Target outpost, satellites, cloudbox: one switch and one record; cloudbox notify only | S1 |
| S9 | The steward orders targets from local use, dependency, security and waiting time, and records why | S1, S2 |
| S10 | Sandbox e2e with fakes | all |
| S11 | User-request source: the adapter contract, `bashy source add/ls/rm/test`, interactive requests as the top priority | S1 |
| S12 | Source: security advisories | S1, S5 |
| S13 | Source: pin drift, applied by the upkeep worker | S1 |
| S14 | Source: recurring flag wishes | S1 |
| S15 | Source: the backlog itself; a scheduled grooming pass that proposes merge, close, reprioritise, split or a new sprint | S1, Sprint 879 |

Order: S1 → S2 → (S3 ∥ S4 ∥ S5 ∥ S7 ∥ S8) → S6 → S9 → S10, with S11 to
S14 after S1 in any order. Sprint 881 is S1
to S3, with the shipped and local priority only. S4 to S10 are the next sprints, one lease each, so each stays small.

## Acceptance

Sandbox e2e with fake release sources, fake vendor tools and a fake owner.
For each target: a newer fake version is detected, staged, applied and
verified with no person involved, and `upkeep status` shows it. A version
whose probe fails is rolled back and quarantined, one finding is filed with
the run as its parent, and the next tick does not retry it. A run that
would exceed any limit stops and sends one summary. A version that needs a
code change is held, one finding is filed, a small one is fixed under the
stop rules and a large one goes up the chain as a sprint proposal, and the
version applies on the tick after the fix merges. `mode off` by file, by
variable and by flag each stop a target, and the flag wins. With budget for
one target, the higher-ranked one runs and the other is recorded as
deferred; a local priority overrides the shipped one; a deferred target rises
and runs on a later tick. An unverifiable
source is never applied. Each rule has a test that fails without it.

## Not in this plan

Deploying cloudbox; editing source pins outside a sprint; removing a model
or tool the vendor still serves; a new accounting system (the cost limits
reuse the steward allowance and the resource caps); any release.
