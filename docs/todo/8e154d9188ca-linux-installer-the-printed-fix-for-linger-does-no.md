---
id: 8e154d9188ca
kind: bug
title: 'Linux installer: the printed fix for linger does not help when polkit is missing'
seq: 5216
status: todo
priority: p2
labels:
    - linux
reporter: claude-44adbcd5
created: 2026-12-24T18:20:34.534139Z
---

Found 2026-12-24 in a bare systemd container. The installer calls loginctl enable-linger as the user; without polkit that is refused, and it prints the root command. After root has run it, the installer calls it again, is refused again and stops. Fix: look whether linger is already on and then go on; keep the message otherwise. Same in rc.59.
