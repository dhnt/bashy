---
id: d09fc7daca67
kind: bug
title: 'Two browser tests lose a click under load: launcher under a base path, Needs-you reports'
seq: 1798146271
status: done
priority: p2
labels:
    - today
created: 2026-12-29T19:46:01.359902Z
closed: 2026-12-30T12:25:38.530309Z
---

TestDOMLauncherOpensUnderBasePrefix (launcher_ondemand_dom_test.go:292) and TestDOMSprintNeedsYouReportsStandApart (board_reports_dom_test.go:261), yoke pkg/webconsole. Normally about 1 second; now and then they wait until the 90-second limit after a click. Measured 29 Dec on macOS, four copies at once: yoke main 182d79bc fails 6 of 176 runs, branch app-beside-chat 663985b1 fails 4 of 200, so it is on main already. A few failures end in under 1 second, with another message: read those first. Cause not yet proven. Guess: the click lands while the page still moves, as in A-65 (a24266e4e90f) and A-169 (75809aa89f97). The census 53aaca75042c lists the second test as slow under load. The freeze check can meet it.

Seen again 29 Dec in full runs of the trial branch: TestChatUIStatesAndDraft (0 of 90 alone and under load, old and new code) and TestTodayPhonePanel (0 of 12 alone).

Also TestDOMNeedsLogin once in a full run, 0 of 18 alone.

Causes found, 29 Dec, by recording clicks and page state at the moment of failure:

- TestDOMNeedsLogin and the others click right after the page opens. The target
  still moves (22 px at 79 ms) and the click hits what is there now. A person is
  not that fast. Repair: the tests click once the target has kept its place.
- TestDOMSprintNeedsYouReportsStandApart: after "clear" its fake stream takes the
  reports away again 50 ms after each new page. Repair: the fixture is reset.
- Product, small: each update of the request list replaced the "Sign in as the
  host owner" link, so a click during an update could be lost. Repair: a heading
  that says the same stays the same element.
- Two steps of TestDOMNeedsLogin ran into a page change. They wait for it now.

Before: 4 failures in 96 runs under load. After: 0 in 160 (sign-in test) and
0 in 60 (reports test). TestChatUIStatesAndDraft and TestTodayPhonePanel use the
same helper; they failed too rarely (0 of 90, 0 of 12) to prove it for them.
