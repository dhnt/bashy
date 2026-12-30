---
id: 8a54061f6283
kind: task
title: 'app pair: a code used at once is refused until the network port opens'
seq: 1798146336
status: todo
created: 2026-12-30T17:53:52.488886Z
sprint: 1008
sprint_id: 13d8389c-5dae-5ef3-ba8b-ba3a4af3893d
sprint_title: The store and contract work, from the first item to the paid job
---

Seen by the rc.66-dev install check. app serve --bind lan --pair opens the LAN port only while a code or device exists and looks every 2 s (yoke pkg/webconsole/cmd.go runPairGatedListener). A program that opens the address right after 'app pair --json --no-wait' gets connection refused. A person who scans a code does not notice. Small idea: app pair says it is ready only when the port answers. Not blocking.
