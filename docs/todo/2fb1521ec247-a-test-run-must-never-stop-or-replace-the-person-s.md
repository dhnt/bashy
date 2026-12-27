---
id: 2fb1521ec247
kind: task
title: A test run must never stop or replace the person's running services
seq: 1798146169
status: todo
created: 2026-12-27T17:20:15.02107Z
sprint: 891
sprint_id: b6311bca-6ae1-5b6f-8d2c-ceb84f0a6e34
sprint_title: 'The rod: an agent finds and adds any app or service as a Bash# skill-script, one command per step'
---

Seen 2026-12-27 08:52 local. While the internal/agentos tests ran on a developer machine, the real 'apps' and 'bashy-mcp' service processes ended (one by signal 143, one with exit 0) and were started again within a second, detached (parent 1), with the same arguments and ports, by the older bashy first on the test's PATH, and with the test's isolated BASHY_HOME. The person's page then showed no team members, one sprint, and header links that fell back to the app list. No data was lost; stopping the two strays and 'bashy service start apps' / 'bashy service start bashy-mcp' repaired it.
Still open (root cause): which test or door does the stop and relaunch. The stray's working folder was internal/agentos and its environment carried BASHY_AGENTOS_TEST_ISOLATED=1, so it is a child of that test binary.
Accept: the caller is named; a test proves that a process with an isolated home does not stop or start a service that belongs to another home; the service monitor says so when a stranger holds its port and offers the repair.
