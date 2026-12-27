---
id: 37f3d983db8d
kind: bug
title: 'Today on the phone: the login does not work'
seq: 1798146192
status: todo
priority: p1
labels:
    - today
created: 2026-12-27T19:59:52.104037Z
sprint: 993
sprint_id: 5fca3775-c6dd-5fc2-a19b-94f869f1d394
sprint_title: Today and long-running agents
---

Owner, 2026-12-27, from the Today chat: the login does not work on the phone. Which login is not known yet; the owner was asked. Not reproduced, root cause open.

Two candidates:
1. The assistant's Sign in in the chat. Today a paired phone is refused on purpose (shapeware/today-chat: only the owner at the computer may ask for it; yoke pkg/webconsole/today_chat.go answers 'Sign in on your computer'). If this is it, the phone needs a safe way that works, or a plain message with no dead button.
2. The phone's own access to Today (pairing or sign-in expired) with no way back in.

First: ask or confirm which one, reproduce it on a phone-sized page as a paired device, record the cause. Any new right for a phone is a security change: contract first, and the owner decides.
Accept: the reported login works from the phone, or says in one line what to do and where; a stranger or an unpaired phone still gets nothing; a browser test covers it.
