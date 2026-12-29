---
id: 75809aa89f97
kind: bug
title: 'Today chat: the test of the phone terminal taps before the page is still (A-169 fails now and then)'
seq: 1798146256
status: todo
priority: p1
created: 2026-12-29T13:18:15.900544Z
---

TestPhoneTerminalBrowser, phone_terminal_dom_test.go:36, on main and on the candidate of 996. The messages arrive about 47 ms after the load and move the Terminal button; the tap at 67 ms lands on the card around it. Repair in the test: wait until the button keeps its place. Look also whether the button needs to move at all: a fast tap of a person could be lost the same way.

## From the verdict on 996, 29 Dec

Also for people: the Terminal button moves when the messages arrive, so a quick tap can miss it. Small, not for rc.64. After the repair of the test, repeat it often enough in the way the check starts it: it failed about once in 40 runs on the test machine, and in both full runs, so five green runs prove nothing.
