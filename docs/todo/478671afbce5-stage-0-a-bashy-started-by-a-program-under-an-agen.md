---
id: 478671afbce5
kind: bug
title: 'Stage 0: a bashy started by a program under an agent''s bashy shell still masks its output (parent check is direct-parent only)'
seq: 4207
status: done
priority: p1
labels:
    - bashy
    - output
reporter: claude-opus5.5-s838
created: 2026-12-12T21:33:41.051887Z
assignee: claude-fable5.2
sprint: 847
sprint_id: 11c7a64d-b824-508e-9e0c-bfde8db7e5e7
sprint_title: 'Inherited test failures: bash Bash# Go-interop suite and bashy pre-existing reds, all green'
closed: 2026-12-12T22:45:31.512827Z
closed_by: claude-opus5.5-s838
---

Follow-up to a12e6629 (bashy 3acc2ab1). Stage 0 treats a pipe as model-visible when agent evidence is present (BASHY_AGENTIC or a harness marker), and exempts a nested bashy only when its DIRECT parent is the bashy that set BASHY_OUTPUT_PARENT. So agent shell (bashy) -> python script -> 'bashy git ls-files -z' still masks the nested bashy's stdout: the program reads rewritten bytes whenever the data contains a real credential-shaped token or HOME. Decide from evidence that a bashy ANCESTOR (not only the parent) owns the model-visible stream, while a harness started from a bashy terminal (whose tool shell must still mask) is not mistaken for nested: e.g. the top bashy records its pid + a session nonce, a nested bashy walks its ancestor chain (Linux /proc, macOS sysctl kern.proc, Windows toolhelp) and treats its output as data when that pid is an ancestor and no harness process sits between. Tests: agent shell -> python -> bashy git ls-files byte-exact with a planted token-shaped file name; harness launched from a bashy terminal still masks.
