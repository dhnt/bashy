---
id: 2754d2a72dbd
kind: task
title: 'Tour (bashsharp/tour, scheduled run 49032498817 on rc.52): windows-latest stripped leg fails advanced/k8s: ''podman-machine-default: VM does not exist'', ''exec: "ssh-keygen": executable file not found in %PATH%'', ''bashy''s podman is not running (create its VM once: bashy podman machine init && bashy podman machine start)''. On the stripped leg nothing creates the VM and ssh-keygen (needed by podman machine init) is not on PATH. Root-cause: should bashy podman machine init work with bashy alone (ssh-keygen from bashy?), or should the tour create the machine first? Check whether rc.51 passed this leg (regression vs pre-existing).'
seq: 4263
status: todo
priority: p1
created: 2026-12-13T10:54:41.984493Z
---
