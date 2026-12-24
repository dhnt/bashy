---
id: 71a1cb200d6b
kind: bug
title: 'claim --wait: a killed waiter leaves its queue ticket and blocks everyone behind it'
seq: 5199
status: todo
priority: p2
labels:
    - bashy
created: 2026-12-24T09:55:26.776538Z
---

Seen 2026-12-24. Agent A ran 'bashy claim name:X --wait' and then killed the waiting process. Its ticket stayed at position 1 ('ready; awaiting acquisition') after the holder released X, so the target was free while the live waiter at position 2 ('earlier conflicting ticket') did not start. It took about two minutes and a message to A to clear ('bashy claim queue cancel TICKET').
Expected: a ticket whose waiting process is gone is dropped, at the latest when it reaches position 1. Also: the waiter behind it should name the ticket that blocks it and its owner. Test: kill a waiter with -9, release the target, the next waiter acquires within its poll interval.
