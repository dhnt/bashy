---
id: fee13ba43746
kind: bug
title: 'bashy ssh: a remote command''s non-zero exit is reported as a usage error of bashy ssh'
seq: 4979
status: todo
priority: p2
labels:
    - ssh
created: 2026-12-21T14:41:18.953287Z
---

Seen 2026-12-21 (feedback item fb-ebd1b0b604d6; triage allowed by the owner, approval 2d0276ce). Command: bashy ssh -o BatchMode=yes <gate-host alias> wsl -d Ubuntu-24.04 -u root -- bash -s < script. The remote script exited 2 (a recipe file was missing on the remote side). bashy ssh passed the status through, as real ssh does. But the stack then filed a bug-tier feedback item titled 'bashy ssh: <redacted> status <redacted>' and printed recommend kind=correct, 'correct the command usage; inspect bashy ssh --help'. The command was correct; the advice sends the agent to the wrong place. Expected: when the remote command ran and exited non-zero, say so (remote exit N) and file nothing against bashy ssh. Keep the usage advice for ssh's own failures (exit 255, or a flag ssh refused). Same pattern: any pass-through runner (ssh, wsl, exec) whose child's status is not the runner's own failure.
