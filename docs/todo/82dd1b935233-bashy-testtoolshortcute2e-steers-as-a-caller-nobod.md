---
id: 82dd1b935233
kind: test
title: bashy TestToolShortcutE2E steers as a caller nobody can prove, which the chain of command refuses
seq: 1798146048
status: done
priority: p1
created: 2026-12-25T10:36:46.478283Z
assignee: claude-opus5.6
sprint: 983
sprint_id: d96ec70e-8a2e-505d-9776-9a71f0cc06be
sprint_title: 'Red tests: every test in the rc.60 comparison is green'
closed: 2026-12-25T11:15:20.192304Z
closed_by: claude-opus5.6
---

Red on Linux and Mac since steering needs a proven caller (chain-of-command A-102). A test has no person's terminal above it. Fix: the test checks the refusal and then types through the control socket of the session it started; where a caller can be proven it still checks the real command.
