---
id: 08ac3811bf5d
kind: bug
title: bashy shell panics when a Windows program exits with a code whose low byte is 0 (exit 256, PowerShell -File missing = -196608)
seq: 4998
status: todo
priority: p1
labels:
    - windows
created: 2026-12-21T19:00:55.394322Z
sprint: 952
sprint_id: c163ec67-9ae3-54b8-b9f3-f0175e826749
sprint_title: 'bashy git parity 2: legitimate git forms the native engine refuses'
---

Sighting (rc.59 release QA, 2026-12-21). Repro on the gate host's Windows side, installed bashy rc.58 3f8a309b: `bashy -c 'cmd /c exit 256'` -> panic: ended up with a non-nil exitStatus.err but a zero exitStatus.code (exit 2). `bashy -c 'cmd /c exit 256; echo rc=$?'` prints rc=0. Also seen on the Windows QA host's outpost SSH shell (rc.57 ec3819e1): a failing `powershell -File <missing path>` (exit -196608 = 0xFFFD0000) panicked the session shell. Root cause: Windows exit codes are 32-bit; the exec path converts them into ExitStatus, a uint8 (bash interp/api.go type ExitStatus uint8, unchanged at 14c66c82), so a non-zero code with low byte 0 becomes code 0 while the error is kept, breaking the invariant checked at interp/api.go:3869. Classification: product defect, pre-existing (rc.57, rc.58, frozen rc.59 bash 14c66c82). 8-bit truncation of $? matches MSYS bash; the panic does not. Fix where the exit code is converted: keep the invariant (no error with code 0), with a Windows test for exit 256 and -196608. Impact: the agent's main path on Windows (outpost SSH lands in the bashy shell); one failing child ends the session.

Supervisor decision (2026-12-21): KNOWN LIMIT for rc.59 (in the release notes). This is the FIRST story of sprint 952 and must land before the candidate that is frozen for certification. Acceptance: the engine change in the shell engine repo (bash interp), the sealed Bash gate 86/86 in both modes with fixture names, and a Windows test for exit 256 and for a 32-bit code (for example -196608), each proving no panic and a non-zero $? where bash semantics require it.
