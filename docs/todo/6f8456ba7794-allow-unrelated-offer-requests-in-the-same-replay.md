---
id: 6f8456ba7794
kind: enhancement
title: Allow unrelated offer requests in the same replay shard to run concurrently
seq: 5140
status: todo
priority: p2
created: 2026-12-24T00:59:11.173228Z
---

In yoke pkg/broker/offer_replay.go, replayOffer holds the shard lock across execution for up to 30 minutes. A different request key in the same shard can wait for that call. Consider a per-key lock with safe cleanup. Test concurrent distinct keys in one shard, same-key replay, restart, expiry and single metering.
