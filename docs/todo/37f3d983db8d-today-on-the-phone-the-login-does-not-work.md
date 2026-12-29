---
id: 37f3d983db8d
kind: bug
title: 'Today on the phone: the login does not work'
seq: 1798146192
status: done
priority: p1
labels:
    - today
created: 2026-12-27T19:59:52.104037Z
assignee: pool-6xco5cnt72iyfaix
sprint: 993
sprint_id: 5fca3775-c6dd-5fc2-a19b-94f869f1d394
sprint_title: Today and long-running agents
closed: 2026-12-28T12:55:08.258571Z
closed_by: pool-6xco5cnt72iyfaix
---

Owner, 2026-12-27: the login does not work on the phone ("Phone access refused"), met through Plan with me.

Root cause: the Plan with me list offered "Sign in" to a paired phone, but the phone listener refuses every sign-in page with bare words. Second fault: a phone's sign-in ended after 12 hours while its pairing promises 24.

Fixed in yoke 9bc4a292: a phone sees its requests and "Answer them on your computer", no sign-in link; a refused page says what to do; the sign-in lasts as long as the pairing. A phone gets no new right. Tests: TestPhonePlanWithMe (browser, red on the old code), TestPhoneRefusalSaysWhatToDo, TestPhoneSignInLastsAsLongAsThePairing.
Installed on the owner's Mac as a local build; the owner retests.


Second part, owner decision 2026-12-27: a paired phone may answer requests, with no PIN and no extra choice; a lost phone is removed on the computer. Yoke 036ade5b, bashy ecee7224: only the owner's live phone that may open the board, only requests, each answer records the phone. Test: TestPhoneAnswersRequests; contracts hitl A-66 and today-chat A-170, A-171. Installed on the owner's Mac; the owner retests.
