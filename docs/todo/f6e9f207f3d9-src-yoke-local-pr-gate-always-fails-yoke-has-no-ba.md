---
id: f6e9f207f3d9
kind: bug
title: 'src/yoke local PR gate always fails: yoke has no .bashy/gate, so bashy''s shapeSourceGate falls back to ''make test'' -> yoke dag.md ''test'', whose body (go list ./... | grep -v /external/) (1) breaks its own effect cap (''grep needs read not in Effects: exec,net,write'') and (2) needs the ollama/podman submodules, which an isolated src PR clone does not hydrate (go: reading external/ollama/src/go.mod). Every shape wish on src/yoke opens a PR with test=fail, so verify/approve refuse. Found 12-13 by S849 G9 rerun on rc.56 candidate bashy cdb6fab7 / yoke 6a3c68f1 (codex and claude rows, agent diffs correct). Fix: commit a yoke .bashy/gate that runs the same fast check as checks/build.bsh (go vet of pkg/src, shape, agentlaunch, sdlc) and add ''read'' to the dag test target''s Effects. Classification: product (repo gate config).'
seq: 4324
status: done
priority: p1
created: 2026-12-13T18:19:30.007512Z
assignee: claude-opus5.5-s849
sprint: 849
sprint_id: d83a4089-d9d7-5f17-a6cd-e48d72922079
sprint_title: 'Dogfood layout: the dev box is set up like every bashy user after release; bashy shapes itself and each user shapes their own today'
closed: 2026-12-13T20:06:22.978764Z
closed_by: claude-opus5.5-s849
---
