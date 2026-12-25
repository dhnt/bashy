---
id: 814283646f82
kind: bug
title: 'Windows: page and command may keep two separate chats with the assistant'
seq: 1798146039
status: todo
priority: p3
labels:
    - team
reporter: claude-opus5.6
created: 2026-12-25T06:28:55.080034Z
---

Seen in code on 2026-12-24, not reproduced: without USER set, the command line uses the name "you", while the page uses the signed-in PC\name. The two then open different conversations.
Done when: both use the same owner name on Windows; a test covers USER unset.
