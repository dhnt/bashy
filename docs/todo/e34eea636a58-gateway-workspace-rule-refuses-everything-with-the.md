---
id: e34eea636a58
kind: task
title: Gateway workspace rule refuses everything, with the wrong reason, when the account has no home folder
seq: 1798146087
status: todo
created: 2026-12-26T12:35:04.780967Z
---

Found by the S990.1 Linux gate, run as nobody (home /nonexistent). internal/gatewaypolicy/groups.go Workspace(): when the account's home cannot be resolved it returns 'outside an allowed workspace; add the workspace to ...', which sends the reader to the wrong fix. Refusing is right; the message should say that the account has no home folder and name the fix. Reproduce: HOME=/nonexistent with TestWorkspaceGrants. Same on main before S990.1. Gate runs: use an ordinary account that has a home folder.
