---
id: ec6d994a0c44
kind: bug
title: Today does not say 'You are caught up' while parts of the page are still updating
seq: 1798146247
status: todo
priority: p2
labels:
    - today
created: 2026-12-29T11:10:45.784104Z
---

Seen 2026-12-29 in TestTodayAcceptance on a fresh start: an approval was waiting, the page had no 'Needs you' section yet, named the parts that were still updating, and still ended with 'You are caught up.' The JSON field caught_up is set without looking at updating (bundled/today/runner/engine.bsh, where CaughtUp is filled). Same on main when a source times out. Accept: with a non-empty updating list the text and caught_up say that more may follow; one test.
