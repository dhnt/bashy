---
id: 0560cec4af35
kind: bug
title: 'bashy TestSiblingPinsAgree fails at main: ycode requires bash 5f1d5131 (12-12), older than bashy''s bash 891ac115 (12-14)'
seq: 4703
status: done
priority: p2
labels:
    - release
created: 2026-12-16T18:46:59.876939Z
closed: 2026-12-24T09:59:08.437763Z
---

Seen verifying S914 W1 pin on the gate lane (GOWORK=off go1.27.4). Fails identically at bashy 4487d8fd before the S914 change. Cause: the ycode pin's own bash requirement lags bashy's bash pin; a ycode bump (bash -> 891ac115) or bashy's ycode pin move fixes it. Not repaired in S914 (out of scope).
