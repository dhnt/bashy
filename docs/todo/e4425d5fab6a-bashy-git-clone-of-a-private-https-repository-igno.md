---
id: e4425d5fab6a
kind: bug
title: 'bashy git clone of a private HTTPS repository ignores the configured git credential helper and fails ''authentication required: Repository not found'''
seq: 4959
status: done
priority: p1
labels:
    - git
reporter: claude-opus5.5
created: 2026-12-21T10:54:27.872692Z
assignee: claude-opus5.5
sprint: 949
sprint_id: 7e0fbd93-9fbf-5b20-b440-2b5b9391be31
sprint_title: 'bashy git parity and test hygiene: findings from the cloudbox clone and the --get-all fix'
closed: 2026-12-21T12:01:30.599135Z
closed_by: claude-opus5.5
---

Seen 2026-12-21 on the new dev machine (installed bashy dev 2bac01c, yoke 238fd403), cloning a private GitHub repository over HTTPS. 'bashy git clone https://github.com/OWNER/PRIVATE.git DIR' fails with 'clone failed: authentication required: Repository not found.' In the same shell, '/usr/bin/git ls-remote' and 'bashy git ls-remote' on the same URL both succeed through the configured credential helper (credential.https://github.com.helper = bashy's gh auth git-credential). Root cause at source: yoke git ls-remote is native only for file:// URLs and otherwise falls back to host git, which honours credential helpers. Native Clone builds its auth with BuildAuthMethod (git/git.go): explicit user and password, an SSH key, or GITHUB_TOKEN/GIT_TOKEN from the environment. It never asks git's credential helpers (git credential fill), so a private clone goes out unauthenticated. Expected, as git documents: HTTPS clone, fetch and push consult credential.helper (credential.<url>.helper first) when the server asks for credentials. Unblock used: 'bashy git --external=true clone ...', the route bashy's own errors name; that does not replace the fix. Fix: when no explicit or env credential is given and the remote is HTTPS, ask the configured helper ('git credential fill' protocol: protocol, host, path) and use the answer for the transport, with a test against a fake helper. Related: d38d9beb (the helper path is pinned to a versioned gh).

## Root cause verified

Clone, fetch and typed push resolve explicit or environment auth once and return the first authentication challenge. The separate argv push path calls go-git directly. Neither route asks the configured helper. Fetch also lists remote refs before it transfers objects, so a successful helper response must serve both steps. The host Git fallback for ls-remote already handles this protocol.

## Delivery evidence

Yoke 0ecf0535 consults the configured helper after an anonymous HTTPS challenge. The supervisor requested coverage of Pull and approved merging if no production change was needed. Test-only 07b2744b passed locally with vet and build. A new upstream commit fast-forwarded HEAD and the worktree with exactly one additional challenge.

The supervisor reported two green package runs. On the additional Linux lane vet and the helper test passed, but one repeated package run showed a status mismatch after a pathspec commit. The test name was unavailable. Three repeats each on candidate and base then passed. Track that symptom with b6a65eba. The manager is combining these pins with 378d873f.
