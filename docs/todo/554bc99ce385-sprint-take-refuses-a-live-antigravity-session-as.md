---
id: 554bc99ce385
kind: bug
title: 'sprint take refuses a live Antigravity session as manager: ''owns nothing here'''
seq: 1798146088
status: todo
priority: p2
reporter: claude-opus5.5
created: 2026-12-26T11:34:05.257056Z
---

2026-12-26: 'bashy sprint take 987 --owner agy-2931f7c0' was refused with 'sprint manager "agy-2931f7c0" owns nothing here, so mb/chat/inbox cannot reach it', although agy-2931f7c0 is a live, steerable session that receives mb mail (bashy chat sessions shows it). The same refusal happened on 2026-12-25 for 'sprint start 987'. Effect: the sprint's real manager cannot take the lease, so the supervisor had to hold it to record acceptance, and the vendor gate then saw the wrong author and needed --override. Root cause to find: how take resolves an --owner to a reachable seat (probably the launch record vs the registered agent, as in VERDICT-20).
