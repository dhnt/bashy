---
id: 455d322ff6f1
kind: task
title: The assistant started from Today is signed out on a Mac whose outpost is a boot service
seq: 1798146170
status: done
created: 2026-12-27T17:37:49.357457Z
assignee: claude-opus5.6
sprint: 982
sprint_id: 8f994a68-af0d-54c2-991d-8c060e7d67a5
sprint_title: 'After rc.60: tools that lose files or give wrong results'
closed: 2026-12-27T18:59:32.790497Z
closed_by: claude-opus5.6
---

Root cause (2026-12-27): the outpost runs as a macOS boot service, outside every login session, so the page and each agent it starts cannot read the login keychain, where the tool keeps its subscription sign-in. The tool answers 'Not logged in' and Today said only 'The assistant process stopped'. The page worked before only when it had been started from a terminal.
Fix: a service unit may declare desktop_session; the page does. The monitor then runs it in the person's desktop session through a stand-in, and moves it there after login. Today says the assistant is signed out and offers Sign in, on the computer only.
Accept: A-42, A-166 and A-167 of shapeware/today-chat.
