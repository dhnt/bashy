---
id: f341879b01fa
kind: bug
title: A source proposal made by shape wish records its author as unknown
seq: 4860
status: done
priority: p1
labels:
    - shaping
created: 2026-12-19T00:26:15.164995Z
closed: 2026-12-19T00:31:36.304307Z
---

Found 2026-12-18 running Sprint 930 story S930.2 through the shaping lane (bashy shape wish src/yoke). The author came from $BASHY_AGENT, which an owner's shell does not set, though the wish knows which agent wrote the change. A core-path proposal needs the author's vendor to check that the reviewer is a different one, so 'unknown' blocks its merge. Fix: the proposal records the shaping agent.
