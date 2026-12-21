---
id: 514a5acab944
kind: bug
title: A bashy git command ended by a closed pipe (exit 141) prints a shaping recommendation on stderr
seq: 4946
status: todo
priority: p2
labels:
    - git
    - shell
reporter: claude-fable5.2
created: 2026-12-21T09:14:44.650406Z
---

Found 2026-12-21 on the new dev machine while `script/bootstrap.sh` ran under bashy.

`git ls-tree --name-only HEAD | head -1` ends git with SIGPIPE when `head` closes the pipe. Real git dies quietly. bashy git prints one line per occurrence on stderr: `{"schema_version":"bashy-recommend-v1","kind":"shape","reason":"correct bashy git failure","evidence":["bashy git","exit status 141"],...}`. Five lines in one bootstrap run. The result is unaffected.

Expected: a command ended by a closed pipe is not a failure to correct; no recommendation for exit 141.

Also seen in the same run, possibly by design: the hint "claude detected, and this repo has no agent config ... this hint shows once per repo" printed once per submodule that `foreach` visited.
