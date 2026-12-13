---
id: 44c2926fc3c7
kind: bug
title: 'shape wish --agent claude:MODEL always fails on a native (uncontained) host with only ''delegate: agent claude:MODEL exited 2'''
seq: 4298
status: done
priority: p1
labels:
    - shaping
    - claude
reporter: claude-opus5.5-s849
created: 2026-12-13T15:32:08.159575Z
assignee: codex-gpt6.2-sol
sprint: 849
sprint_id: d83a4089-d9d7-5f17-a6cd-e48d72922079
sprint_title: 'Dogfood layout: the dev box is set up like every bashy user after release; bashy shapes itself and each user shapes their own today'
closed: 2026-12-13T15:51:05.145724Z
closed_by: claude-opus5.5-s849
---

Found by Sprint 849 G9 (real-agent lane, rc.55 candidate bashy 7e4892f8, dev box). Root cause: claude's catalog exec template is 'claude --dangerously-skip-permissions ...'; yoke pkg/agentlaunch FinalizeArgs refuses that flag on an uncontained host unless BASHY_ALLOW_UNSAFE_AGENT_LAUNCH=1 (codex has an owner-chosen default-yolo exemption, claude does not). The shaping delegate (yoke pkg/shape/delegate.go delegateEnv) passes only PATH/HOME/USER/LOGNAME/LANG/LC_ALL/TMPDIR/TERM/BASHY_HOME/BASHY_DELEGATE_DEPTH, so the risk acceptance cannot reach it, and shape has no --yolo. Second defect in the same path: BashyDelegate.Delegate drops the envelope's error.message (the guard's how-to-fix text) and reports only 'exited 2', breaking the errors-say-how-to-fix rule. Repro: fresh HOME, bashy-defaults apply, bashy shape wish today 'x' --agent claude:sonnet5.5 --user u. Bounded workaround used in G9: a private catalog override 'bashy tool set claude --exec "claude --permission-mode acceptEdits --model {model} -p {prompt}"' (the safe headless mode examples/shaping/hello-world/e2e-matrix.md documents). Fix to decide: claude's shaping launch uses a safe headless permission mode (acceptEdits scoped to the workspace) by default, and the delegate error carries the envelope's error text. Classification: product defect.
