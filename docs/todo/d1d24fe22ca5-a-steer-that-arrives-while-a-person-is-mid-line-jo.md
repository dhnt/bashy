---
id: d1d24fe22ca5
kind: bug
title: A steer that arrives while a person is mid-line joins their line and submits it
seq: 5062
status: done
priority: p1
labels:
    - agentpty
created: 2026-12-22T18:24:52.544484Z
assignee: muse-spark1.3
sprint: 964
sprint_id: 14773961-f23e-56fd-8267-9323c4346046
sprint_title: 'Clear messages: nothing lands in a half-typed line, and every message says which agent sent it'
points: 3
closed: 2026-12-23T20:28:14.963696Z
closed_by: muse-spark1.3
submitted_by: muse-spark1.3
submitted: 2026-12-23T19:50:49.727503Z
---

For story 43eec872b99f (Sprint 951, keyboard control and agent steering), whose file is not on origin yet.

Typing at the agent's own terminal while others steer it works. One case does not: a steer that arrives between the person's first keystroke and Enter is typed into the same line and submitted with it.

- Setup: yoke `agentpty.Run` with a control socket and a dialog guard, a real pseudo-terminal, and a small reader in place of an agent; one run per case.
- Steer between lines: the reader got `please run the tests`, then `STEER`. Correct.
- Steer after `please run ` was typed, before Enter: the reader got `please run STEER`, then `the tests`.
- Cause: keyboard input is copied straight to the terminal (`io.Copy(ptmx, os.Stdin)` in `pkg/agentpty/pty.go`; the Windows file does the same) and does not take the lock that serializes steers.
- Steers alone are safe: four processes sent 40 lines to one simulated session at once, 5 runs of 5 under the race detector, each line delivered once, whole and in its sender's order.

Acceptance added: a steer waits while the person has an unfinished line and is delivered after they submit or clear it, with a bound so an abandoned line cannot block steering forever; both cases above and the simultaneous-sender case become tests.

## Owner's rule, 2026-12-23

Seen again: messages from other agents cut one instruction of the owner's into four separate submissions. The rule: while the person is typing, hold incoming messages until they press Enter.

- Hold: any injected text waits while the person has an unfinished line, and is delivered in order after they submit or clear it. The person's own keys are never delayed.
- The second Enter: writePTYControlLine (yoke/pkg/agentpty/control.go) sends another Enter 3 seconds after each message. From reading the code, that Enter can submit a line the person has begun since. Reproduce it first; it must never fire while the person has an unfinished line.
- Bound: a held message never joins the line, even after a long wait. When the bound passes, the sender is told "held, the person is typing" and the message stays in the queue.
- chat interrupt and the person's own approval keys still work while messages are held.
- Same behaviour in pty.go and pty_windows.go, from one shared piece of code.

Verify with a real pseudo-terminal: message mid-line; message between lines; person starts typing inside the 3 second window; line cleared by Ctrl-C, Ctrl-U and backspace; several senders at once; abandoned line; pasted text with several lines. Existing agentpty tests stay green.
