---
id: 7f74f5ba3de6
kind: bug
title: Git add on Windows stages different symlink targets and file modes
seq: 1798146120
status: done
priority: p1
labels:
    - windows
created: 2026-12-27T00:19:30.271546Z
assignee: codex-gpt6.1-terra
sprint: 980
sprint_id: 16be362c-0fcb-5231-b380-d3a04cdd29a2
sprint_title: 'Git conformance: bashy git passes git''s own tests or refuses clearly'
closed: 2026-12-29T17:23:48.958497Z
closed_by: pool-sifdlqtlfejmlwze
submitted_by: codex-gpt6.1-terra
submitted: 2026-12-29T11:50:30.464702Z
---

TestAddBesideSubmoduleMatchesHostGit fails on the baseline and candidate, left red. The target ..\f is stored as blob 923fde9b9cc9bd5a6d3443bb766ca2694b0f3d2d while host Git writes ../f as a727136de33699c52b5b07ec2eb5f5b94b8433af. When a symlink is replaced by a file, the native add stages 100644 where host Git keeps 120000. Compare both Exec add and typed Add.

## State, 2026-12-28

No finished work found. Stays in Sprint 980 (owner, 2026-12-29).
