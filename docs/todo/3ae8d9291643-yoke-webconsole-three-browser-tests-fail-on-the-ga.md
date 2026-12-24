---
id: 3ae8d9291643
kind: bug
title: 'yoke webconsole: three browser tests fail on the gate host at main (Files Apps control, Files theme, Genie review bar)'
seq: 4335
status: done
priority: p2
created: 2026-12-13T19:32:48.637891Z
closed: 2026-12-24T16:00:00.048148Z
---

Found 2026-12-13 during Sprint 856. On the gate host WSL lane as the test user: go test -tags verifydom ./pkg/webconsole/ fails TestDOMFilesAppsControl (console_dom_test.go:365: the Files header has no Apps control), TestDOMFilesFollowsTheConsoleTheme and TestDOMGenieReviewBar. Same three fail at yoke 326f257e (before the Sprint 856 changes) in the same venue, so they predate that sprint; every other test in the package passed at 92911950. Root cause not yet identified (product, test or venue): the log also warns the file browser cache directory has under 8 GB free on that host. Last green evidence for these three is unknown; find it and bisect before any fix.
