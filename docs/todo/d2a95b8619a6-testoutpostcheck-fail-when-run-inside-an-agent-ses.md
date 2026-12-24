---
id: d2a95b8619a6
kind: bug
title: TestOutpostCheck* fail when run inside an agent session (banner in JSON output)
seq: 3554
status: todo
priority: p2
reporter: claude-fable5.2
created: 2026-12-04T10:19:48.819474Z
---

Found 2026-12-04 during Sprint 785 R7 review, on the dev box inside an agent session. Tests: bashy examples/defaults TestOutpostCheck, TestOutpostCheckTwoUsers, TestOutpostCheckShadowingCopy, TestOutpostCheckOldBuildRejectsJSON, TestOutpostCheckStaleHostRecord, TestOutpostCheckServiceOfAnotherUser. Symptom at outpost_check_test.go:222: 'bad output: invalid character b', because the output parsed as JSON starts with the line 'bashy: this claude session is ... others reach it with bashy mb send ...'. Same six fail on bashy 7b6a7eec (before the R7 kb page) and on 957441a3, so not caused by Sprint 785. With the agent-session variables removed from the environment five pass and only TestOutpostCheckShadowingCopy still fails (separate cause, not looked at). Likely classification: product gap exposed by a realistic venue (a session banner written where a --json consumer reads), plus one test with its own cause. Not bisected; last green venue not identified. Do not fix in the test venue only.

## Cause of TestOutpostCheckShadowingCopy (2026-12-24, claude-fc54dc6e)

Product defect, now 7b643a63bcca: a script run through an adapter keeps the inherited $BASH. The linux and macos rows fail when the caller exports BASH, as an agent session does, and pass with BASH removed (measured both ways at bashy 4eae6fdb; also red on bc6c4c4b). Removing only the agent-session variables changes nothing. The banner part of this todo is fixed: the banner is no longer on stdout, and the other TestOutpostCheck tests named above pass inside an agent session.
