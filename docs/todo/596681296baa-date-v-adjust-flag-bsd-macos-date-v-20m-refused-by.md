---
id: 596681296baa
kind: task
title: 'date: -v adjust flag (BSD/macOS date -v+20M) refused by the pure-Go date applet'
seq: 4661
status: todo
priority: p2
created: 2026-12-16T07:27:01.863403Z
---

Wish, one sighting (S908, 2026-12-16): an agent on macOS wrote 'date -u -v+20M +%H:%MZ' (BSD date's documented -v adjust) to compute a time 20 minutes ahead; bashy date refused with 'unknown shorthand flag v'. GNU spelling 'date -d +20min' is the equivalent. Per the agents-are-the-customer rule, record it; build only if it recurs.
