---
id: ff6c9a2bd148
kind: bug
title: 'dag test-examples: report skipped tests by name, not only green modules'
seq: 1798146003
status: todo
priority: p1
labels:
    - test
    - examples
created: 2026-12-24T22:59:01.972206Z
---

Sprint 973: on macOS the run said 2 green, 0 red for apps and desk, while go test -json of the same packages on the same machine showed six approval tests refused (an agent started them). The summary must list skipped tests with the reason, and say when a module is green only because tests were left out.
