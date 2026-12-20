---
id: 200fcfa2ecdb
kind: task
title: 'Give the new dev machine the system access it needs (cloud providers, GitHub, the fleet): move or recreate, whichever fits'
seq: 4935
status: todo
priority: p1
created: 2026-12-20T13:17:27.916256Z
sprint: 947
sprint_id: e6a39621-5526-532e-9003-7bb2092f9921
sprint_title: 'First work on the new dev machine: secrets, four open defects and decisions, and the saved kb'
---

Owner, 2026-12-20, narrowing the scope: NOT all 99 vault entries move. Only system access is carried, when it is needed: the cloud providers (AWS, DigitalOcean), GitHub, and access to the fleet's own machines. For each one decide whether to move the existing credential or to create a new one on the new machine, whichever is more appropriate; creating a new one and revoking the old is the better default for a token or key that is easy to issue (a GitHub token, a cloud access key, an SSH key), and moving fits what cannot be reissued. Everything else in the old vault stays behind and is recreated only when a task needs it. Done with the owner present. Vendor tool sign-ins are made fresh on the new machine. The new machine pairs its outpost as itself.
