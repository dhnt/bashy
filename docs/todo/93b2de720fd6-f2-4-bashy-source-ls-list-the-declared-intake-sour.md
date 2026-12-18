---
id: 93b2de720fd6
kind: task
title: 'F2.4 ''bashy source ls'': list the declared intake sources'
seq: 4228
status: done
priority: p2
labels:
    - fabric
created: 2026-12-13T08:28:36.097937Z
assignee: pool-26yp43evdscq2jul
sprint: 929
sprint_id: 9f650b23-0b76-5c6c-b1fb-e0d87df5cbd1
sprint_title: 'Bounded auto evolve: bounded kinds, a size check and bounded sprints (MVP)'
closed: 2026-12-18T22:10:04.067558Z
closed_by: pool-26yp43evdscq2jul
submitted_by: pool-26yp43evdscq2jul
submitted: 2026-12-18T22:08:29.92417Z
---

Reviewed 2026-12-18 (Sprint 929 supervisor review); cut to what remains.
Inspected: 'bashy watch --list-presets' (lists every preset with its description, no --json record, does not say which ones file intake), 'bashy watch --rules FILE' (previews an intake rule unless --apply), the local presets folder under the bashy home watch/presets (empty on the dev box), yoke/pkg/watch/presets.go and hook.go (SinkSpec type intake). There is no 'bashy source' verb.
Problem: no command lists the declared intake sources, so an agent has to read code to know what feeds intake.
Change (just enough): 'bashy source ls [--json]' as a Bash# skill-script (examples first, registered through bashy-defaults): it lists the rule files, local and shipped, that carry an intake sink, with name, source type, kind, the intake source word and the file path. Adding a source stays what it is today: write a rule file in the presets folder and preview it with 'bashy watch --rules FILE'; the script's help says so in two lines.
Acceptance: the script's own test (the pattern of examples/research/research_test.go): with two rule files in a temp presets folder, one with an intake sink and one without, 'source ls --json' returns exactly the first with its fields; an empty folder returns an empty list and exit 0; an unreadable rule file is an error naming the file and the fix.
Tests: the skill-script's test. Size: 1 point.
Not in this item: source add, rm and test (F2.4b), the schedule entry, listing the built-in emit points (F2.3 62ae70f0).
Design: docs/sprint-929-master-execution-plan.md
