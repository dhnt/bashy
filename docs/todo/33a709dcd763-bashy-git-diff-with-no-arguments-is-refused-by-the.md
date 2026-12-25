---
id: 33a709dcd763
kind: bug
title: bashy git diff with no arguments is refused by the native engine; git diff -- . works
seq: 5227
status: todo
priority: p2
labels:
    - git
created: 2026-12-24T19:21:13.215754Z
---

Seen 2026-12-24 with the installed bashy, macOS arm64, in a fresh clone of qiangli/bashy at e1a837fb with 4 modified tracked files on a new local branch.
`git diff` exits 1: "git diff is not served by the native git engine; retry with --external=true to run it on a host git: git: not supported by the pure-Go implementation".
Same tree, exit 0: `git diff --stat`, `git diff --check`, `git diff -- .`, `git diff -- FILE`, and `git diff --external=true`.
Expected: same output as `git diff -- .`, as in real git.
Effect: `git diff > x.patch` left an empty patch file; the work was nearly handed over as 0 bytes.
Not checked: root cause, a build from current heads, other platforms. Earlier parity work 3bbc62b7ec36 is closed, so first check whether this is a regression.

Root cause (measured 2026-12-24; not a regression, published rc.59 behaves the same or worse):

1. Silent wrong answer. The paths given to `git diff` were compared as whole file names from the repository root. `.`, a folder, or any path given inside a subfolder matched nothing: exit 0 and empty output, also for `--quiet`, `--name-only`, `--stat` and `--cached`. So "`git diff -- .` works" above is wrong: it was empty.
2. Refusal. A `.gitattributes` file that contained the letters "diff" anywhere, in a comment too, or a `binary` rule for any pattern, declined every patch.

Fix: yoke, package `git`, one commit with this Story-ID; the test compares the forms with a host git. Unclear cases (wildcards, `:` magic, paths outside the repository) are still refused with a message.

Still open, for a later release: `git add -n` / `--dry-run` is refused as an unknown flag, `git commit --dry-run -- .` as well; both are real git flags.
