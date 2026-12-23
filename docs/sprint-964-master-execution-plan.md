# Sprint 964 master execution plan: clear messages

Date: 2026-12-23. Asked for by the owner; managed by a muse session. Short
sprint: three stories, 10 points (40 agent-minutes by the points table, before
review and the judge).

**Goal:** a person can type without agent messages breaking their line, and can
see which agent wrote a message and who started that agent.

| # | Story | Pri | Pts | Needs | Delivers |
|---|---|---|---|---|---|
| 1 | `d1d24fe22ca5` typing is never interrupted | p1 | 3 | - | an incoming message waits until the person submits or clears the line |
| 2 | `796c59f7110d` one identity form | p1 | 5 | - | contract, one shared value and printer; board posts and sprint comments use it |
| 3 | `20207ad57c93` session list | p2 | 2 | 2 | model and starter for every session |

Stories 1 and 2 touch different code and can run side by side. Story 3 is the
first to drop. The rest of the surfaces are backlog todo `483809ec150e`.

## What inspection found

- Keyboard input is copied straight to the terminal (`pkg/agentpty/pty.go`, and
  the Windows file) and does not share the lock that orders injected messages.
- `writePTYControlLine` sends a second Enter 3 seconds after each message. From
  reading the code, it can submit a line begun since. Story 1 reproduces it first.
- The process tree already tells bashy the tool (`ProcessSpeaker.Channel`), but a
  board post does not save it. The room card has fields for the starter and the
  model that stay empty for a session a person opened.
- The speaker rule is decided (contract, 2026-12-16): an attended session speaks
  as the person who opened it. It stays. The new fields say through which agent.

## Prior art

- **Inside bashy:** ProcessSpeaker, principal refs, the room card,
  `ask.Requester`, and the caller chain in
  [design-agent-identity-chain-taas.md](design-agent-identity-chain-taas.md).
- **Outside, from background knowledge, to confirm at the source before use:**
  W3C PROV separates who an action is attributed to from who the agent acted on
  behalf of; OAuth token exchange (RFC 8693) nests an actor chain. Taken: the
  separation and the chain, as ideas. No code is imported.
- **Pitfalls:** an agent claiming its own starter; a label read as permission; a
  held message lost or delivered twice; an abandoned line blocking messages.

## Rules

- The agent-identity contract changes before the code of story 2.
- Own clone, current heads, yoke pushed before the bashy pins. Sprint 963 (codex)
  and the security work (agy) also change yoke: claim a pin bump first.
- Tests use a real pseudo-terminal and fakes. Never test on the owner's live sessions.
- The agent-identity judge runs once, on the final pins. No deploy, no release.
