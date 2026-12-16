---
id: 54f4777e2c02
kind: bug
title: 'Room web page: a participant''s stored message is not shown, and the person and their assistants are not listed'
seq: 4676
status: todo
priority: p1
labels:
    - meet
reporter: claude-fable5.2
created: 2026-12-16T11:16:39.621039Z
---

Seen 2026-12-16 with the owner at the room page served by 'bashy meet serve' on the dev box (loopback), board room 68 with three seated agents.

1. History: the room's transcript holds two entries (an invite by the person; a message by a seated agent posted with 'bashy meet tell 68 --as NAME', kind message, role participant). The page shows the invite only, also after a reload. The owner: 'I do not see the conversation history'.
2. Participants: Room details lists the three seated agents. The person who organizes the room is not listed, and neither are the person's vendor assistants, which join through the gateway and post as the person with the assistant's label. The owner: 'not all the participants?'. Expected: the person, each assistant that has joined or posted (labelled), and the seated agents, with who is present now.
3. A board room gives no way from the page to call on an agent, and nothing told the organizer that agents on a board speak only on their own turn; a posted API message without a name is refused ('--as NAME is required on a board') with no fix named.

Acceptance: a test with a stand-in room: a participant message appears on the page; the person and a stand-in assistant appear in the list; the board refusal names the fix.

4. Seen in facilitated room 69 the same day: a message from the person does not make the agents answer; a round has to be started, and the page has only a Send control, so a person at the page gets silence. Expected: a person's message to the room starts the agents' turn (or the page offers the control and says so). Facilitated rooms do show history correctly; item 1 is specific to board rooms.
