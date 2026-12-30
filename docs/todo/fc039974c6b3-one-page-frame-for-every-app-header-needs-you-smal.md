---
id: fc039974c6b3
kind: enhancement
title: 'One page frame for every app: header, Needs you, small dashboard, content, footer'
seq: 1798146288
status: done
priority: p1
labels:
    - today
created: 2026-12-29T22:44:04.117829Z
assignee: claude-opus5.6
sprint: 1005
sprint_id: 1089dc33-1515-5c1c-ad7b-4039f1230ad8
sprint_title: 'Today header and panes: next improvements'
closed: 2026-12-30T03:22:29.772467Z
closed_by: claude-opus5.6
---

Owner, 29 Dec: Needs you is the notification strip at the top for all apps and tools, not only Sprint. The frame from top to bottom: header | Needs you | small otel dashboard | content (the Apps list, or the open app) | footer. What exists: Today has Needs you and the bashy-pulse stats bar; Sprint has a Needs you strip and gauges of its own; Apps and the other pages have neither. Do: one Needs you part and one bashy-pulse, drawn by the shared frame from the same records; remove the copies on Today and Sprint. A page beside the chat draws none, because the frame around it does. Keep: quiet green line when nothing waits, red only when something does; a paired phone or a visitor sees only what it may see. Goes together with the stories for hiding the stats bar (0f698f18) and for the other console pages (8e76354e).

Owner, 29 Dec (later), go for this story and three additions:

- Needs you is a setting like the stats bar: Settings on Apps says whether each
  is shown on the page. When Needs you is hidden and something waits, the header
  shows a notification icon with the count; a click opens the list. Nothing
  waiting: no icon. A request is never hidden without that icon.
- No new wheel: the frame works like a computer desktop. Apps is the desktop
  (icons, background), the header is the task bar (pinned = starred apps, "…" =
  all apps, notification icon on the right), the small dashboard is the status
  bar, an open app is a window, and at most two are side by side.
- Taken from the desktop: pinned apps, a notification area with a count, a status
  bar that can be hidden. Not taken: free or overlapping windows, drag and drop.
- Pitfall: the count and the list come from the same record and access rules as
  today; a paired phone or a visitor learns nothing new from the icon.

Owner, 29 Dec (last word on size): keep it very simple. Top bar (apps, tasks,
status), content (the Apps list or the chosen app, with the chat), footer. No
full desktop and no phone home screen: the agent chat is the primary interface.
So Needs you and the stats are parts of the top bar that a setting shows or hides.

Built 29 Dec on the trial branch app-beside-chat (owner's go): header with the
chat icon (only while the chat is closed), the bell (only while something waits
and its list is hidden) and a settings icon with Needs you, Stats and "All
settings"; below it Needs you and the stats. No close button on each part: the
settings icon is the one place. On a phone the app links have a row of their own.

Owner's trial, 29 Dec, two defects, fixed on the trial branch:
- Needs you turned on had no effect on Today. Cause: Today drew only the list of
  requests, which is empty when none waits; it had no quiet line like Sprint and
  Team. Now it has the same box, and the list takes its place when one waits.
- The frame differed. Cause: Sprint's card enclosed Needs you and the stats, and
  the four pages had four widths. Now one width and the bar outside the card.
