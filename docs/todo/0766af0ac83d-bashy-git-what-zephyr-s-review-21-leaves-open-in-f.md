---
id: 0766af0ac83d
kind: bug
title: 'bashy git: what Zephyr''s review 21 leaves open in fetch, pull and remote remove'
seq: 1798146270
status: todo
priority: p2
created: 2026-12-29T19:38:05.676826Z
---

From the last review of Sprint 980 (2026-12-29). None loses work; each is safer than git or refused aloud.
1. pull with fetch.prune does not prune and writes no FETCH_HEAD (Pull uses its own fetch).
2. fetch --all, --append and -f are refused by the command although the engine has --all and --append.
3. fetch --prune --no-prune and --tags --no-tags are refused; git takes the last one.
4. A negative fetch line (^refs/...) makes fetch, status, branch and remote -v refuse; only remote remove reads it.
5. remote remove keeps a tracking name when one of two fetch lines with the same target is excluded; git deletes it.
6. A delete refspec in remote.NAME.fetch makes remote remove refuse.

From review 23 (same day, the final version). None loses work.
7. A change of line endings only (CRLF in the folder, LF recorded, autocrlf=input) counts as unchanged: status and stash report nothing, `add -u` ends with 0 where git with core.safecrlf=true refuses, `commit -a` finds nothing to commit, and diff leaves out git's warning. The files and the staging area end the same.
8. stash refuses with exit code 128 where git gives 1; `add --renormalize` is refused aloud.
9. A hint that names a command says "bashy git ..." also inside outpost, whose `git config` has no --add.
10. Windows only: rev-parse --git-path info/grafts with an absolute GIT_GRAFT_FILE prints forward slashes where git keeps the backslashes of the input; the same file. TestGraftFilePaths is red there for this reason.
11. fetch --prune does not begin its output with git's line 'From URL' (t5510 case 197). Text only; the pruning is right.
12. A .git that is a named pipe (t0009 case 3): git says 'not a regular file'; bashy git opens it and waits for ever. Seen in suites 8 and 9. Wanted: look at the kind of file before opening it.
