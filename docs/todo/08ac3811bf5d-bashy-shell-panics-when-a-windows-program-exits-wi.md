---
id: 08ac3811bf5d
kind: bug
title: bashy shell panics when a Windows program exits with a code whose low byte is 0 (exit 256, PowerShell -File missing = -196608)
seq: 4998
status: done
priority: p0
labels:
    - windows
created: 2026-12-21T19:00:55.394322Z
assignee: agy-gemini4-carbon
sprint: 967
sprint_id: 43322e77-4ee4-5e63-a869-7d03a6aa030d
sprint_title: 'Ready to freeze: two shell bugs, git that never does the wrong thing, green tests'
points: 3
closed: 2026-12-24T03:00:28.393701Z
closed_by: agy-gemini4-carbon
submitted_by: agy-gemini4-carbon
submitted: 2026-12-23T23:01:43.074665Z
---

MVP, first. The panic is still in the engine (interp/api.go, a non-nil error with a zero code). A 32-bit exit code whose low byte is 0 must not panic and must not read as success. Windows test for 256 and -196608; sealed Bash gate 86/86 both modes.

## Original

Sighting (rc.59 release QA, 2026-12-21). Repro on the gate host's Windows side, installed bashy rc.58 3f8a309b: `bashy -c 'cmd /c exit 256'` -> panic: ended up with a non-nil exitStatus.err but a zero exitStatus.code (exit 2). `bashy -c 'cmd /c exit 256; echo rc=$?'` prints rc=0. Also seen on the Windows QA host's outpost SSH shell (rc.57 ec3819e1): a failing `powershell -File <missing path>` (exit -196608 = 0xFFFD0000) panicked the session shell. Root cause: Windows exit codes are 32-bit; the exec path converts them into ExitStatus, a uint8 (bash interp/api.go type ExitStatus uint8, unchanged at 14c66c82), so a non-zero code with low byte 0 becomes code 0 while the error is kept, breaking the invariant checked at interp/api.go:3869. Classification: product defect, pre-existing (rc.57, rc.58, frozen rc.59 bash 14c66c82). 8-bit truncation of $? matches MSYS bash; the panic does not. Fix where the exit code is converted: keep the invariant (no error with code 0), with a Windows test for exit 256 and -196608. Impact: the agent's main path on Windows (outpost SSH lands in the bashy shell); one failing child ends the session.

Supervisor decision (2026-12-21): KNOWN LIMIT for rc.59 (in the release notes). This is the FIRST story of sprint 952 and must land before the candidate that is frozen for certification. Acceptance: the engine change in the shell engine repo (bash interp), the sealed Bash gate 86/86 in both modes with fixture names, and a Windows test for exit 256 and for a 32-bit code (for example -196608), each proving no panic and a non-zero $? where bash semantics require it.
