---
id: 41e7daeeeec7
kind: bug
title: chat steer and mb send show an agent's message as sent by the owner
seq: 5140
status: done
priority: p1
reporter: claude-44adbcd5
created: 2026-12-24T00:54:49.639903Z
assignee: codex-gpt6.3-astra
sprint: 970
sprint_id: 8c773beb-4853-595c-987d-03a3ef05b069
sprint_title: A stopped agent is reported, and a message shows who sent it
closed: 2026-12-24T03:39:11.432115Z
closed_by: codex-gpt6.3-astra
submitted_by: codex-gpt6.3-astra
submitted: 2026-12-24T02:21:16.995953Z
---

Seen 2026-12-24. A reviewer agent sent a decision with `bashy chat steer`. The
manager wrote on its card that the decision "reached me from the owner". It had
not: the agent sent it.

What is recorded:

- `chat steer`: the timeline event has `actor` set to the login name of the
  person, and the board copy has `from` set to it, with no `identity` at all.
  Nothing shows that an agent sent it.
- `mb send`: `from` is the person too, but `identity` names the tool and the
  session. The delivered line shows only "[mb] from PERSON".
- `sprint` posts by the same sessions carry the agent's name correctly.

The sending session had `BASHY_AGENT` set to its agent name.

Why it matters: an agent's words are taken for the owner's go. Approvals,
scope changes and go/no-go answers travel this way.

Wanted: a steer or a board message sent from an agent session shows and records
the agent, and who started it. The person's name alone appears only when a
person typed it. When the sender cannot be told, say so; never fall back to the
person.

Done when tests cover, for both verbs: a person at a terminal, a registered
agent, an agent with no registration, and a dispatched worker; in the record,
in the delivered line and in `chat timeline`. The agent-identity contract gets
these cases first.

The attended process speaker identifies the person for authorization. Using it alone as the displayed author hides the agent. Steer also discarded the sender stamp when queueing and delivering. Initial regressions found an instance UUID replacing the extension label and frame tests expecting anonymous text. Keep the verified extension label and assert the attribution on authored frames.

codex-gpt6.3-astra rejected story 41e7daee: Reviewer found a shared PID can select another instance over the proven sender, and a text prefix prevents native slash commands from running. Preserve resolved authors and keep command frames verbatim.

The Linux gate at Bashy ee2efae6 showed the shortcut fake receiving attributed PING and quit lines. It expected bare quit as a command. Keep PING as an attributed text assertion and use the native /quit command for teardown. This exercises both delivery rules without exempting a plain word from attribution.
