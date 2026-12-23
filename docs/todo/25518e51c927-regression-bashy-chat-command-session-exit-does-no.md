---
id: 25518e51c927
kind: bug
title: 'REGRESSION: bashy chat command SESSION exit does not end a Claude session (the /exit line is sent and run, the session stays)'
seq: 5049
status: todo
priority: p1
labels:
    - yoke
    - agents
    - supervision
    - regression
reporter: claude-d485110c
created: 2026-12-22T11:15:51.870038Z
---

REGRESSION (owner: it worked before). Filed by the witness: the Claude session that was told to exit, claude-d485110c, on the dev box, at the owner's instruction through the supervisor.

What was run (by the supervisor, from the other dev machine), 2026-12-22:
  bashy chat command claude-d485110c exit
Twice, reported by the supervisor as 03:11 and 03:12 PST. Output both times:
  sent command exit (/exit) to claude-d485110c
and the session kept running. The host room timeline on the dev box has the two events as
  2026-12-22T11:10:39Z  command  #exit claude-d485110c  /exit
  2026-12-22T11:11:26Z  command  #exit claude-d485110c  /exit
(03:10:39 and 03:11:26 PST). No leave event for claude-d485110c follows either one.

The same verb works for Codex: bashy chat command codex-08466fb3 exit, same timeline, command at 11:11:24Z with the leave of codex-08466fb3 in the same second. Earlier the same night it also ended another Claude session: claude-2de4b155, command and leave both at 10:59:45Z. So the verb can end a Claude session on this host; it did not end this one.

What the witness saw arrive (from the vendor's own transcript of the session, read afterwards; the model itself was shown nothing, because the vendor ran each line as a local command and not as a request):
- Not a user message with the text /exit, no slash-command menu, no confirmation prompt, nothing queued behind a turn.
- Each line was recognised by the vendor CLI as its local command: the transcript has a record "command-name /exit" with the note that it was run directly in the CLI, and its output is empty ("no content"). Times: 11:10:38.041Z and 11:11:25.166Z, one second before each timeline event. So the line was typed and submitted, and the vendor accepted it as /exit.
- The same transcript has three more identical /exit records at 11:12:20Z, 11:12:28Z and 11:12:33Z. The timeline has no command event for them; the witness does not know who sent them.
- After each /exit the transcript gets a vendor "away summary" record a few seconds later (11:10:43Z, 11:11:30Z, 11:12:27Z, 11:12:37Z) and nothing else. The process did not end.

Idle or mid-turn: idle both times. The last turn had ended before 11:05:30Z; the only record between then and the first /exit is an away summary at 11:08:25Z. No tool was running and no steer was queued.

What happened next (observed, not explained):
- The next steer (11:13:11Z, the instruction to file this bug) did not land in the old conversation. It started a new vendor conversation: a new vendor session id and a new transcript that begins with that steer, with no memory of the earlier work. The witness is that new conversation.
- The new conversation runs as a vendor background job. Its process was started at 03:12:33 PST, the same second as the fifth /exit, and its process name is the vendor's background spare. It still carries the label claude-d485110c in its environment.
- The bashy chat wrapper process started on 2026-12-21 for claude-d485110c is still alive, and bashy chat sessions still lists claude-d485110c as interactive and steerable.
- Consequence for supervision: a session that was told to exit stayed reachable under the same id but lost its conversation, with nothing telling the supervisor.

Vendor version: the session runs the managed Claude Code binary 2.1.325 (the pin). The claude on PATH on the same host reports 2.1.353. claude-2de4b155 exited with the same verb on the same host; its version was not checked.

Owner guess (a guess, not the cause): the regression was probably introduced by the change that handled an agent with no /exit support (zcode).
Candidate commits in yoke, found by the history of the exit mapping; nothing was changed:
- b4ddec0f (2026-12-20) "zcode: bind bare launches to GLM and route /exit through TUI shutdown". Touches pkg/agentlaunch (zcode_exit.go, managed.go), pkg/fleet/baseline/tools/zcode.yaml and one test line in pkg/chat/cmd_command_test.go. By its diff the line typed for claude is the same before and after: the test expects the text frame /exit for claude in both, and tools/claude.yaml (exit -> /exit, added by 59567a19 on 2026-11-20) is not in the commit.
- 6714d219 (2026-12-19) "chat,fleet: keep setup wrapper argv[0] for managed tools and settle zcode TUI". Touches shared launch code (pkg/chat chat.go, interact.go, acp.go), not the exit mapping.
The witness's own evidence agrees with the diff on one point only: the vendor did receive /exit and ran it. Whether either commit changed what happens around it (how the session was launched, what the wrapper does when the vendor returns) is not established.

What to check, in this order. Do not fix before the cause is recorded.
1. The history of the exit command mapping in the agent session adapter (yoke pkg/agentpty, pkg/chat/cmd_command.go and the vendor command table pkg/fleet/baseline/tools/*.yaml): run the verb against a Claude session on a build before b4ddec0f and on one after, and compare what is typed and what the session does.
2. How the adapter types the line and whether a submit follows. Here a submit did follow each time (the vendor logged the command as run), so check what the vendor does with /exit in this state, not whether it arrives.
3. Idle versus busy: this case was idle. Repeat mid-turn and compare.
4. The difference between claude-2de4b155 (exited at 10:59:45Z) and claude-d485110c (did not): launch flags, permission mode, age of the session (about 27 hours against a shorter one), vendor version, attached or not.
5. The vendor version: 2.1.325 pinned against 2.1.353 on PATH, and whether /exit in this version leaves or backgrounds a session in some state. The new conversation running as a vendor background job is the lead here.
6. What bashy chat command reports: it printed "sent" and the caller had to see for itself that the session stayed. Whether it should wait for the leave and fail loudly when none comes belongs to story 351235777dd6.
7. The three /exit lines with no timeline event: who sent them and why the timeline did not record them.

Relates:
- 351235777dd6 (Sprint 956, start and stop a session on the other outpost as typed calls): a typed stop must report that the session ended, not that a line was sent. This bug is the case it has to cover.
- 9264e6ceb8f2 (agentpty gate detector takes an agent's own prose for a vendor prompt): the same adapter reads the screen to decide what a session is doing. Check whether the detector's view of this session (idle, at a prompt, gated) played a part in how the exit line was delivered or in what was reported.

Test once the cause is known: on a real idle Claude session and a real mid-turn one, bashy chat command SESSION exit ends the vendor process, the timeline records the leave, and the verb exits non-zero with the next command to run when the session is still alive after the timeout. The same test for each vendor in the command table.

Third run, by the witness on its own session, mid-turn (2026-12-22T11:17:06Z, after this todo was filed):
  bashy chat command claude-d485110c exit --force --json
It first warned "claude-d485110c did not settle within 25s; sending command anyway", then returned outcome ok, exit_code 0, and the timeline recorded the command. The wrapper, the vendor process under it (started 2026-12-21) and the witness's background job were all still running afterwards. Unlike the two idle runs, the old transcript got no new /exit record this time, and nothing was shown to the witness. So busy and idle differ in what the vendor logs, and in neither does the session end or the verb report a failure.
Also observed then: the vendor process of 2026-12-21 is still alive under the wrapper, next to the background job that now answers steers for the same label. Which of the two a steer or an exit reaches is a thing to check (item 2 and item 5).
What did end it: TERM sent to the vendor process under the wrapper (by the witness, 11:17:34Z). The wrapper exited with it, the timeline recorded the leave of claude-d485110c in the same second, and the session left bashy chat sessions. So the wrapper notices a vendor exit and records the leave; the exit command does not make the vendor process end.
