# Sprint 865 master execution plan: agents fix agent-tool failures; managed tools upgrade themselves

Filed 2026-12-14 at the owner's request. Four stories in yoke and bashy, then
the pin cascade. No hub change, no migration, no deploy. The sprint is in
backlog; it starts on the owner's go.

## Origin

`bashy codex` ran the managed codex pin 0.171.0. The vendor's default model
had moved to one that version rejects, so the first turn failed inside the
vendor's screen with "model is not supported". bashy reported nothing. An
agent the owner called in reproduced it, re-pinned to 0.177.4 by hand (yoke
5c05aadf) and cascaded the pins. The claude pin failed the same way on
2026-11-23.

## Owner decisions (2026-12-14)

1. The bug: on an error in a `bashy <agent-tool>` command, bashy asks an agent
   to diagnose and fix it: the tool itself when it can still run, another
   agent when it cannot.
2. No per-failure detector. A preflight that compares model lists was
   rejected: bashy cannot foresee every failure. The fix is generic
   delegation.
3. The feature ("auto learn"): an app upgrades itself.
4. Decisions go through the chain of command, with a default policy for all
   app upgrades.
5. A designated chain for build, release and install is the owner's
   suggestion; the design was left to the planner. It is adopted below as
   data (S3).

## What exists (inspected 2026-12-14)

- Launch: `bashy/custom/internal/toolshortcut` runs `bashy chat -i --agent
  NAME`; `yoke/pkg/chat/interact.go` (`Interact`) runs the vendor screen.
  The session's byte stream is kept in a capture log
  (`yoke/pkg/chat/sessions.go`, `sessionLog`).
- The gap: `yoke/pkg/chat/chat.go` drops the vendor's exit status (`_ =
  exit`) and nothing reads the capture log when the session ends.
- Failure records: `feedback.Capture` (`yoke/pkg/feedback`), drained into
  todos, then routed by `yoke/pkg/shape/triage.go` on the autonomy level
  (observe, approve, auto).
- One-off agent task: `bashy delegate AGENT "instruction"`
  (`yoke/pkg/chat/delegate.go`). A headless health probe of a binding:
  `chat.ProbeAgent`. Candidate order: `cligw.Candidates`.
- Chain of command: `ask.RaiseNeed`, climbing, `approve delegate`, the
  non-delegable risk tags (deploy, security, credentials, money, delete,
  access); owner rules as YAML (`yoke/pkg/ask/rules.go`, host file
  `approve-rules.yaml` in the bashy home); seats in `yoke/pkg/team`
  (templates are data); workflows as YAML (`bashy/examples/workflow`).
- Host resources: `bashy resources system` (live CPU, memory, disk),
  `resources watch` (threshold alarms with persisted state; it was alarming
  on disk the day this was filed), `resources pressure evaluate` (a
  policy-gated reclamation pass) and workload and directory observations
  (`yoke/pkg/resources`). No steward duty runs them and nothing acts on an
  alarm.
- Managed pins: `yoke/pkg/fleet/managed.go`; a host-local sparse overlay
  (`overlay: true`, `cli.managed.version` and the platform digest) already
  merges over the baseline. Nothing writes that overlay for a version bump,
  and nothing checks for a newer vendor release.

## Design

One path, four small parts. Each works alone.

```
bashy <agent-tool> session ends badly          a resource alarm stays critical
   -> S1: evidence (exit status, end of        -> S4: evidence (alarm, live system
      screen, launch line, pin, host state)       view, workloads, failed commands)
   \_________________________  one handoff  ____________________________/
   -> an agent gets the evidence and the brief: diagnose, fix, verify, report
        the same tool if a headless probe of it answers, else the next candidate
   -> the agent uses the stack's own tools; for a stale pin: S2 `bashy tool upgrade`
   -> a change that needs a decision raises a need of kind `upgrade`
   -> S3: the release seat approves under the default rule; the person is told
   -> verify, relaunch line printed, feedback record filed for the baseline
```

### S1 (bug 70031ecf): a failed agent-tool session reaches an agent

Where: `yoke/pkg/chat` (chat.go, interact.go), `bashy` toolshortcut.

1. Keep the exit status. `chat -i` returns the vendor's exit status and the
   launcher exits with it.
2. A session "ended badly" when the launch failed or the exit status is
   non-zero. That is the whole test; no error text is matched. A session
   that ended with no completed agent turn (the existing turn detection) is
   not handed off automatically, because a person who opens a tool and
   closes it would start a paid fixer run: bashy prints the `bashy fix
   --session` line for it and stops.
3. One verb does the handoff, `bashy fix`, and it takes its evidence from a
   session (`bashy fix --session [ID]`, default the last session of this
   terminal), from an alarm (S4) or from a file. For a session it gathers
   the evidence (exit status, the last
   screen as text from the capture log, the launch line, tool, pin and
   override state, and the host's state at the end of the session from
   `bashy resources system`, plus `bashy otel failed` for the session's
   time window), picks the fixer, and runs `bashy delegate FIXER` with a
   brief built like `sourceFixBrief`: find the cause, apply a fix the stack
   provides, verify by a headless probe of the failed binding, report in
   plain words. The fixer is the failed tool's own binding when
   `ProbeAgent` answers, otherwise the first `cligw.Candidates` entry that
   is not the failed binding and answers a probe.
4. A bad end (failed launch or non-zero exit) calls the same verb
   automatically and prints what it is doing.
   `BASHY_FIX=off` turns the automatic call off; the verb stays.
5. Every bad end also goes to `feedback.Capture` (class `self-heal`), so the
   existing drain and triage route file it and the baseline gets fixed, not
   only this host.
6. The cause is often the host, not the tool (owner, 2026-12-14): a
   misbehaving tool that used up disk, memory or CPU, or a system bug, on
   any OS. A tool killed by the host (out of memory, a full disk) exits
   non-zero and is handed off; a session that stopped with no turn gets the
   printed `bashy fix --session` line. That is why the host's state and the
   telemetry of the window are in the
   evidence: the fixer can then free space or stop the offender with the
   stack's own tools instead of blaming the vendor CLI. Deleting anything
   carries the `delete` tag and reaches the person.
7. Errors follow the house rule: no fixer answers a probe -> non-zero exit
   naming the sign-in or install command that would give one.

Tests (pkg/chat, fake vendor binaries, a fake fixer; no real account):
- exit status of the vendor reaches the launcher;
- non-zero exit and launch failure each trigger one handoff; a normal
  session triggers none; a session with no completed turn triggers none and
  prints the `bashy fix --session` line;
- fixer choice: own binding when its probe answers, next candidate when not,
  the error with its fix when none;
- the brief carries the evidence and no secret (redaction as in feedback);
- a session that stopped on a full disk (fake host state): the evidence
  names the free space and the fixer's brief includes it;
- `BASHY_FIX=off` prints the verb to run and does not delegate.

### S2 (feature 5d9a6760): a managed tool upgrades itself

Where: `yoke/pkg/fleet` (managed.go, a new overlay writer), `yoke/pkg/binmgr`,
one steward duty in `bashy/internal/agentos`.

1. `bashy tool upgrade NAME [--version V] [--check] [--json]`:
   - resolve the vendor's newest release from the recipe's own source
     (`binmgr` already resolves `latest` for GitHub releases);
   - read the vendor's published checksums from a `checksums:` URL template
     in the recipe (data; codex gets one in this sprint, a recipe without
     one is refused with the fix: add the template). Checked 2026-12-14:
     codex publishes `codex-package_SHA256SUMS` on each `rust-vX.Y.Z`
     release, the source of the 0.177.4 digests in yoke 5c05aadf;
   - raise a need of kind `upgrade` (S3) and wait for the chain's answer;
   - write the sparse host-local overlay, fetch and digest-verify, run the
     live verify of one binding;
   - on a failed verify remove the overlay, so the previous pin is back, and
     exit non-zero;
   - file a feedback record so the baseline pin is bumped for everyone.
   `--check` only reports current and newest. Never follows a version
   without a verified checksum; never uses the PATH copy.
2. A steward duty `tool-upgrade` (daily) runs `tool upgrade --check` for the
   managed tools in use and upgrades under the policy. It is the "auto
   learn" part: the host notices on its own.
3. S1's fixer is told this verb exists (the brief lists the stack's repair
   tools from the command catalog), so the stale-pin case closes end to end.

Tests (pkg/fleet, an httptest release server; no real vendor):
- newest release resolved and checksum read from the template;
- checksum mismatch refused, nothing written;
- overlay written is sparse (version and this platform's digest only);
- failed verify removes the overlay and exits non-zero;
- a recipe with no checksum template is refused with the fix;
- the duty skips a tool that is current and respects a denied need.

### S3 (feature 344fd05e): release chain and the default upgrade policy

All data; no engine code.

1. Release seat: a team template `release` (`yoke/pkg/team/templates`): one
   seat that reports to the steward, host scope, decides the kinds
   `upgrade`, `install` and `build`. The owner's suggestion of a designated
   build/release/install chain is taken this way: a seat in the one chain,
   not a second mechanism.
2. Workflow starter `build-release-install` in `bashy/examples/workflow`,
   beside `auto-issue-resolution` (roles, links, steps, budget, escalation).
3. Default rule shipped with bashy, applied when the host has no rule that
   matches: a need of kind `upgrade` whose evidence carries a verified
   vendor checksum is `allow: approve`. A checksum read from the vendor's
   own release proves the download is intact, not who made it; that is the
   owner's accepted policy, and this rule is the one diff in the sprint
   that gets a full review. The person is told what changed and
   how to undo it (remove the overlay). `allow: owner` in the host rules
   file turns asking back on. A need with a non-delegable tag reaches the
   person under any rule.
4. Scope of "all app upgrades": bashy provides the rod. The rule, the seat
   and the need kind are generic, for any app or tool builder (an agent, or
   a person with agents) to call. In this sprint the one caller is `bashy
   tool upgrade`; that is enough (owner, 2026-12-14).

Tests (pkg/ask, pkg/team; fake person and seats):
- defaults: an `upgrade` need is approved by the release seat, the person
  gets the told-and-undo note, nothing waits;
- `allow: owner` escalates;
- a non-delegable tag escalates under both;
- no release seat defined: the need climbs to the steward as today.

### S4 (bug 27e63952): a resource alarm reaches an agent that recovers the host

Where: one steward duty in `bashy/internal/agentos`; the alarm source in
`yoke/pkg/resources`; the handoff from S1.

1. A steward duty samples on a schedule: `bashy resources watch --once`
   (state and hysteresis already persist) and, on pressure, `bashy
   resources pressure evaluate`.
2. A critical alarm that the reclamation pass did not clear goes to `bashy
   fix` with the alarm, the live system view, the workloads and directories
   the existing observations attribute, and the failed commands of the
   window.
3. Freeing a cache the pressure policy already allows is the release seat's
   call. Any other delete carries the `delete` tag and reaches the person as
   go/no-go with the sizes named.
4. One alarm, one handoff: a re-notify of a resource that is still alarming
   starts no second agent.

No new store and no new metrics.

Tests (fake observations, fake fixer, nothing really deleted): a critical
disk alarm starts one handoff with the evidence; a warning, a cleared alarm
and a re-notify start none; a delete outside the policy stops at the
person.

## Why four stories

One per problem plus the policy the owner asked for. They touch different
packages (chat; fleet and binmgr; ask and team data; resources and one
duty) and run in parallel. S4 is S1's handoff with a second evidence
source, so it starts when S1's verb exists.
S1 is useful without S2 (the fixer still diagnoses and reports); S2 is
useful without S1 (the duty upgrades before anything fails); S3 is data both
read. The closing test joins them.

## Shaping and composition

Small verbs over plain data: `chat fix`, `tool upgrade`, the existing
`delegate`, `approve`, `team`, `workflow`. The chain, the rule and the
workflow are YAML an owner reshapes; the brief is a template. No expert
agent is built: the fixer is whatever binding the host has.

## Out of scope (backlog todos, not this sprint)

- measured durations and holds in the otel store and a schedule from them:
  Sprint 862 (`plan-measured-scheduling.md`), which runs after this one;
- checksum templates for every vendor recipe beyond codex and claude;
- fixing failures of headless workers (the gateway already classifies
  those);
- any detector for a specific failure text.

## Flow

1. Heads current; claims on yoke and bashy; announce on the board.
2. S1, S2, S3 as parallel weave runs (S1 and S2 in yoke; S3 in yoke with
   the workflow starter in bashy); S4 after S1 merges. Brief: no VMs or containers on the dev
   box; targeted tests only; the trailer block exactly once; regenerate the
   embedded examples mirror when `examples/` changes.
3. Review in proportion to risk: a few minutes per diff, reading the
   assertions; a full read only for the S3 default rule and S2's checksum
   and overlay path. Merge.
4. Closing test, on the dev box (a Go test with fake binaries and a fake
   release server, no containers): a fake agent tool pinned to a version that fails is
   repaired unattended (capture, delegate, upgrade need approved by the
   release seat under the default rule, verify passes, overlay written,
   feedback record filed); the same with `allow: owner` stops at the person.
5. Pin cascade: bashy go.mod and `srcModulePins`, ycode's yoke pin, the
   umbrella gitlinks; `bashy update` so the installed CLI and its cached
   adapters carry the change.
6. Close stories, cleanup checklist with host git, `sprint end`, report.

## Estimate

Measured, not guessed: Sprint 864 (two stories, 3 and 5 points) took 7
minutes including the pin cascade; its follow-up fix took 5.5 minutes;
Sprint 863's 3-5 point stories took 3-8 minutes of worker time. Review is
minutes, scaled to risk.

| Story | Points | Worker + review |
|---|---|---|
| S1 handoff on a bad end | 5 | 10-15 min |
| S2 tool upgrade + duty | 5 | 10-15 min |
| S3 release seat, rule, workflow | 3 | about 5 min (data), plus the rule's full review |
| S4 alarm to handoff | 3 | 5-10 min, after S1 |
| Closing test, pin cascade, close | - | about 10 min |

About 35 to 45 minutes wall time with S1, S2 and S3 in parallel, then S4;
45 to 60 minutes run one after another.

## Risks

- Turn detection differs per vendor screen; that is why "no completed
  turn" only prints the `bashy fix` line and never starts a fixer on its
  own. `BASHY_FIX=off` stops the automatic handoff for the rest.
- An automatic fixer run spends tokens. It runs once per bad end, under the
  delegate budget flags.
- A vendor release can be broken. The live verify and the overlay removal
  are the fallback; the baseline moves only through the feedback record and
  a reviewed commit.

## Acceptance

The four stories' tests green and failing without their change; the closing
test passes unattended on the dev box; the codex 0.171.0 case is one fixture
of the closing test, not a special path in the code; pins current; cleanup
verified. No deploy (release train).
