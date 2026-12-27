---
id: 455d322ff6f1
kind: task
title: The assistant started from Today is signed out on a Mac whose outpost is a boot service
seq: 1798146170
status: todo
created: 2026-12-27T17:37:49.357457Z
sprint: 891
sprint_id: b6311bca-6ae1-5b6f-8d2c-ceb84f0a6e34
sprint_title: 'The rod: an agent finds and adds any app or service as a Bash# skill-script, one command per step'
---

Root cause (2026-12-27): the outpost runs as a macOS boot service, outside every login session, so the page and each agent it starts cannot read the login keychain, where the tool keeps its subscription sign-in. The tool answers 'Not logged in' and Today said only 'The assistant process stopped'. The page worked before only when it had been started from a terminal.
Fix: a service unit may declare desktop_session; the page does. The monitor then runs it in the person's desktop session through a stand-in, and moves it there after login. Today says the assistant is signed out and offers Sign in, on the computer only.
Accept: A-42, A-166 and A-167 of shapeware/today-chat.
