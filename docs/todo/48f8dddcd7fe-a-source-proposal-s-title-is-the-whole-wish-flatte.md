---
id: 48f8dddcd7fe
kind: bug
title: A source proposal's title is the whole wish flattened to one line
seq: 4859
status: done
priority: p2
labels:
    - shaping
created: 2026-12-19T00:26:14.853369Z
closed: 2026-12-19T00:31:28.938538Z
---

Found 2026-12-18 running Sprint 930 story S930.2 through the shaping lane (bashy shape wish src/yoke). The title of proposal 3 was the full 2,300-character request. Fix: the title is the request's first line, cut to 100 characters; the whole request stays on the candidate commit.
