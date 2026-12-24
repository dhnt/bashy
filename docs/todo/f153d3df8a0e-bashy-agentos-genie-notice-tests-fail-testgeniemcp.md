---
id: f153d3df8a0e
kind: bug
title: 'bashy agentos: genie notice tests fail (TestGenieMCPNotice, TestGenieLocalCommandNotice)'
seq: 4970
status: done
priority: p2
labels:
    - agentos
reporter: claude-opus5.5
created: 2026-12-21T12:48:50.690563Z
closed: 2026-12-24T09:59:00.383048Z
---

Found 2026-12-21 classifying 2c0c0c11; fails alone and in a plain environment (gate-host Linux lane, bashy 76925b58), so it is not session-caused. genie_hooks_test.go:124: the site read_page call returns 'map[content:# About ...]' where the first call should carry a notice and the second none. genie_hooks_test.go:149: '1 &{map[] [] <nil> false map[]   <nil>} <nil>', i.e. run_tool today --json returned no content where content was expected. Find when the notice wiring changed (bisect), then classify.

## More tests with this cause, 2026-12-21

Also failing in every venue, recorded while classifying 2c0c0c11: TestGenieTodayRealLane (genie_today_test.go:55: fixture check runner) and TestGenieVisitIdea (genie_hooks_test.go:100: 3 0 <nil>). They may share the notice cause or not; read before fixing.
