---
id: b8af17434292
kind: bug
title: Native HTTPS clone and submodule update leave origin HEAD unset
seq: 5052
status: todo
priority: p1
created: 2026-12-22T11:17:35.774718Z
sprint: 952
sprint_id: c163ec67-9ae3-54b8-b9f3-f0175e826749
sprint_title: 'rc.59 follow-ups: Windows exit-code panic, darwin process-substitution hang (both before the certification freeze), then bashy git parity 2'
---

On a fresh HTTPS clone of bash and its coreutils submodule, bashy git symbolic-ref -q refs/remotes/origin/HEAD exits 1. The same git ls-remote --symref origin HEAD on bash reports refs/heads/main. The publication guard needs a symbolic origin HEAD. Reproduce on ordinary and nested fresh checkouts. Use the exact advertised ref and verify the fetched target.
