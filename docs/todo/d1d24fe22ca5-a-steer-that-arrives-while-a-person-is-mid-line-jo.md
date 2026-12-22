---
id: d1d24fe22ca5
kind: bug
title: A steer that arrives while a person is mid-line joins their line and submits it
seq: 5062
status: todo
priority: p2
labels:
    - agentpty
created: 2026-12-22T18:24:52.544484Z
---

For story 43eec872b99f (Sprint 951, keyboard control and agent steering), whose file is not on origin yet.

Typing at the agent's own terminal while others steer it works. One case does not: a steer that arrives between the person's first keystroke and Enter is typed into the same line and submitted with it.

- Setup: yoke `agentpty.Run` with a control socket and a dialog guard, a real pseudo-terminal, and a small reader in place of an agent; one run per case.
- Steer between lines: the reader got `please run the tests`, then `STEER`. Correct.
- Steer after `please run ` was typed, before Enter: the reader got `please run STEER`, then `the tests`.
- Cause: keyboard input is copied straight to the terminal (`io.Copy(ptmx, os.Stdin)` in `pkg/agentpty/pty.go`; the Windows file does the same) and does not take the lock that serializes steers.
- Steers alone are safe: four processes sent 40 lines to one simulated session at once, 5 runs of 5 under the race detector, each line delivered once, whole and in its sender's order.

Acceptance added: a steer waits while the person has an unfinished line and is delivered after they submit or clear it, with a bound so an abandoned line cannot block steering forever; both cases above and the simultaneous-sender case become tests.
