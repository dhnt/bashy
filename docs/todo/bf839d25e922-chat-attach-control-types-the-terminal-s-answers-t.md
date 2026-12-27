---
id: bf839d25e922
kind: bug
title: chat attach --control types the terminal's answers to old questions in the replay into the agent
seq: 1798146086
status: todo
priority: p2
reporter: claude-opus5.5
created: 2026-12-26T10:32:33.425193Z
sprint: 986
sprint_id: 06bc3b84-8545-5435-8793-28b26769735f
sprint_title: 'Steer your agents from Today: chat with supervisors and managers, a steady page, and the same chat on the hosted page'
---

Found in the 0d54 security read by claude-8e865c33 (2026-12-26). Old behaviour, not caused by 0d54. chat attach --control replays up to the last 256 KiB of the session capture. That replay can hold questions to the terminal (device attributes, cursor position, colours). The person's real terminal answers them, and AttachControlTo forwards those answers to the agent as keys. Since 0d54 the CLI is back at 256 KiB, so sessions whose capture is under 256 KiB still get the stray answers. A red test exists from the 0d54 security read (replay-question test); adapt it. Possible fixes: drop terminal replies on the input path for a short window after the replay, or filter query sequences out of the replay sent to a controlling terminal. Root cause first, then a red-to-green test.
