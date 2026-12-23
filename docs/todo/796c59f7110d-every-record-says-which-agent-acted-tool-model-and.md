---
id: 796c59f7110d
kind: feature
title: Every record says which agent acted (tool:model) and who started it, the same way on every surface
seq: 5118
status: done
priority: p1
labels:
    - identity
created: 2026-12-23T19:38:01.924385Z
assignee: muse-spark1.3
sprint: 964
sprint_id: 14773961-f23e-56fd-8267-9323c4346046
sprint_title: 'Clear messages: nothing lands in a half-typed line, and every message says which agent sent it'
points: 5
closed: 2026-12-23T20:28:16.284044Z
closed_by: muse-spark1.3
submitted_by: muse-spark1.3
submitted: 2026-12-23T19:56:00.780645Z
---

Owner rule, 2026-12-23: identity must be consistent. Every record answers two questions, in the same form everywhere:
1. AGENT: which agent acted, as tool:model, with its session id.
2. STARTED BY: who started it, as KIND:NAME. KIND is the owner, another person, or an agent with its role: sprint manager, steward, personal assistant, supervisor, worker.
Example (the owner's): the owner opened an agy session on the Helium model. Its records read "agy:helium, started by owner:NAME". A worker that a sprint manager launched reads "codex:gpt6.3-astra, started by manager:NAME (sprint 963)".

Seen the same day, one attended session on each surface:
- mb: from is the owner's name; the tool, which bus.ProcessSpeaker already knows as Channel, is not saved on the post. The owner and three different agents look the same.
- sprint comment: signed with the session label (claude-44adbcd5), with no person and no model.
- chat sessions and instance list: tool and session label; no model and no starter.
- approve: "claude (pid N, parent pid N)".
- todo and sprint assignee: only a registered agent name is accepted, so a live session cannot be shown as the assignee.

Reuse, no new scheme: principal refs, instances, the chat launch record, ProcessSpeaker.Channel, ask.Requester, and the caller chain in docs/design-agent-identity-chain-taas.md. One shared value and one printer, used by every surface.

Rules:
- Contract first: bashy/shapeware/agent-identity. The speaker rule stays: an attended session speaks as the person who opened it. These fields say through which agent. They are attribution and give no authority.
- The starter comes from the process tree and launch record, never from an environment name or the agent's own claim. A chain of starters keeps every link.
- bashy often cannot see the model of a session a person opened. Record it as observed, declared or unknown; never guess. A model that is not in the catalog is shown as declared.
- Old records without the fields stay readable and are not rewritten.

First cut (smallest useful): the shared value, stamped and shown on mb posts, sprint comments and chat sessions. Then claim, todo, weave, approve and handoff, each its own story.

Assert: attended session shows agent and owner; a manager's worker shows agent and manager; a worker's worker shows the whole chain; an ordinary shell shows the person and no agent; false environment names change nothing; unknown model says unknown; an old post still prints; the fields do not satisfy a person-only action.

Related: 840f8f3eab1c (gateway calls recorded as the host, not the person), 794d3af5cddf (supersede and the owner). Dispatch only after the prior-art record and the split into stories. Touches pkg/bus and pkg/principal: the agent-identity judge is required.

## Scope in this sprint (2026-12-23)

The contract, the shared value with its one printer, and two surfaces: mb posts and sprint comments. The session list is the next story. Claim, todo, weave, approve, handoff and the assignee field are a backlog todo.
