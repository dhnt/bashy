---
id: 8a0bec5a5ec7
kind: feature
title: 'S856-8 Data for the three views: sprint stories with brief, who is present in a room, active shaping across apps'
seq: 4327
status: done
priority: p1
created: 2026-12-13T19:03:21.071087Z
assignee: claude-fable5.2-s856
sprint: 856
sprint_id: 08e0a2cc-fccd-5ead-9a11-12ba3721a4b1
sprint_title: 'A face for every bashy tool: generated view per surface, shapeable'
closed: 2026-12-13T19:38:43.568438Z
closed_by: claude-fable5.2-s856
---

The views are thin renderings of --json; three small CLI gaps (found 2026-12-13):

1. sprint: no command returns story titles per sprint. Expose the existing join loadSprintStories (yoke/pkg/weave/weave_story_goal.go) in sprint board --json: per sprint, stories with id, title, state and a one-line brief. Check first whether steward dashboard --json --expand sprints,todo already carries it; reuse it if so.
2. meet: participants in meet list/show --json is the invited roster. Add present: who is in the room now, joined from live members the way the room card derives its roster.
3. shape: shape status is one app per call. Add one call across apps listing active candidates with stage (requested, running, ready, verified, approved).

A test per addition. The bashy workflow run step is not included. Spec: docs/plan-faces-and-promotion-2026-12.md.
