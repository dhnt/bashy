---
id: 7f08ef230bf9
kind: bug
title: Report stale adapter and nested module pins in bashy mod drift
seq: 1798146068
status: todo
priority: p1
created: 2026-12-25T23:01:39.383566Z
---

Sprint 986 found a false green. With bashy/go.mod aligned to yoke fbec22b6, bashy/yoke/go.mod and bashy/optional/go.mod still referenced c03caf68. The drift report omitted those modules. Include nested custom, toolchain, tools and examples checks as well. Reproduce by changing only an adapter require or replace and check that the report names the file.
