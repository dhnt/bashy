---
id: 20207ad57c93
kind: feature
title: The session list shows each session's model and who started it
seq: 5119
status: done
priority: p2
created: 2026-12-23T19:41:05.041798Z
assignee: muse-spark1.3
sprint: 964
sprint_id: 14773961-f23e-56fd-8267-9323c4346046
sprint_title: 'Clear messages: nothing lands in a half-typed line, and every message says which agent sent it'
depends:
    - 796c59f7110d
points: 2
closed: 2026-12-23T20:28:17.691106Z
closed_by: muse-spark1.3
submitted_by: muse-spark1.3
submitted: 2026-12-23T20:07:39.915662Z
---

bashy chat sessions and bashy instance list print the shared identity value from story 796c59f7110d: agent as tool:model and started by KIND:NAME, in text and --json. The room card (yoke/pkg/room Card) already has Principal, Tool, Model and Binding, and leaves Principal and Model empty for a session a person opened. Show the model as observed, declared or unknown; never guess. Verify: attended session, worker launched by a manager, unknown model, old card without the fields.
