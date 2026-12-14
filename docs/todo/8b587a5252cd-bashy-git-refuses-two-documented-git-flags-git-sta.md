---
id: 8b587a5252cd
kind: bug
title: 'bashy git refuses two documented git flags: ''git status -sb'' (-s -b, --short --branch) and ''git config --get-regexp'''
seq: 4368
status: todo
priority: p0
labels:
    - git
created: 2026-12-14T06:12:49.491018Z
---

Found 2026-12-13 while reviewing Sprints 848/851 on the dev box (bashy is the login shell, so 'git' resolves to the bashy pure-Go git applet).

- 'git status -sb' and 'git status -s -b' fail: 'git status -s -b is not served by the native git engine; retry with --external=true'. Both are documented upstream (git-status: -s/--short, -b/--branch; the branch header line '## main...origin/main').
- 'git config --get-regexp branch\..*' fails: 'unknown flag: --get-regexp' (git-config documents --get-regexp, and in newer git 'git config get --all --regexp').

Owner rule (CLAUDE.md, agents are the customer): a refused legitimate flag is a p0 applet defect. Fix in the native engine, one test per flag against the real tool's documented output; the --external=true workaround does not replace the fix. Root cause first: say whether each is a missing flag or a dispatch gap.
