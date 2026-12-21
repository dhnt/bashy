---
id: decd12874582
kind: bug
title: bashy git config --get ignores --global and prints a message for an unset key
seq: 4951
status: done
priority: p1
labels:
    - git
created: 2026-12-21T09:57:10.757224Z
closed: 2026-12-21T10:17:20.349286Z
---

Seen while fixing 8a10e79f. bashy internal/agentos git_verbs.go gitConfigCmd: a read calls outgit.ConfigGet("", key), which consults repo-local then global whatever --global says, so 'git config --global --get K' returns a repo-local value where git reads only the global file. For an unset key, bashy prints 'config: K is not set' on stderr; host git prints nothing and exits 1 (exit status already matches). Expected: --global (and --local, --system) scope reads as git-config(1); unset key silent with exit 1. Test against host git.

## Consolidated, 2026-12-21

The same work as todo 3bbc62b7 (Sprint 949): the bashy git parity gaps are one story there, and this case is acceptance line 4. Evidence from here is copied to it. Work continues there.
