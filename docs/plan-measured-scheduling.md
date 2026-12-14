# Sprint 862 plan: measured durations and holds, and a schedule built from them

Filed 2026-12-13 as a card with four titled stories and no plan. Reviewed and
trimmed 2026-12-14 with the owner's go: two stories stay, two wait in the
backlog. The sprint is in backlog and runs after Sprint 865
(`sprint-865-master-execution-plan.md`).

## The problem

bashy plans and reports from guesses.

- ETAs came from a model's estimate. Owner rule (2026-12-13): an ETA comes
  from measured durations of the same task, lane and host, or says that
  there is no history.
- Sprint 849 ran independent stories one after another for hours. The real
  limit was one gate host, and collisions on it were never measured.
- The known numbers were collected by hand: gate 241-299 s, the release
  build 6-8 min, worker runs 3-48 min with a long tail.

## What exists (inspected 2026-12-14)

- `weave.run` spans with agent, band, tool:model, issue, outcome and gate
  result (`yoke/pkg/weave/weave_impl.go`).
- `bashy otel query history`: runs, failures and a median per command
  (`yoke/pkg/otelquery`, `yoke/pkg/telemetry`).
- `bashy resources queue` (holders and wait tickets), `usage`,
  `utilization`, `system`, `watch`, `pressure` (`yoke/pkg/resources`);
  `bashy claim` for hosts.
- `bashy sprint estimate` (blind estimates) and `bashy sprint monitor`
  (shared host and account resources).
- Missing: the planning keys on spans (kind, repo, size, venue); spans for
  story lifecycle, gate runs and release stages; hold and wait time as
  queryable data; a p50/p90 query per key; dependencies between stories; any
  schedule.

## What bashy needs to do

### S862.1 (cb39698b): measured durations and resource holds, queryable

1. Complete the keys on the spans that exist and add the missing spans:
   story lifecycle (claimed to accepted), gate run, release stage. Keys:
   kind, repo, size (points), agent and band, venue (host by role), outcome.
2. Record holds: holder, wait time and hold time for a capacity-limited
   resource (a gate host, a QA host, any registered resource), taken from
   the queue and claim events that already exist.
3. `bashy otel query durations --by KEYS [--json]`: runs, p50, p90 per key.
   `bashy otel query holds`: utilization and wait time per resource. With no
   history for a key the answer says so and names the closest measured key.
4. Bounded, agent-readable, and no prompt, path or secret in an attribute,
   like the other otel verbs.

Tests: keys present on the spans; a hold records wait and hold time; p50 and
p90 from a fixture store; a key with no history names the closest one; the
existing redaction test covers the new attributes.

### S862.2 (b9ca60bb): `bashy sprint plan --schedule` (MVP)

1. Dependencies as data: a story may list the stories it waits for
   (`depends` in the story record, `bashy todo edit ID --depends ID,...`).
   No field means independent. A project that does not use it loses nothing.
2. `bashy sprint plan N --schedule [--agents K] [--json]` reads stories,
   sizes, dependencies, the S862.1 durations (p50 for the plan, p90 for the
   risk line) and the capacity of each resource a story needs. It prints the
   critical path; the lower bound, the largest of (longest dependency chain,
   total work divided by agents, load on the busiest resource); the useful
   agent count; and one resource-feasible parallel schedule by
   critical-path-first list scheduling.
3. Every number names its source: measured (runs, p50, p90) or "no history,
   closest: KEY". A plan that rests mostly on missing history says so on its
   first line.
4. Data out through the CLI and the generic command tool; a person shapes
   the view.

Tests: a fixed graph with fixture durations gives the known critical path,
bound and a valid schedule (no dependency broken, no resource over
capacity); missing history is reported, never guessed; a cycle in `depends`
is refused with the fix.

## Order and dependencies

S862.1 first; S862.2 reads its query. S862.2's dependency field and graph
code do not need S862.1 and can be built in parallel against fixture
durations, then joined.

Other readers of S862.1: todo 1d43ddcd (check a long run mid-way against
history and sibling lanes) and Sprint 865 S4 (evidence for a resource
alarm).

## Backlog (not this sprint)

| Todo | What | Waits for |
|---|---|---|
| a9c00234 | Sprint-manager eval against the lower bound | S862.2 in use |
| cabb9cec | The same planner for shaped workflows | S862.2 in use |
| c987b91d | Exact solver, split advice, replan on an event | a measured gap in the MVP |
| 1d43ddcd | Mid-run check against history and sibling lanes | S862.1 |

## Shaping and composition

Two query verbs and one planning flag over plain data. The schedule is data;
a view of it is shaped by the person. `depends` is optional data on a story.
Nothing here is required of a project.

## Flow

1. After Sprint 865 closes. Heads current; claims; announce.
2. S862.1 and the graph half of S862.2 as parallel weave runs in yoke;
   targeted tests only; no VMs or containers on the dev box.
3. Review, merge, join S862.2 to the real query.
4. Check on real data: `bashy otel query durations --by kind,venue` on a
   host with history, and `bashy sprint plan --schedule` on a closed sprint,
   compared by hand with what happened.
5. Pin cascade, close, cleanup, report.

## Estimate

No measured history for stories of this kind and size yet, which is the gap
this sprint closes. Closest measured: 3 to 5 point stories took 3 to 30
minutes of worker time in Sprints 863 and 864. S862.1 touches several
emitters and is the larger one (8 points); S862.2 MVP is 5.

## Acceptance

Both stories' tests green and failing without their change; the two queries
answer from real spans on a host with history; a schedule for a closed
sprint is valid and every number names its source; pins current; cleanup
verified. No deploy (release train).
