---
id: b0da2164f4b6
kind: bug
title: 'release-qa Windows lane passes /c/... paths to Windows programs: the rc.49 bootstrap''s mktemp gives /c/Users/..., powershell.exe -File cannot open it (installer never ran), and script/bashy-release-qa-lane.sh''s own scratch hits the same (rc.54 install there: ''defaults: apply failed: exit status 127'' with a \c\Users path). Fix in dag.md release-qa and the lane script: give Windows programs drive-form paths (cygpath-style conversion). Found by rc.56 QA; worked around with a recorded qa_substitution.'
seq: 4331
status: todo
priority: p1
created: 2026-12-13T19:16:46.429601Z
---
