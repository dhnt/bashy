---
id: fcc436f65cc3
kind: bug
title: Bashy git serves the everyday forms that agents' scripts use
seq: 1798146158
status: done
priority: p1
created: 2026-12-27T13:03:18.903186Z
assignee: pool-6xco5cnt72iyfaix
sprint: 995
sprint_id: d098671d-d6b1-5d61-a858-464e047a0e72
sprint_title: Agent cooperation after 961 — verification and repairs
closed: 2026-12-28T12:40:20.214811Z
closed_by: codex-gpt6.3-astra
submitted_by: pool-6xco5cnt72iyfaix
submitted: 2026-12-28T02:01:22.214922Z
---

An agent's script that works with real git often stops under bashy: its own git refuses common forms that agents write, or answers differently.

Measured against the system git, 140 everyday forms on one small repository with staged, changed and new files:
- refused: `symbolic-ref --short HEAD`, every `restore`, `checkout REV -- PATH`, `checkout -- .`, `show`/`log` with `--stat`, `--name-only` or `--name-status`, `add -u`, `reset -q`, `stash -q`, `mv`, `grep -n`, `diff-tree`, `diff-index --name-only`, `ls-files --error-unmatch`, `status -z`, `branch --list NAME`, `update-index --refresh`, `write-tree`, `commit --only`;
- different: `rev-parse HEAD^{tree}` prints another object without an error; `reset -- PATH` takes the path for a revision; `add nosuch` ends 1, not 128; `reset` and `checkout BRANCH` do not list the changed files.

Wanted: these forms served by the native engine with the same output, status and effect on files and index as real git. Forms that stay out are refused before anything changes. No call of a system git (Sprint 980's rule stands). The 140 forms become a test with real git as the judge where one is installed.

Related: Sprint 980, stories 5a084343, 5513fabd, 2c6cfe42, 119c9c0e.
