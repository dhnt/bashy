# AgentPTY runtime attachment across CLI, MCP and web

[Sprint 951](sprint/3911abbb-b2b8-5284-a145-21b18c4482db.md) · Backlog · Unassigned · Planning only

The canonical identity is `3911abbb-b2b8-5284-a145-21b18c4482db`. Sprint numbers are host-local. Read the card and linked stories through `bashy sprint` before starting work.

**MVP scope, triaged 2026-12-23.** Sprint 951 builds only keyboard takeover from
another local terminal: `bashy chat attach ID --control`, over the existing control
channel (`43eec872b99f`, then `6ee4f6878c54`). Watching, steering and interrupting
already work. Browser control, remote access, MCP links, screen emulation, new
verbs and shared DKS code are backlog. The two stories hold the exact scope; the
rest of this plan is the direction, not the sprint.

## Outcome

Let the authenticated owner find an already running Bashy-managed interactive terminal, watch from a browser or CLI, give an agent an instruction, take the keyboard, and disconnect. The same application, workspace and process must continue throughout. A remote owner should be able to do this from a phone or laptop over the existing Outpost connection.

For example, an owner asks an assistant to show a particular Weave worker. MCP resolves the live instance and returns a browser link. After sign-in the owner sees the current screen, sends a correction, takes control to complete an interactive step, then releases it. A later visit to the same instance shows the current screen. If the worker has been replaced, the old link must fail.

This is a design for future work in Yoke, Bashy and Outpost. The findings below come from source inspection. No live terminal or remote tests are claimed.

## What Bashy already has

### Five PTY launch paths

| Production caller | Current use | Implication for attachment |
|---|---|---|
| [weave.runWeaveToolPTY](../yoke/pkg/weave/pty.go) | Worker execution, watchdogs, coaching, event and log filters | Decoded prose cannot reconstruct a native screen. Preserve existing log redaction. |
| [chat.Interact](../yoke/pkg/chat/interact.go) | Foreground TUI or headless interactive agent | Local stdin and resize currently pass through. Arbitrate both when a remote owner takes control. |
| [chat.Start](../yoke/pkg/chat/session.go) | Held-open sessions for Meet, Foreman, Coach and other clients | Some captures live only in memory. A file follower misses them. ACP may replace the PTY path. |
| [chat.execRunner.runPTY](../yoke/pkg/chat/chat.go) | Selected one-shot invocations that need a terminal | A PTY can clear startup prompts even when the program ignores subsequent input. Advertise capabilities accurately. |
| [dks.startAgentPTY](../yoke/external/dks/userland_session.go) | DKS executor session | Preserve existing attach semantics and test actual backend resize support. |

[agentpty](../yoke/pkg/agentpty/agentpty.go) owns the terminal and control channel. Its [Unix](../yoke/pkg/agentpty/pty.go) and [Windows](../yoke/pkg/agentpty/pty_windows.go) backends support native passthrough and captured execution. Retain terminal queries, trust and approval handling, process cleanup, watchdogs and platform-specific limits. The existing line protocol distinguishes submitted instructions from verbatim keys. Successful delivery to a socket does not prove that an agent acted on the input.

[Room cards](../yoke/pkg/room/room.go) already carry identity, process information, capabilities, task, mode, geometry and optional control and capture paths. Reuse this registry. Keep paths and private session identifiers out of public discovery responses.

### Existing user interfaces and gaps

- [Chat](../yoke/pkg/chat/cmd_interact.go) and [Weave](../yoke/pkg/weave/weave_attach.go) offer line-oriented attachment. Preserve those workflows, including detach. Full keyboard control must support cursor movement, Escape, control keys and interactive editors.
- The [dashboard](../yoke/pkg/webconsole/artifact/agents.js) already renders xterm.js with keyboard input disabled. The [session handlers](../yoke/pkg/webconsole/session_console.go) expose a console WebSocket plus separate steer and interrupt POSTs. Preserve all three routes.
- [Meet's console](../yoke/pkg/meet/console.go) follows a capture file every 100 ms, caps initial replay at 4 MiB and sends geometry, reset, end and binary output. Its [browser component](../yoke/pkg/meet/web/src/components/session-console.tsx) fits the font to the producer's dimensions. Replaying a tail can lose earlier cursor movements, modes and alternate screens.
- [Webterm](../yoke/pkg/webterm/webterm.go) and its [browser client](../yoke/pkg/webconsole/artifact/term.js) implement bidirectional terminal I/O, but each connection starts a new shell. Keep new-shell creation separate from joining a running instance.
- [DKS Hub](../yoke/pkg/dagrun/sessionlog.go) and [attach](../yoke/pkg/dagrun/attach/attach.go) already handle viewers, controller replacement, offset replay, detach, exit and loss. Share these mechanics. DKS-specific persistence and its existing controller defaults stay behind its adapter.
- [Dashboard authorization](../yoke/pkg/webconsole/dashboard_control.go) deliberately rejects relayed machine controls. [Owner verification](../yoke/pkg/webconsole/panel_needs.go) distinguishes signed owner relationships from ordinary device pairing. Add narrowly scoped attachment authorization without changing the dashboard guard.

### Integration inventory

Exercise interactive chat, Weave start and resume, steerable Meet turns and warm seats, Foreman, Steward, Coach, tool cmd run, fleet pool provisioning, ACP sessions backed by a PTY, DKS sessions and those sprint workers that allocate a terminal. Ordinary pipes, protocol-only sessions, and headless one-shots must report their actual limitations.

Preserve chat attach, steer, interrupt, grant, command and send, weave attach, say, wait --broker and kill, meet say and observe, foreman tell, interrupt and key, coach attach, message delivery through mb and bus, and DKS attach and logs. Keep observational tools such as chat sessions, timeline, weave log, foreman log and sprint worker-status useful independently of live control.

The [baseline tool registry](../yoke/pkg/fleet/baseline/tools/) declares interactive launch recipes for agy (antigravity), aider, claude, codex, copilot, dsh (deepseek-harness), grok, muse (muse-code), opencode, ycode (genie) and zcode. Discover eligible sessions at runtime. Never infer successful steering from the vendor name or an interactive recipe alone.

## Prior art and dependency choices

Reuse the [vendored MIT assets](../yoke/pkg/webconsole/artifact/vendor/VENDOR.md), xterm.js 6.0.0 and addon-fit 0.11.0. Keep the existing browser build conventions. No additional terminal server is required.

Use [tmux](https://github.com/tmux/tmux) (ISC and BSD-style terms) as a reference for detach and reattach, and [ttyd](https://github.com/tsl0922/ttyd) (MIT) for its read-only browser default. Borrow interaction patterns only. Evaluate [Charm VT](https://pkg.go.dev/github.com/charmbracelet/x/vt) (MIT) for Go screen tracking against the fidelity tests below. Check the selected revision, licensing, dependencies and repository integration rules before adoption. No dependency has been added.

Follow the [xterm.js security](https://xtermjs.org/docs/guides/security/) and [flow control](https://xtermjs.org/docs/guides/flowcontrol/) guidance and the [OWASP WebSocket guidance](https://cheatsheetseries.owasp.org/cheatsheets/WebSocket_Security_Cheat_Sheet.html). Principal risks include cross-origin takeover, terminal output disclosure, stale grants, input collisions, replay of terminal responses and unbounded buffering.

## Runtime design

The wrapper owns the PTY for its existing lifetime. A browser or CLI attachment owns only its subscription and any temporary keyboard grant. Closing an attachment must leave the process, workspace, accounting, timers and worker result handling intact. Existing parent-exit policies still apply.

```text
CLI ──────────────────────────────────────┐
Browser ── HTTPS/WSS ── Outpost ── webconsole ── attachment service
MCP ── discovery and access links ────────┘             │
                                             protected local IPC
                                                       │
                                    agentpty owner and single PTY reader
                                      ├─ local terminal and existing sinks
                                      ├─ screen state and ordered subscribers
                                      └─ input and resize arbitration
```

1. Extract shared Go attachment mechanics below the DKS and agent-specific layers. Keep HTTP, cloud identity, queues and meeting policy outside agentpty. Add optional attachment support to both PTY backends without changing existing callers by default.
2. Register a distinct instance identifier at each launch, even when a card ID is reused. Bind lookup, subscription, control and revocation to that instance. Verify the live owner through protected host-local IPC. Never fall back to a nickname or prefix on reconnect.
3. Use a single PTY reader. Feed ordered bytes into terminal state before application-specific filters. Keep existing logging and diagnostics independent. Where output policy disallows a raw mirror, deny that capability. Never turn a restricted worker log into a path to unrestricted output.
4. Maintain bounded in-memory state for eligible sessions. Snapshot geometry, active and alternate buffers, cursor, styles, scroll regions and input modes at an ordered boundary. Follow with deltas after that position. Resume from a retained offset only when the client has matching state. Fresh browser tabs and expired offsets require a new snapshot.
5. Order resize events with output. Viewers fit fonts or scroll locally. Only the active controller changes the PTY size. Keep a single terminal query responder in each mode and suppress replies caused by replay.
6. Bound every subscriber queue. Use browser write completion and consumption acknowledgments to track lag. Resynchronize a lagging viewer or detach it if it cannot catch up. Never wait on a remote viewer in the PTY read loop. Avoid a new permanent raw transcript.
7. Distinguish clean exit with status from wrapper loss. Revoke grants at either boundary. Disable attachment cleanly for legacy wrappers while retaining their original capture and steering commands.

### Human intervention

| Mode | Allowed actions |
|---|---|
| Watch | View output, state, geometry and controller status |
| Steer | Watch plus an authorized instruction and separately permitted interrupt |
| Control | Exclusive raw keyboard input and resize, with explicitly authorized agent actions |

Start every browser connection in Watch. Permit multiple viewers and one active keyboard controller. Reuse [chat roles](../yoke/pkg/chat/attach_roles.go) for compatible actions and authorize raw keyboard control separately. Require explicit handoff for a conflicting controller. Show who holds control and provide local reclaim.

Arbitrate local stdin, remote input, control socket writes, coaching, inbox delivery and delayed Enter retries at the owner. Hold automated input while a human controls the keyboard. Preserve durable messages and recheck delivery and dialog state on release. Discard stale raw keys and pending submit retries. Never interpret a keyboard grant as blanket approval. Continue watchdogs and process safety controls.

Release exclusive control on disconnect, expiry, revocation or local reclaim. Reconnecting starts in Watch. A detach operation never means kill.

## Proposed interfaces

| Command | Behavior |
|---|---|
| `bashy sessions [--json]` | List eligible instances, type, application, lifecycle, capabilities, geometry, viewer count and controller state. |
| `bashy attach <session> [--watch]` | Watch by default. Resolve the target once and bind to its instance. |
| `bashy attach <session> --control` | Request full keyboard control. Restore the local terminal on every exit path. |
| `bashy attach <session> --web [--remote] [--json]` | Open or return a local or authenticated remote link for the selected instance. |
| `bashy session start [--name NAME] -- vi README.md` | Launch a managed interactive program using the same attachment support. Also exercise a shell. |

Keep `chat attach`, `weave attach`, `meet observe` and `dks attach` compatible. Expose unsupported capabilities and actionable recovery through existing structured errors.

MCP tools are `session_list`, `session_inspect`, `session_attach`, `session_steer`, `session_interrupt`, `session_detach` and `session_revoke`. A web attachment request names the session, surface, remote preference and mode. Return instance identity, lifecycle state, permitted modes and a browser link requiring owner authentication. MCP coordinates access. The terminal stream travels directly over the authorized browser connection. A link gives the assistant no additional keyboard privileges.

### Shared browser component

Use one reusable xterm.js component across the dashboard, Meet, Weave, Steward and standalone session pages. Show application, task, exact session, connection status, viewer count, geometry and controller. Provide an instruction composer, Take control, Release, Interrupt, Detach and full-screen actions according to permissions. On mobile include Escape, Tab, Control and arrows. Distinguish queued instructions from transport writes and actual agent responses.

Use an authenticated WebSocket upgrade at `GET /api/sessions/{id}/attach` with the instance binding verified before any output. Carry terminal bytes in binary frames. Reuse DKS control semantics for replay position, resize, exit and loss. Add synchronization, geometry, control handoff, revocation and resynchronization frames as needed. Ignore no authorization failures. Reject viewer writes on the server. Keep existing console endpoints compatible.

### Remote access policy

- Remote attachment starts disabled. When enabled, use HTTPS and WSS through the existing Outpost application route. Keep host IPC private. Require no new public listener, hosted recording service or direct SSH connection.
- Validate the signed owner relationship, exact target host and running instance. Pairing alone grants no owner access. Use short-lived, revocable authorization scoped by principal, host, instance, mode and expiry. Keep reusable credentials out of URLs.
- Validate the trusted external origin before the browser upgrade. Authenticate before streaming, check each action and revalidate long-lived sessions. Close on revocation, logout or expiry. Limit frame sizes and input rates.
- Treat screen output as untrusted. Prevent HTML or script injection, automatic clipboard changes and unsafe escape integrations. Record actor, instance, mode and attachment or control transitions, including denials. Exclude private terminal contents, credentials and raw keystrokes.
- Preserve the current rejection of relayed dashboard operations outside this feature. Exercise the real relay path on a controlled test lane before accepting remote access.

## Delivery sequence and acceptance

The linked story records carry the acceptance checks. Follow the dependencies below. Keep implementation inactive until the sprint is explicitly started.

| # | Story | Depends on | Required evidence |
|---|---|---|---|
| 1 | [Share attachment lifecycle and replay with DKS](todo/eda117a63d1a-agentpty-1-9-share-attachment-lifecycle-and-replay.md) | None | Ordered replay, two viewers, transfer and DKS compatibility |
| 2 | [Attach to live Unix PTY and Windows ConPTY sessions](todo/76a005ffd8e2-agentpty-2-9-attach-to-live-unix-pty-and-windows-c.md) | 1 | Foreground and captured sessions on Unix and Windows |
| 3 | [Synchronize terminal screens and bound replay](todo/3cf7449ea461-agentpty-3-9-synchronize-terminal-screens-and-boun.md) | 2 | Accurate late join and bounded slow-client recovery |
| 4 | [Arbitrate human keyboard control and agent steering](todo/43eec872b99f-a-running-session-accepts-one-keyboard-controller.md) | 2 | Exclusive input, local reclaim and dialog safety |
| 5 | [Expose session discovery and local CLI attachment](todo/6ee4f6878c54-bashy-chat-attach-control-take-the-keyboard-of-a-r.md) | 3, 4 | Structured discovery, shell and vi detach |
| 6 | [Reuse xterm.js for browser watch, steering and takeover](todo/0d54d0051ea6-agentpty-6-9-reuse-xterm-js-for-browser-watch-stee.md) | 3, 4, 5 | Desktop and mobile browser reconnect |
| 7 | [Authorize remote owner attachment through Outpost](todo/bb56b45a83fb-agentpty-7-9-authorize-remote-owner-attachment-thr.md) | 6 | Verified owner and negative relay tests |
| 8 | [Provide MCP discovery and human attachment links](todo/cf2aab126445-agentpty-8-9-provide-mcp-discovery-and-human-attac.md) | 5, 7 | Authenticated links and denied privilege escalation |
| 9 | [Verify integrations and cross-platform regression coverage](todo/20b096c314ef-agentpty-9-9-verify-integrations-and-cross-platfor.md) | 1–8 | Integration matrix and measured overhead |

### End-to-end test matrix

| Scenario | Pass condition |
|---|---|
| Join a live Claude or Codex TUI, Weave worker or Meet participant | Same running instance and workspace, current screen, working authorized steering, unchanged worker or meeting outcome handling |
| Join vi after editing and resizing | Correct cursor, styles, alternate screen, navigation, editing and return to the shell |
| Attach two viewers and request overlapping control | Neither viewer changes dimensions. Only the controller can type. Local reclaim immediately fences stale input. |
| Mobile browser and desktop refresh | Clear state, usable controls and accurate redraw. A fresh connection has no keyboard ownership. |
| Disconnect during output, reconnect after the retained window | Same process, ordered recovery from a snapshot, no duplicated input or terminal replies |
| Saturate a slow client during long output | Bounded queues, healthy fast viewer, no worker stall or false timeout |
| Authentication or approval dialog during handoff | No automated key accepts a prompt. Existing grant policy and audit remain intact. |
| Wrong origin, forged owner, paired non-owner, stale grant or reused ID | No screen bytes or control rights. Revoking a live grant closes access immediately. |
| Child exit, wrapper loss and older wrappers | Correct exit status or loss state, no implicit relaunch, graceful legacy fallback |
| Existing DKS, CLI, agent and platform suites | Preserve compatibility and verify Unix PTY and Windows ConPTY behavior separately. |

Record exact candidate revisions, platforms, test fixtures and results. Measure CPU and memory with zero and multiple viewers, output throughput, join and reconnect latency against the same workload without attachment. Prefer existing self-hosted lanes and synthetic interactive fixtures. Test real vendor launches only within approved account budgets. Keep private evidence outside public records.

Update applicable surface contracts first. For front-door, adapter, bus or principal changes, include the agent-identity source, build and test judge on a claimed gate lane. Record existing failures separately. No release or hosted deployment is part of sprint acceptance.

### Rollout and recovery

Enable the runtime path first, then local clients, remote access, MCP and broader adoption. Keep legacy control sockets and read-only paths available. Disable remote attachment and revoke grants first if a problem appears. Disable new attachment registration on subsequent launches if needed. Leave running applications and existing local controls intact.

Defer adoption of unmanaged processes, anonymous sharing, simultaneous collaborative typing, permanent playback, migration between machines and replacement of SSH or remote desktop. No private hosted implementation changes are assumed.
