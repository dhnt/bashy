---
id: b80b38a59fde
kind: bug
title: 'Messages to a zcode session are never typed: the terminal''s own replies count as a half-typed line'
seq: 5129
status: done
priority: p0
labels:
    - agents
created: 2026-12-23T22:43:02.536682Z
assignee: muse-wonder
sprint: 951
sprint_id: 3911abbb-b2b8-5284-a145-21b18c4482db
sprint_title: Take the keyboard of a running agent session from another terminal
points: 2
closed: 2026-12-24T00:48:08.754085Z
closed_by: muse-wonder
submitted_by: muse-wonder
submitted: 2026-12-23T22:50:17.70959Z
---

Seen on 2026-12-23 on the dev box, bashy 1408e29e (yoke ac800ad8): a sprint handoff and a `bashy chat steer` to a fresh, idle zcode session stayed "pending" for over ten minutes. The session showed an empty prompt. Nothing told the sender why.

Root cause (product defect, from the typing hold of story d1d24fe22ca5): `typingState.feedByte` in yoke `pkg/agentpty/hold.go` knows only `ESC [` sequences. After any other `ESC x` it goes back to plain text, so the rest of a terminal's automatic reply is stored as the person's unfinished line. zcode asks for such replies at startup; its session log holds the queries `ESC ]10;?`, `ESC ]11;?`, `ESC [>0q` and a kitty graphics query. Nobody typed anything, so the line never clears and the 25 second ready fallback does not help.

Reproduced with a direct test of `newTypingState().feed` at ac800ad8:
- `ESC ]11;rgb:0000/0000/0000 BEL` (and ended by `ESC \`): unfinished, line `11;rgb:0000/0000/0000`
- `ESC P>|Term 1.0 ESC \`: unfinished, line `>|Term 1.0`
- `ESC _Gi=1;OK ESC \`: unfinished, line `Gi=1;OK`
- `ESC OA` (arrow key, application mode): unfinished, line `A`
- `ESC [?62;22c`: correct, empty

Fix, smallest change: in `feedByte`, consume OSC (`ESC ]`), DCS (`ESC P`), APC (`ESC _`), PM (`ESC ^`) and SOS (`ESC X`) up to BEL (OSC) or `ESC \`, also when split over two reads, and consume the one byte after `ESC O`. Keep a real typed line held exactly as now. A lone ESC key followed by typing must not swallow the typing without end.

Tests, failing first: the five cases above, each also split at every byte; text typed before and after a reply is still held; one PTY test where the child sends the colour query, the terminal answers, and a steer is still delivered.

Second, small: when a steer is held for typing, the sender's receipt says so ("held, the person is typing") instead of only "pending: check with bashy chat sessions".
