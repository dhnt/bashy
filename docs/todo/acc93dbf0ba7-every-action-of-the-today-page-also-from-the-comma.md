---
id: acc93dbf0ba7
kind: feature
title: Every action of the Today page also from the command line and MCP
seq: 1798146145
status: todo
priority: p1
labels:
    - today
created: 2026-12-27T09:26:21.561846Z
---

Owner, 2026-12-27: 'make sure that all the today operations support cli (and mcp) as always for bashy tools'.

Checked 2026-12-27. Covered: page and strip (bashy today --json), answer an approval (bashy today answer), the assistant chat (bashy meet dm assistant send|read --json), start an agent (bashy fleet pool lease --today), add, stop, remove a member (fleet pool bind, release, unbind), appoint the assistant (team assign assistant --to), sprints (sprint list), watch or take a terminal (chat attach, --control), pair and end a phone (app pair, app devices, app revoke). MCP exposes the same commands through their args.

Missing:
1. The conversations with agents other than the assistant, as the page shows them: list who can be written to, read one conversation, send to one. meet.TodayRequest (yoke pkg/meet/today.go) has list, read and send already; it needs a public command with --json. A send speaks for the owner, so it needs the same proof of the person as today: contract first, an agent keeps using bashy mb in its own name.
2. The phone Terminal switch, for all phones and for one phone. Reading its state is free; changing it stays an owner decision with an approval path.

Done when shapeware/today-chat has one assertion per page action naming its command, and a test that fails when the page gains an action with none.
