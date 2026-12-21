---
id: 1664db91bf0c
kind: bug
title: 'Windows: ''bash'' in a bashy dag task or script resolves to the WSL launcher (System32\bash.exe), and the drop-in bash.exe has no coreutils'
seq: 5014
status: todo
priority: p2
labels:
    - windows
created: 2026-12-21T22:27:58.023121Z
---

rc.59 real-agent lane on the Windows QA host (rc.59 fbace1c4 installed by the fixed install.ps1): the dag target runs 'bash examples/shaping/hello-world/e2e-agent.sh'. In the task, 'bash' resolved to C:\Windows\System32\bash.exe (the system PATH precedes the user PATH that holds %LOCALAPPDATA%\outpost), i.e. WSL: BASH=/bin/bash and no Windows env vars arrive (the lane failed 'requires BASHY_REAL_AGENT_E2E=1'). With the install dir first on PATH, 'bash' is the pure drop-in bash.exe without coreutils: 'dirname: command not found'. Repro: a dag task that runs bash -c 'echo $BASH $SOMEVAR' with SOMEVAR exported. Classification: product gap on Windows hosts with WSL. Fix direction: inside bashy (dag tasks, scripts), resolve 'bash' to bashy's own bash personality with its coreutils, or the sibling bash.exe plus coreutils, never a WSL launcher; and have the dag task name its interpreter explicitly.
