---
id: a557f5c1c8bf
kind: bug
title: 'First chat after a new install can fail: the 30 seconds to be ready include building the chat helper'
seq: 1798146325
status: todo
priority: p1
labels:
    - today
created: 2026-12-30T11:24:29.187837Z
sprint: 1008
sprint_id: 13d8389c-5dae-5ef3-ba8b-ba3a4af3893d
sprint_title: The store and contract work, from the first item to the paid job
---

Found by contract today-chat A-60 on rc.65-dev, Linux, 2026-12-30: 'waiting for steerable pool member: context deadline exceeded', shown as 'Session did not start. Check capacity and prompts'. yoke pkg/resources/agent_pool.go Start: 30 s readiness; the first 'bashy chat' compiles its helper in that time when the cache is cold. Repair: prepare the helper first (the existing adapter build with its own wait), show 'preparing, first time only', and count the 30 s from then; the page names the real reason. Do not just raise the limit. Retry works.
