# Supervising agents across tools and hosts

28 December 2026 · [Sprint 994](sprint/db5390f0-6e40-5d4e-a0bb-8835971d019d.md) · Backlog at filing · Unassigned

**Start with a worker whose launch reply was lost.** Can the supervisor find the original attempt, tell whether it is alive, see what needs attention and safely continue from another client? This scenario connects the biggest gaps across all four comparisons. Bashy already has managed workers, claims, inboxes, approvals and independent verification. The priority is to make those facilities work together across clients and hosts.

## Evidence and limits

This is a source and documentation review. We did not run comparative reliability tests or inspect private services. Observations refer to the snapshots below. A dash means the review found no comparable first-class workflow. It does not prove absence. Labs and experimental features are marked with an asterisk. A documented feature may depend on provider, client or host capabilities.

- Bashy umbrella `a2a8f6255`, Bashy `ecee7224e`, Yoke `036ade5b` and the available dhnt MCP schemas. See [supervision](../yoke/pkg/supervise/supervise.go), [delivery](../yoke/pkg/bus/subscription.go), [handoff](../yoke/pkg/handoff/cli.go), [dialog handling](../yoke/pkg/agentpty/dialog.go) and [continuation limits](../yoke/pkg/foreman/checkpoint.go).
- [Orca orchestration](https://github.com/stablyai/orca/blob/5d0122239f34e74ee457d3ad0223fb4c4638ead2/docs/site/content/docs/cli/orchestration.mdx) and [lost reply test](https://github.com/stablyai/orca/blob/5d0122239f34e74ee457d3ad0223fb4c4638ead2/src/cli/orchestration/workers/worker-start-timeout.test.ts). Separate a task's result, a session's availability and proof of process exit.
- [Paseo MCP scopes](https://github.com/getpaseo/paseo/blob/d028201789d8ccea62c0875705beed6357b4dc89/public-docs/reference/mcp.md) and [subscription tests](https://github.com/getpaseo/paseo/blob/d028201789d8ccea62c0875705beed6357b4dc89/packages/server/src/server/agent/agent-subscriptions/integration.test.ts). Preserve the distinction between external and internal tools. Test reciprocal watches for endless wake-ups.
- [Herdr agent automation](https://github.com/herdrdev/herdr/blob/fc0f99a5c54e40e60270c4f91c20ebaef03bb924/docs/next/website/src/content/docs/agent-automation.mdx) and [state restoration](https://github.com/herdrdev/herdr/blob/fc0f99a5c54e40e60270c4f91c20ebaef03bb924/docs/next/website/src/content/docs/session-state.mdx). These are development docs. Observed activity helps distinguish an ignored prompt from newly finished work. Pane state alone cannot identify a turn.
- [T3 Code subagents](https://github.com/pingdotgg/t3code/blob/2246697f91008de807f4ef683c1275785c5afa6d/docs/user/subagents.md), [portable context](https://github.com/pingdotgg/t3code/blob/2246697f91008de807f4ef683c1275785c5afa6d/docs/user/portable-handoffs.md) and [workflows](https://github.com/pingdotgg/t3code/blob/2246697f91008de807f4ef683c1275785c5afa6d/docs/user/workflows.md). Preserve the original request, recent decisions and attached evidence across providers. Distinguish native child visibility from delegated control.

## Side-by-side comparison

### Supervision and collaboration

| Capability | Bashy | Orca | Paseo | Herdr | T3 Code |
|---|---|---|---|---|---|
| Parallel agents | Weave, shared-tree supervise | Workers* | Agent tools | Panes | Child threads |
| Delegation structure | Sprint, manager, workers | Run, task, dispatch* | Parent subscriptions | Scripted layout and agent control | Native and delegated children |
| Completion | Re-run gates, review evidence | Attempt-bound outcome* | Notify parent | Observed state | Thread timeline |
| Decisions | Ask, authority chain, acceptance | Task decision gates* | Permission tools | Blocked dialog | Child approvals surface in parent |
| Collaboration | Rooms, roles, shared knowledge | Bot groups, scoped mail | Prompts and subscriptions | Prompt by name or pane | Guest thread with approval* |
| Attention | Inbox, board, stalled-session signals | Activity feed* | Status, completion alerts | Blocked and unseen results | Activity and child timelines |
| Main gap to check | Cross-client continuity | Experimental lifecycle | Scope varies by client | No proof of task success from idle | Native children have limited controls |

### Runtime and recovery

| Capability | Bashy | Orca | Paseo | Herdr | T3 Code |
|---|---|---|---|---|---|
| Remote operation | Outposts, fleet | Paired servers, SSH | Daemons, SSH, relay | SSH machines | Linked environments |
| Restore | Foreman checkpoints and handoff | Search and resume | Persistent daemon | Layout, replay, supported agent resume | Persistent threads |
| Agent interaction | PTY dialog guard and steering | Chat or terminal | Queue, steer, interrupt | Agent versus raw pane | Child composer or parent |
| Resource recovery | Workspace hygiene, process checks | Hibernate, release, stop receipts* | Cancel, archive, kill | Detach, live server handoff* | Resume workflows* |
| Provider change | Brief, next action and working tree | Provider choice at launch | Delegate across providers | Start another terminal agent | Budgeted history transfer |

### Workspaces and review

| Capability | Bashy | Orca | Paseo | Herdr | T3 Code |
|---|---|---|---|---|---|
| Isolation | Weave and cross-repo claims | Worktrees and remote hosts | Workspace worktrees | Worktree controls | Worktree per thread |
| Review | Revision cards, independent gate | Anchored batches and threads | Diff and merge | Terminal tools | Inline feedback |
| Edit attribution | Story and commit evidence | Observed line ranges | — | — | Activity log |
| Visual evidence | Browser inspection and artifacts | Design mode | Built-in browser | Terminal capture | Elements, screenshots and excerpts |

### Automation and access

| Capability | Bashy | Orca | Paseo | Herdr | T3 Code |
|---|---|---|---|---|---|
| Programmability | CLI, MCP tasks, generic tools | CLI and plugins | CLI, TypeScript SDK, scoped MCP | CLI and socket API | CLI and external MCP |
| Recurrence | Schedules and managed loops | Prechecks, missed-run policy | Expiring session heartbeats | Script-driven | Schedules and triggers |
| Multi-step work | DAG and sprint gates | Dependencies and decisions* | Agent orchestration | External scripts | Checkpointed workflows* |
| Human access | Vendor assistants, web and generated views | Desktop and mobile | Desktop, mobile, voice | Terminal clients | Desktop, web and mobile |

## What to reuse

The [earlier Orca study](plan-faces-and-promotion-2026-12.md) led to Sprint 856's generated views. Extend them for attention and recovery. [Sprint 951](sprint/3911abbb-b2b8-5284-a145-21b18c4482db.md) covered keyboard takeover. Check [the attachment plan](plan-agentpty-runtime-attach.md) and Sprint 986 before changing replay or browser access.

Reviewer wake-up (0230db638047), stalled-session alerts (Sprint 875, f3372a2d8603) and budget stops (Sprint 929, a0fcfbfda348) are recorded as done. The outstanding question is whether a dormant coordinator on each supported surface can resume safely after disconnect, including when agents subscribe to each other. Preserve pending events where a client cannot wake.

Use the existing task and host identifiers where they uniquely identify attempts. Preserve claims, review independence and owner-only decisions. Under [A/O/C staffing](kb/pages/owner-rules-dispatch-staffing-work-on-main-process-settings-and.md), keep the backlog independent of specific machines, agents and model availability. Resolve staffing on the execution host when needed.

## Thirty recommendations

Numbers preserve the original comparison. Priorities describe research recommendations. A combined card can include later follow-ups. Verify each gap before implementation and defer optional extensions explicitly.

| ID | Proposed behavior | Reference |
|---|---|---|
| 01 · P0 | Connect tasks, attempts and sessions across retries | Orca |
| 02 · P0 | Wake a dormant supervisor on actionable events | Orca, Paseo |
| 03 · P0 | Persist subscriptions and break reciprocal notification loops | Paseo |
| 04 · P0 | Distinguish working, blocked, idle, unseen and unknown | Herdr |
| 05 · P0 | Report delivery separately from observed processing | Herdr |
| 06 · P0 | Show nested ownership and each child's stop result | Orca, T3 |
| 07 · P0 | Expose authorized fleet operations through MCP | Paseo, T3 |
| 08 · P0 | Carry context and working changes across providers | T3 |
| 09 · P0 | Recover lost launch receipts without spawning twice | Orca |
| 10 · P0 | Show the next safe action for each attention item | All four |
| 11 · P1 | Attach review findings to file, revision and line | Orca, T3 |
| 12 · P1 | Send unresolved findings as one revision request | Orca |
| 13 · P1 | Offer SDK access to the same control operations | Paseo |
| 14 · P1 | Expire recurring prompts and follow relevant events | Paseo |
| 15 · P1 | Hibernate eligible idle sessions and verify restoration | Orca |
| 16 · P1 | Describe supported terminal detection rules declaratively | Herdr |
| 17 · P1 | Restore layouts and bounded screen history | Herdr |
| 18 · P1 | Search authorized session history across hosts | Orca |
| 19 · P1 | Expose native subagents with accurate control limits | T3 |
| 20 · P1 | Resume agent workflows without replaying completed effects | T3 |
| 21 · P1 | Combine reusable profiles with delegation guidance | Orca, Paseo |
| 22 · P1 | Watch change requests without duplicate work | Paseo |
| 23 · P1 | Attribute observed edits and show uncertainty | Orca |
| 24 · P1 | Evaluate temporary, revocable guest review | T3 |
| 25 · P2 | Evaluate dedicated mobile supervision | Orca, Paseo, T3 |
| 26 · P2 | Evaluate voice control with explicit confirmation | Paseo |
| 27 · P2 | Attach visual annotations and relevant window context | Orca, T3 |
| 28 · P2 | Evaluate live upgrades that retain supported sessions | Herdr |
| 29 · P2 | Evaluate conversation rewind and branching | T3 |
| 30 · P2 | Evaluate an integrated workspace for each agent | All four |

## Tracking and verification

The sprint UUID is `db5390f0-6e40-5d4e-a0bb-8835971d019d`. Numbers are local. Read the current sprint and story records before acting. Dependencies refer to rows in this table. No delivery or deployment was authorized by the research.

| # | Story | Outcome | Recommendations | Depends on |
|---|---|---|---|---|
| 1 | [a8d88abe9448](todo/a8d88abe9448-s994-1-connect-tasks-attempts-and-sessions-across.md) | Connect tasks, attempts and sessions across hosts | 01 | none |
| 2 | [d8611fa10e2e](todo/d8611fa10e2e-s994-2-resume-supervisors-on-worker-events-without.md) | Resume supervisors on worker events without wake loops | 02,03 | 1 |
| 3 | [e6075245c566](todo/e6075245c566-s994-3-distinguish-prompt-delivery-activity-and-bl.md) | Distinguish prompt delivery, activity and blocked terminals | 04,05,16 | 1 |
| 4 | [0fcf3a3f15dc](todo/0fcf3a3f15dc-s994-4-show-native-and-delegated-children-and-reco.md) | Show native and delegated children and reconcile cancellation | 06,19 | 1,3 |
| 5 | [daca8326fbb8](todo/daca8326fbb8-s994-5-expose-scoped-fleet-controls-through-mcp-an.md) | Expose scoped fleet controls through MCP and an SDK | 07,13 | 1,2,3 |
| 6 | [bddf8460bb0e](todo/bddf8460bb0e-s994-6-carry-selected-conversation-evidence-across.md) | Carry selected conversation evidence across provider changes | 08 | 1 |
| 7 | [4c2da903ca7f](todo/4c2da903ca7f-s994-7-reconcile-ambiguous-launches-and-show-the-n.md) | Reconcile ambiguous launches and show the next fleet action | 09,10 | 1,2,3 |
| 8 | [9485e4b1b481](todo/9485e4b1b481-s994-8-keep-review-findings-attached-to-revisions.md) | Keep review findings attached to revisions through re-review | 11,12,23 | 1,6 |
| 9 | [3e9e1d3bce94](todo/3e9e1d3bce94-s994-9-join-persistent-profiles-expiring-heartbeat.md) | Join persistent profiles, expiring heartbeats and change watches | 14,21,22 | 2,5 |
| 10 | [8fd24f959e0d](todo/8fd24f959e0d-s994-10-find-suspend-and-restore-eligible-agent-se.md) | Find, suspend and restore eligible agent sessions | 15,17,18,28 | 1,3,7 |
| 11 | [5576574d7fb8](todo/5576574d7fb8-s994-11-recover-mixed-agent-and-deterministic-work.md) | Recover mixed agent and deterministic workflows after interruption | 20 | 2,9 |
| 12 | [b458db2c8cf4](todo/b458db2c8cf4-s994-12-evaluate-mobile-voice-visual-feedback-and.md) | Evaluate mobile, voice, visual feedback and guest supervision | 24,25,26,27,29,30 | 5,7,8 |

For each recommendation record existing coverage, verified new behavior or an explicit scope decision and follow-up. Test interrupted work, denied control and stale identities where relevant. Do not infer a successful result from a silent worker. The sprint card and linked stories govern delivery.
