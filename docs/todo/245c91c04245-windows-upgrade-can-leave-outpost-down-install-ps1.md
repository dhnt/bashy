---
id: 245c91c04245
kind: bug
title: 'Windows upgrade can leave outpost down: install.ps1 moves outpost.exe aside before stopping, and the outpost task never restarts a killed outpost'
seq: 4981
status: todo
priority: p1
labels:
    - windows
created: 2026-12-21T15:49:33.046862Z
---

Classified PRODUCT (upgrade path, the 80eb1f4c requirement). Found during rc.59 QA on the Windows QA host, 2026-12-21. Evidence on the host:
(1) The outpost scheduled task (S4U, boot trigger, restart-on-failure PT1M x999) does NOT restart outpost when its process tree is killed. At 07:14:16 'taskkill /PID <task process> /T /F' killed it (record ~/rc59qa/exp/kill.txt). No start followed until a manual 'schtasks /run' at 07:23, 9 minutes later. Restart-on-failure is therefore no watchdog for a killed outpost.
(2) install.ps1 (outpost scripts/install.ps1) runs Move-Item outpost.exe -> outpost.exe.previous BEFORE Stop-MyOutpost. It restores and restarts only from its own failure path (Start-MyOutpost then throw). If the installer process dies between the stop and the restart, nothing restores or restarts: outpost.exe is missing, outpost is stopped, and the task cannot start it. This happens whenever the installer runs inside outpost's process tree, because Stop-MyOutpost runs taskkill /T on the supervisor and so kills its own caller. That is how an agent upgrades a remote Windows host over outpost SSH, the main path for agents.
Expected: an upgrade never leaves the host without a running outpost. Either install.ps1 detaches itself from outpost's tree before stopping it, or the restore and restart are owned by something that survives (the task, or a one-shot recovery task registered before the stop); and the task restarts a killed outpost.
Test: run the documented one-liner from an outpost SSH session on a Windows host. outpost must be back on the new version (or the old one, on failure) within 2 minutes, with no manual step.

## Scope check (2026-12-21, claude-2de4b155)

- outpost's Go upgrade worker (cloudbox push, `upgrade --local`): checked by reading the code, not by test, and not affected. The swap renames the running binary aside and puts the new one in place without stopping outpost first (internal/agent/upgrade worker and swap). The restart is the daemon's own exit, which the supervisor respawns, or a detached re-exec. No installer runs inside outpost's tree. The design is the same at rc.57. The release manager confirmed this independently (release report, section 'Go upgrade worker').
- `bashy self install`: does not stop outpost. With outpost running, it checks presence and hands the staged archive to the running daemon (bashy internal/agentos self_pair.go, installProduct), which uses the same worker swap.
- Fix scope: scripts/install.ps1, which moves the binary aside and stops outpost with taskkill /T, plus the outpost task definition (restart trigger). Branch review/245c91c0 in outpost.
