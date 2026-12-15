# Fleet dispatch: one decision over the readings bashy already takes

Design approved 2026-12-14. Sprint 870 implementation is pending owner review.

The request: research the state of the art and design a better way to manage
the fleet of agents on the outpost as resources, for optimal utilization.

## Summary

The board, unnamed assignments, repair starts and agent leases share a
scoring function. It reads cached account windows, host pressure and live
runs. The local dispatcher keeps a locked inventory of sessions and leases.

## Why it is critical: heal, repair and learn run unattended

Owner note, 2026-12-14: this feature is critical to the automatic heal,
repair and learn support of software shaping in the dhnt/bashy stack.

Those loops are one pipeline (`sprint-851-master-execution-plan.md`):
signal, intake, decide, act, verify, lesson. The act stage hands a fix to an
agent with no person present to pick one. Without a dispatch decision the
loop has three ways to fail quietly: the one agent it names is throttled and
the fix waits; it takes a scarce high band for a small repair; or it spends
quota a planned sprint needed. So a heal or repair item is a pending item
like any other, with a priority, and the loop's act stage takes its agent
from the same decision as an unnamed `bashy sprint assign`. The measure
(quota lost at reset, idle-while-pending minutes) is also a learn signal.

The direction (owner, 2026-12-14): eventually dhnt/bashy builds and
maintains tools and apps for their human owners fully autonomously. Then no
manager session is present to ask for a dispatch, so three things follow,
none of them in this sprint: the decision is run by a standing loop (the
existing autopilot), not only by an unnamed assign; a person sets the budget
once and the limits bind without them; and the measure is what the loop
learns from. This sprint builds the decision and the measure those need.

For that reason the four stories are p1. Where the act stage picks its agent
today was not traced; the consumer story confirms it first.

## What the research found

Checked on 2026-12-14. Each item is marked: **read** (the source page was
read), **snippet** (search result or abstract only), **older** (standard
work from before 2025, not re-read).

No published system schedules several vendors' agent CLIs against several
subscription windows. Each product schedules only its own agents, and none
documents quota-aware pacing.

### How agent fleets are scheduled today

- Claude Code agent teams (experimental): a lead writes a shared task list
  with dependencies; teammates claim the next unblocked task under a file
  lock; hooks reject or extend work. Advice in the docs: start with 3-5
  teammates. **read** https://code.claude.com/docs/en/agent-teams
- Claude Code background sessions and batch: each session works in its own
  worktree; a batch splits one change across 5-30 subagents. **read**
  https://code.claude.com/docs/en/agents
- Gas Town: work is pushed onto an agent's hook and must run; a patrol
  watches workers for stuck runs; a daemon keeps them alive; a merge queue
  serializes merges. The author calls it experimental. **read**
  https://raw.githubusercontent.com/steveyegge/gastown/HEAD/docs/glossary.md
- GitHub: one issue can go to several vendors' agents at once, each opens a
  draft pull request, the person keeps the best. **snippet**
  https://github.blog/changelog/2026-02-04-claude-and-codex-are-now-available-in-public-preview-on-github/
- Session managers that give each agent a worktree (several open-source
  tools) have no scheduler. **snippet**

Not confirmed: how the hosted commercial agents queue work internally.

### Quota signals

- Claude Code gives its status-line script the 5-hour and 7-day used
  percentage and reset time, for subscribers, after the first response.
  **read** https://code.claude.com/docs/en/statusline
- Codex shows 5-hour and weekly percentage left and reset times in its
  status command; users report the 5-hour window varies by version and plan.
  **snippet** https://github.com/openai/codex-plugin-cc/issues/102
- Third-party monitors project burn rate inside a window and infer the limit
  from the 90th percentile of past windows. **snippet**
  https://github.com/Maciek-roboblog/Claude-Code-Usage-Monitor
- No quota metric was found in Gemini CLI telemetry. **snippet**
  https://geminicli.com/docs/cli/telemetry/

### Routing between cheap and strong models

- The classic routers (FrugalGPT, AutoMix, Hybrid LLM, RouteLLM) are
  measured on single-turn questions, not agentic coding. **older**
- A cheap model that scouts the repository and writes a verified handoff
  matched the best single model on SWE-bench Pro at about a fifth of the cost
  per solve. Always sending the task to the cheapest fixer with that handoff
  tied the routed system: the gain came from the handoff, not from the
  routing decision. **snippet** https://arxiv.org/abs/2608.04804
- Switching models in the middle of a task loses prompt-cache reuse.
  **snippet** https://arxiv.org/pdf/2610.15093
- Bandit routers with a budget pacer exist. **snippet**
  https://arxiv.org/abs/2508.21141

### Ideas from cluster schedulers that transfer

- Quota queues with borrowing (Kueue): each queue has a nominal quota and
  may borrow from idle queues in its group. **read**
  https://kueue.sigs.k8s.io/docs/concepts/cluster_queue
  Here: a subscription window is a queue whose quota refills on a timer, and
  metered accounts are the pool to borrow from.
- Filter, then score (the Kubernetes scheduler). **older**
- Backfill (Slurm): run short jobs in a gap when that delays nothing.
  **older** Here: spend a window's remainder before it resets.
- Add one, halve on trouble (AIMD concurrency limits). **older**

### How many agents

- Independent agents amplify errors 17.2 times, against 4.4 times with a
  central coordinator. Coordination helps parallelizable tasks by 80.8% and
  hurts sequential ones by 39-70%. **snippet**
  https://arxiv.org/abs/2512.08296
- About 19.8% of concurrent agent pull-request pairs conflict; about 42% of
  those conflicts are structural. **snippet**
  https://arxiv.org/abs/2607.04697

### Telemetry

- The OpenTelemetry conventions for agents are still in development.
  **read** https://opentelemetry.io/docs/specs/semconv/gen-ai/gen-ai-agent-spans/
- Claude Code exports token, cost, commit and active-time metrics, and no
  quota metric. **read** https://code.claude.com/docs/en/monitoring-usage

## Before Sprint 870

Inspected 2026-12-14. The first seven rows were read in the code; the
admission call path, the autopilot loop and the outpost side come from a
code map and were not traced.

| Reading | Where | State |
|---|---|---|
| Quota per account window: used %, reset, headroom, burn rate, exhausts-at, suggested workers | `yoke/pkg/llmbudget/quota.go` (`QuotaRow`), `forecast.go` (`AccountForecast`) | works; seats read it only as a floor |
| Idle, busy and cooling agents per provider and band | `yoke/pkg/resources/fleet.go` | works |
| Verdict OPTIMAL, UNDER-UTILIZED or SATURATED, with item and agent pairs | `yoke/pkg/resources/utilization.go` | shown on the board and by `bashy resources utilization`; no caller acts on it |
| The pairing rule | `matchAssignments`, same file | band only; ignores quota, reset time, lane, priority and repo |
| Worker pick for a story | `ladder.ScheduleStory` (`yoke/pkg/ladder/scheduler.go`), `seatPool` and `SeatQuotaStatus` (`yoke/pkg/weave/sprint_seats.go`) | rating and track record; quota only as a floor |
| Admission limits: concurrency, host slots, memory | `llmbudget.Constraint`, `beginWeaveAdmission` (`yoke/pkg/weave/weave_resource_admission.go`) | the mechanism works; a policy file with no constraints binds no limit |
| Measured durations and holds | `bashy otel query durations`, `holds` (Sprint 862) | works |
| Throttle detection, cooldowns, stuck-run health | `yoke/pkg/weave` (`weave_throttle.go`, `weave_cooldown.go`, `weave_health.go`, `weave_immune.go`) | works, per queue |

The gap is not a missing scheduler service. It is the decision and its
consumer.

## Objective

Accepted stories per quota window, within host capacity and a run cap per
repo. The invariant already in the code stays the test: idle is acceptable
only when nothing is pending or every qualified agent is busy.

## Design

Four resources, each already recorded:

- **account window**: renewable quota (flat subscription, metered key, local);
- **host**: bin capacity (slots, memory, pressure);
- **agent binding** (tool:model): the executor, with a band and a rating;
- **repo**: the conflict domain.

One decision, filter then score, in place of the band-only pairing.

1. **Filter.** An agent is out for an item when its band is below the item's
   floor; it is cooling down; its headroom is under the floor
   (`SeatQuotaStatus`, reused); the host would not admit the run (the
   existing pressure check); the repo is at its run cap (default 3); or the
   vendor is at its cap (the existing rule: caps per vendor, no hardcoded
   vendor list).
2. **Score** what remains, highest first:
   - lane: a flat subscription with spare quota, then local, then metered
     (metered still needs the existing `--allow-premium`);
   - expiring surplus: the quota the forecast says will be unused at the
     reset, weighted by how soon the reset is. This is the new signal;
   - weekly pace: an account ahead of an even weekly pace scores lower, so
     one day cannot spend the week;
   - the lowest qualified band (the existing band-floor rule);
   - ladder rating as the tie-break.
3. **Order items** by priority, then band, so a scarce high band is kept for
   work that needs it, as today.
4. **Output is data.** Each assignment carries its score parts, the source
   of each, and the command that performs it. A reading with no history says
   so; it is never guessed.

Limits stay observe-only in this sprint, in line with the existing budget
experiment. The repo and vendor caps act only inside the scoring, and no new
admission limit is enforced. Whether derived default limits should bind when
no policy declares any is the owner's policy decision, asked once the measure
below has numbers.

## Sprint 870 dispatch stories

All in `yoke`, in Go, with targeted tests.

- **Quota on the fleet reading.** `CollectFleetResources` joins each idle
  agent with its account's quota row and forecast: lane, headroom, reset
  time, expiring surplus, suggested workers. Unknown stays unknown.
- **Filter and score.** The decision above replaces `matchAssignments`;
  `PendingItem` gains priority and repo; `bashy resources utilization
  --json` shows the score parts and the command per assignment.
- **One consumer.** `bashy sprint assign` with no agent named picks from the
  same decision, and the existing UNDER-UTILIZED notice to the sprint manager
  carries the assign command. A named assign is unchanged.
- **The measure.** `bashy resources utilization --history`: per account
  window, the quota unused at reset; idle-while-pending minutes; accepted
  stories per quota-%. It reads the forecast history and the sprint threads.
  This is the before and after number that says whether the design is better.

## Agent pool and leases (owner, 2026-12-14)

Owner direction, added after the plan-work-review session
(`model-plan-work-review-session.md`), where the one manual step left was a
person starting a worker session: **the dispatcher manages live agent
instances and their life cycle, separately from their use.** A supervisor or a
sprint manager never starts or stops an agent itself; it requests one from the
dispatcher.

- **The pool is per outpost.** It holds instances of an agent binding
  (tool:model) at a band, started as steerable background sessions (`bashy chat
  -i --agent` on a pty), so nobody opens a window and a person can still attach.
- **Sizing.** Per vendor a minimum and a maximum of instances. The default is
  0 and 1 (owner, 2026-12-14): used as a command the pool keeps nothing warm,
  starts one instance on demand for a lease and stops it on release. An
  outpost that runs the dispatcher as a background service sets its own bounds
  for its bound vendors, such as 1 and 3. Both are clamped by host pressure
  (memory, CPU and disk per instance), by the vendor account's quota window
  (no warm instance for a window with no headroom) and by a total cap. Under pressure the pool shrinks toward 0, not
  toward the minimum.
- **Leases.** A request states the band floor, a vendor preference, the repo
  and the role (manager or worker). The filter-and-score decision above picks a
  warm instance or starts one within the caps. A lease is exclusive (one agent,
  one run).
- **Recycle on release.** When the lease ends (the sprint ends or the lease is
  handed back), the instance stops and a fresh one is started to keep the
  minimum: fresh context per sprint, no context carried between sprints.
- **Health.** Idle instances are probed with the existing headless probe; a
  signed-out or hung instance is replaced and reported as a venue state.
- **Handoff uses it.** `bashy sprint handoff N --to band:L4 --reviewer SEAT -m
  BRIEF` leases an instance and hands off to it; the lease ends with the
  sprint.

Two stories join Sprint 870 for this (the pool life cycle; leases and the
handoff). Dispatch across outposts and owners in one circle or group is Sprint
872, below.

### Running the local dispatcher

The outpost owner chooses the bindings in
`$BASHY_HOME/fleet/pool/settings.json` (default `~/.bashy/fleet/pool/settings.json`).
The following example uses a catalog binding named `worker` and its tool
`example`. Replace those names with the local binding and tool.

```json
{
  "bindings": ["worker"],
  "vendors": {"example": {"min": 1, "max": 3}},
  "total": 8,
  "memory_bytes": 536870912,
  "disk_bytes": 268435456,
  "cpu": 0.25
}
```

Only listed bindings can be started. The `vendors` entry is a service
setting that keeps one instance warm; leave it out and the default (min 0,
max 1) starts one only for a lease. The other numbers are defaults. CPU is
in free cores per instance. The dispatcher runs one pass with
`bashy fleet pool reconcile` or repeats with `--watch`. Probes can consume
vendor quota. `bashy fleet pool status --json` reads the inventory and caps
without starting sessions. A band request also reconciles the pool.

From the repository, a manager can use
`bashy sprint handoff N --to band:L4 --reviewer SEAT -m "BRIEF"`.
An optional `--vendor TOOL` states a preference. The handoff names the
leased instance in the thread. The recipient takes the sprint under that
name. Handing back to the reviewer or ending the sprint recycles the
instance. Active leases survive pressure reductions.

### Reading the baseline

`bashy resources utilization --json` reports the score, evidence and command
for each suggestion. `--history --json` reads completed cycles. Unused
quota is 100 minus the observed peak. The acceptance rate counts submitted
work accepted in that cycle where usage identifies a single account for
the submitter. Consecutive `--watch` readings measure idle agent-minutes
while work was pending. A gap between claims is a separate proxy. A missing
measurement remains null.

## Sprint 872: leases across outposts in a circle

Each outpost's pool advertises spare capacity (binding, band, quota window,
the owner's terms from the card, Sprint 866) to members of the same circle or
group only. `handoff --to band:L4 --circle NAME` may lease a member's instance.
The request travels as a directive through the hub relay with the existing
checks (authenticity, membership admission, the hosting owner's approval rule;
the hub is an untrusted relay). The remote worker works in its own clone and
pushes a branch; the reviewer reviews it as any other. The hosting owner's
quota is spent under their terms, and the review leaves a signed standing
record (Sprint 866) for both seats. Sandbox e2e with two owners and fake
agents on the Sprint 859 harness.

### Pairing and review

The two paired outposts use the existing circle delivery buffer. The host
answers capacity queries on demand. Each directive and reply is encrypted
and authenticated with a separate random 32-byte key per pair and audience.
Exchange it privately outside the hub. Keep the key out of cards, messages,
repositories and sprint evidence.

On each outpost create a private (0600) JSON array in
`$BASHY_HOME/fleet/pool/circles.json`. Each entry names the local and
remote profile IDs (`Self`, `Peer`), their paired outpost IDs (`Host`,
`PeerHost`), the same `Circle` and the base64 pairing key in `Secret`.
Reverse the local and remote IDs on the other side. For `group:NAME`, set
`TransportCircle` on both sides to a shared circle for message delivery.
The host still checks group membership.

On the serving side set `Email` to the member's synced contact address,
`Repo` to the owner-selected Git origin and `Share` to true. Run
`bashy contacts sync`, grant the member bashy-mcp access and publish
`agent:BINDING` with skills and terms on that audience's card. Enable the
same binding in pool settings. A matching host rule in
`$BASHY_HOME/approve-rules.yaml` and a separate owner decision on the exact
request are both required. An example for one pair follows.

```yaml
rules:
  - id: team-worker
    match: {kind: approval, labels: [pool-lease, circle:team, member:builder, binding:worker]}
    allow: approve
```

### Circle worker isolation

The host currently offers only Codex on macOS with native containment.
Other bindings and platforms fail closed. Set a credential-free HTTPS origin
readable by the host clone step. Supply dedicated `BASHY_CIRCLE_OPENAI_KEY`
and `BASHY_CIRCLE_GIT_TOKEN` to the serving process only. Scope them to
the lending budget and the one repository. Neither goes to the worker.
The host brokers the Responses API and Git smart HTTP on one temporary
loopback port. A push may only create the assigned review branch once.

The worker receives one brief over stdin with Codex workspace-write and
approvals disabled. The outer sandbox confines persistent writes to the
clone, supplies a disposable home and temp directory, and denies other
network destinations. Recognized requests for secrets, deletion or
privilege changes are refused before cloning and reported to the local
supervisor or steward. The sandbox applies regardless of wording.
Local pool launches keep their usual configuration.

Run `bashy sprint pool-serve team builder` on the host. Keep it running
through release. Turning off sharing withdraws offers and blocks new leases.
The conductor selects an unclaimed story with
`bashy sprint handoff N --to band:L4 --circle team --todo STORY --reviewer SEAT -m BRIEF`.
Keep the brief within the relay's 8 KiB limit including encryption and
envelope overhead. The host starts the worker in a fresh clone. The handoff
prints the branch to review. Record the push with normal `sprint submit`
on the requesting board. The designated reviewer takes the sprint and uses
`sprint accept` with `--points` and evidence naming the reviewed branch.
At sprint end both owners sign the rated delivery and keep matching
`standing-*.json` records in their private pool directories. If the host
is offline, restore the connection and retry end. The host retains the
worker clone for inspection.

## Pool sessions and a tool's trust prompt (yolo)

Owner direction, 2026-12-14, after a real lease check with a Codex binding: a
pool session started in a folder its tool had not seen stopped at the tool's
"Trust this folder?" dialog. The handoff still reported the brief delivered
and the session leased, so an unattended lease in a new checkout stalls with
nothing saying why (todo 6eca723ea504).

The fix is one setting, `yolo`, the same word `bashy chat --yolo` already
uses, and it works the same way for every tool:

- **One word, translated per tool** (owner, 2026-12-14). `yolo` is the
  dhnt/bashy flag for "override". No tool is assumed to share it: bashy
  translates it into each tool's own flags and settings from the tool's
  catalog entry (its approval kill-switch, its trust preseed), as
  `pkg/agentlaunch` already does for `bashy chat --yolo`. A tool with no
  declared translation gets the visible gate answered, never a guessed flag.
- **Command flag.** `--yolo` on the commands that start a pool session
  (`bashy sprint handoff ... --to band:LN` and `bashy fleet pool reconcile`).
- **Configuration.** `"yolo": true` in `fleet/pool/settings.json` makes it the
  outpost's default; the flag overrides the setting for one call.
- **With yolo on**, the pool clears the tool's first-run trust gate for the
  folder the session starts in, by the tool's declared trust preseed where it
  has one and otherwise by answering the visible gate, so the brief reaches
  the model with no person present.
- **With yolo off** (the default), a session that is sitting at a trust gate
  is not reported ready: the start fails loudly, stops the session, and the
  error names the command that fixes it (`--yolo`, or the setting).

Acceptance: tests that fail without the change, with a fake tool that shows a
trust gate: yolo off fails with the fix named and leaves no process; the flag
and the setting each let the brief through; the flag overrides the setting.
`bashy fleet pool --help` documents both.

## Sprint 878: clean handback and session files in the active home

Two gaps found on Sprint 877, the first real dispatch run.

- **Handback from a leased manager.** When the leased manager hands the
  sprint back, the release runs inside the session being stopped. The
  process exits but the pool still records the session as leased until a
  later reconcile, and a vendor at max 1 refuses the next lease until then.
  After the fix a handback from inside the leased session leaves no leased
  record and no process, with no reconcile in between, and the next lease
  for that vendor succeeds at once.
- **Session files follow the active home.** `bashy chat` writes its session
  records, capture logs and control sockets under the login home even when
  `BASHY_HOME` names another one, so an isolated run leaves files in the
  real home. After the fix they are written under `BASHY_HOME` when it is
  set. With it unset nothing moves. The control socket path stays short
  enough for a unix socket address.

Each fix has a test that fails without it.

## Backlog

- Settle actual usage for vendor CLI runs; admission marks them unknown and
  never settles.
- The outpost advertises agent seats and their quota to the sphere, for
  dispatch across hosts (relates to todo 7f16a82a and Sprint 846 G8).
- Later mechanisms, each waiting for a measured gap: a scout handoff before
  escalation; add-one, halve-on-throttle concurrency; several attempts in
  parallel for hard stories; file-set overlap in place of the flat repo cap;
  a serialized merge queue.

Noted and not touched: `bashy/docs/band-ladder.md` and Sprint 712 D19 name
bands L3 and L4 differently.

## Acceptance

Each story's tests fail without its change; the three verdicts are unchanged
for the existing fixtures; on real data, `bashy resources utilization --json`
shows scored assignments with sources and `--history` gives baseline figures
from real cycles. No deploy (release train).
