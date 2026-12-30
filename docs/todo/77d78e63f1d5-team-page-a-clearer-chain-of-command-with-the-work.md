---
id: 77d78e63f1d5
kind: enhancement
title: 'Team page: a clearer chain of command, with the working agents easy to see'
seq: 1798146305
status: done
priority: p1
labels:
    - today
    - team
created: 2026-12-30T04:29:22.297219Z
assignee: claude-opus5.6
sprint: 1005
sprint_id: 1089dc33-1515-5c1c-ad7b-4039f1230ad8
sprint_title: 'Today header and panes: next improvements'
closed: 2026-12-30T12:25:19.097859Z
closed_by: claude-opus5.6
---

Owner, 2026-12-29: "Have someone work on improving the UI for the org chart) chain of command on the team page. It works but it could have a better look and feel. Eg [mark] the running/ working agents more visible". Owner's go for the work. For rc.66-dev, not rc.65-dev.

Today (yoke pkg/webconsole/artifact/team.html and team.js, about 420 lines together): "working", "Free" and "Stopped" are one small grey line of text on each card, so the eye does not find who works.

Do, smallest first:
1. State at a glance: working stands out (strong edge or fill, a mark and the word), free is quiet, stopped or at its limit warns. Shape and word as well as colour, light and dark, also readable for colour-blind people. A gentle movement at most, none when the person asked for reduced motion.
2. On a working card: the task in one line and since when. At the top one count: "3 working, 1 stopped, 8 free".
3. The chain itself: clear lines from owner to supervisor to manager to member, even spacing, long names cut cleanly, and it stays readable on a phone and in the narrow pane beside the chat.
Same data as today (the record of `bashy team --json` or what the page reads now); no new state invented on the page. Reuse the shared parts and marks; no library.

Before building: two pictures of the design to the owner through the assistant (light, and phone width).
Tests: the state shown for working, free, stopped, limit; the count; the existing Team page suite; pictures at 390, 800 and 1280 px, light and dark.
