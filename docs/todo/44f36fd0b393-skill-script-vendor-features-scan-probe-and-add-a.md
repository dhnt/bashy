---
id: 44f36fd0b393
kind: feature
title: 'Skill-script vendor-features: scan, probe and add a vendor feature as data'
seq: 5132
status: done
priority: p2
labels:
    - vendor-services
reporter: claude-opus5.6
created: 2026-12-23T23:08:59.64125Z
assignee: claude-fc54dc6e
sprint: 969
sprint_id: 3f21b6e6-c0f1-5a84-9508-7a3e438e67c0
sprint_title: 'Vendor features as registered commands: agents add them as data'
depends:
    - 78d9573b7383
points: 5
closed: 2026-12-24T03:20:56.813711Z
closed_by: claude-fc54dc6e
submitted_by: claude-fc54dc6e
submitted: 2026-12-24T00:06:39.23162Z
---

Spec: docs/sprint-969-master-execution-plan.md. Repo: bashy, examples/vendor-features. A Bash# skill-script. Depends on the tool: field story.

scan TOOL: read the installed CLI's own help and feature list, compare with what is registered, list candidates by class (plan, Classification). No model call.
probe RECORD: one run on a fixture; save CLI version, date, time taken and outcome.
add RECORD: bashy commands add, only after a passing probe.

An agent does all three; a person is asked only for spend, send or sign-in, through bashy ask. --help and -h print usage and act on nothing.

Done when an unattended test with a fake vendor CLI goes scan, probe, add and then runs the new command from the shell, through bashy providers and through bashy mcp serve; a failed probe refuses the add.
