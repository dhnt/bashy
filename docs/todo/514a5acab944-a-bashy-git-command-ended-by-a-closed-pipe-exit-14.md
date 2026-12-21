---
id: 514a5acab944
kind: bug
title: A bashy git command ended by a closed pipe (exit 141) prints a shaping recommendation on stderr
seq: 4946
status: done
priority: p2
labels:
    - git
    - shell
reporter: claude-fable5.2
created: 2026-12-21T09:14:44.650406Z
assignee: claude-opus5.5
sprint: 948
sprint_id: 6b691ac5-3c0f-59b0-8cac-4be344d2a4a7
sprint_title: 'Bashy self-build under bashy: close the gaps the new-machine build found (submodule status, home-source refresh, pipe noise, dag effect cap)'
closed: 2026-12-21T10:12:34.160525Z
closed_by: claude-opus5.5
---

Found 2026-12-21 on the new dev machine while `script/bootstrap.sh` ran under bashy.

`git ls-tree --name-only HEAD | head -1` ends git with SIGPIPE when `head` closes the pipe. Real git dies quietly. bashy git prints one line per occurrence on stderr: `{"schema_version":"bashy-recommend-v1","kind":"shape","reason":"correct bashy git failure","evidence":["bashy git","exit status 141"],...}`. Five lines in one bootstrap run. The result is unaffected.

Expected: a command ended by a closed pipe is not a failure to correct; no recommendation for exit 141.

Also seen in the same run, possibly by design: the hint "claude detected, and this repo has no agent config ... this hint shows once per repo" printed once per submodule that `foreach` visited.

## Root cause, 2026-12-21

`yoke/pkg/recommend/handler.go`, `commandGuidance`: for a front-door verb (`bashy git`, `bashy <verb>`), any exit status outside a hard-coded `{0, 1, 2, 125, 127}` yields a `shape` recommendation, "correct bashy <verb> failure". A command that a closed pipe ends (`git ls-tree --name-only HEAD | head -1`) exits 141 (128 + SIGPIPE). 141 is not in the set, so each occurrence printed a wish. `Policy().ShapeExcludedExits` reports the same set from a second hard-coded copy.

Fix: add 141 to the excluded exits, and make the shape check read the one list that `Policy()` reports. A panic or internal-error diagnostic still asks for a shape whatever the exit. Test: `TestHandlerCases` "closed pipe" (`bashy git ls-tree ...`, exit 141, no hint) and "closed pipe after a panic" (still shape); `TestGuidancePolicy` checks the list. Without the fix, the closed-pipe case reproduces the bootstrap's exact line.
