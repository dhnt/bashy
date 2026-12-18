---
id: "508604466870"
kind: bug
title: 'Spree check: a dependency named in untrusted item text must not count as requested'
seq: 4822
status: done
priority: p2
labels:
    - fabric
reporter: qiangli
created: 2026-12-18T22:05:37.428699Z
closed: 2026-12-18T23:27:52.001329Z
parent: 413d3d0bcab0
---

Found at the Sprint 929 review of S851.9 (yoke 68307d89, pkg/weave/weave_size.go requestedModule). A new go.mod requirement passes the gate when its module path appears in the item's title or body. For an item filed from intake the body is report text from outside, so a report can name a module and have it pass. Before this change there was no dependency gate at all, so this is not a regression. Fix candidates, to be reviewed first: do not honour the text for items that came from feedback or carry a parent; or take the allowed module from a field a reviewer sets.
