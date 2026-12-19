---
id: af103279daf5
kind: feature
title: A story whose contract and code are in different repositories needs two wishes and a pin bump by hand
seq: 4862
status: todo
priority: p2
labels:
    - shaping
created: 2026-12-19T00:26:15.781725Z
---

Found 2026-12-18 running Sprint 930 story S930.2 through the shaping lane (bashy shape wish src/yoke). The code is in yoke and the surface's contract is in bashy, which cites a yoke test through its pinned module. The lane takes one repository per wish, and a proposal merged to yoke's local branch has no published version for bashy to pin. Wanted: a design for a change that spans repositories. Needs its own review and plan first; not a quick fix.
