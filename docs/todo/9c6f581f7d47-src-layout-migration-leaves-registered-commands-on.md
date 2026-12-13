---
id: 9c6f581f7d47
kind: bug
title: 'src layout migration leaves registered commands on the legacy path: after moving ~/.bashy/src/bashy to src/github.com/qiangli/bashy, ~/.config/bashy/commands/*.yaml (67 on the dev box, incl. bashy-defaults itself) still exec $HOME/.bashy/src/bashy/..., so they fail ''No such file or directory'' (bashy-defaults apply could not even run). Fix: the relocation rewrites registrations that point into the moved checkout (or resolves them through src path at run time), with a test. Dev box repaired by hand 12-13 (backup commands.bak-20261213-layout).'
seq: 4344
status: done
priority: p0
created: 2026-12-13T19:53:53.856036Z
assignee: claude-opus5.5-s849
sprint: 849
sprint_id: d83a4089-d9d7-5f17-a6cd-e48d72922079
sprint_title: 'Dogfood layout: the dev box is set up like every bashy user after release; bashy shapes itself and each user shapes their own today'
closed: 2026-12-13T20:06:27.336017Z
closed_by: claude-opus5.5-s849
---
