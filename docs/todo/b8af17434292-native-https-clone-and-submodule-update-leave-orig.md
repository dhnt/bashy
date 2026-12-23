---
id: b8af17434292
kind: bug
title: Native HTTPS clone and submodule update leave origin HEAD unset
seq: 5052
status: todo
priority: p2
created: 2026-12-22T11:17:35.774718Z
---

Backlog since 2026-12-23 (from Sprint 952): origin HEAD is unset after a native clone; git remote set-head sets it. With ea9ad99451d4.

## Original

On a fresh HTTPS clone of bash and its coreutils submodule, bashy git symbolic-ref -q refs/remotes/origin/HEAD exits 1. The same git ls-remote --symref origin HEAD on bash reports refs/heads/main. The publication guard needs a symbolic origin HEAD. Reproduce on ordinary and nested fresh checkouts. Use the exact advertised ref and verify the fetched target.
