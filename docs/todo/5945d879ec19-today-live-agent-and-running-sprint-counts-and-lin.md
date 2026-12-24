---
id: 5945d879ec19
kind: feature
title: 'Today: live agent and running sprint counts, and links to Chat, Sprints and Apps (rc.60)'
seq: 5229
status: todo
priority: p1
labels:
    - today
reporter: owner
created: 2026-12-24T19:40:36.223629Z
---

Owner, 2026-12-24: "implement the change for today as we have discussed and make it part of rc60 release". The release supervisor approved this slice for rc.60.

Patch: `$BASHY_HOME/handoff/today-counts/today-counts.patch`, 23178 bytes, sha256 05bfa887c2c3b9d2ad6fb73b7962ae282e3feeea8d89aa7d7322f7e143afd16b, base qiangli/bashy e77a6ae6.
Behavior: the status line starts with "N agents live · N sprints running" (terminal, --json and page). A count that cannot be read is left out. On the console's personal Today page the counts open the Sprint page, and links open Chat (steward), Sprints and Apps; Chat and Sprints show only while served.
Evidence: green on a clean clone, macOS arm64: examples/today (with headless Chrome), examples/defaults, internal/agentos Today|Embed|Shipped|Default|UI, root pin and kb tests.
Remaining for rc.60: Today tests on Linux with a browser, internal/agentos Today names, embedded copies; QA opens the page once per OS.
Not included, next sprint: assistant chat inside Today, Team page, named members.
