---
id: 4b04e4b3339d
kind: bug
title: 'agent-identity A-20 is red on a cold adapter cache: the notice ''waiting for claude to build'' is not expected'
seq: 1798146322
status: todo
priority: p2
created: 2026-12-30T10:54:40.314922Z
sprint: 997
sprint_id: 198307fa-c116-54cd-8718-04b1a873bf51
sprint_title: Release v1.0.0-rc.64
---

rc.65-dev contract run on Linux, 2026-12-30: 39 of 40. bashy bde6c2cdd (29 Dec) prints 'bashy: waiting for NAME to build' on stderr after 5 seconds; the contract compares stdout and stderr together. Assertion text unchanged since 28 Nov. Smallest repair: the judge's build step builds the adapters it uses before the first assertion, so the run is warm. Do not remove the notice.
